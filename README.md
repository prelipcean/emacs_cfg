# Emacs Modular Configuration Setup

This repository contains a clean, modular Emacs configuration optimized for C/C++ development, embedded systems (bare-metal and Linux), and efficient project navigation across massive codebases.

---

## 1. External Dependencies
Emacs packages rely on external system tools and language servers. Install these based on your host operating system:

**macOS (Homebrew):**

```bash
brew install ripgrep llvm bear cmake
brew install --cask font-jetbrains-mono-nerd-font
# Java is required if you are using PlantUML locally
brew install graphviz openjdk
```

**Arch Linux:**

```bash
sudo pacman -S ripgrep clang bear cmake ttf-jetbrains-mono-nerd jre-openjdk graphviz
```

**Ubuntu / Debian / WSL:**

```bash
sudo apt install ripgrep clangd bear cmake default-jre graphviz
# Fonts must be downloaded manually or via a package manager like `getnf`
```

_(Note: bear and cmake are required to generate compile_commands.json for bare-metal and Linux C/C++ projects, which clangd requires for parsing)._

---

## 2. Font & Icon Configuration (Nerd Icons)

This configuration uses `doom-modeline`, which requires the `nerd-icons` package and specific patched fonts to render Git status, file types, and diagnostics correctly.

### macOS & Linux

1. Open Emacs.
2. Run **`M-x nerd-icons-install-fonts`**.
3. Emacs will automatically download and install `Symbols Nerd Font Mono.ttf` to your local user fonts directory (`~/.local/share/fonts/`).

### Windows (CRITICAL EDGE CASE)

Emacs on Windows uses the DirectWrite engine, which often fails to index fonts installed locally.

1. Run **`M-x nerd-icons-install-fonts`**.
2. When prompted, Emacs will download the `.ttf` file to a local directory (note the path in the minibuffer).
3. Open Windows File Explorer and navigate to that `.ttf` file.
4. **Do not double-click to install.** Right-click the file -> **Show more options** -> **Install for all users**. (Requires Administrator privileges).
5. Restart Emacs to clear the font cache. If you see hex boxes (e.g., `E632`) instead of icons, the font was not registered system-wide.

---

## 3. First-Time Boot & Setup Instructions

0. Backup any existing configuration and clone this repository directly into the Emacs configuration directory:

```Bash
mv ~/.emacs.d ~/.emacs.d.backup
git clone <repository_url> ~/.emacs.d
```

1. Place all configuration files inside your `~/.emacs.d/` directory:

```text
~/.emacs.d/
├── early-init.el
├── init.el
├── README.md
└── config/
    ├── 00-packages.el
    ├── 01-globals.el
    ├── 02-editor.el
    ├── 03-development.el
    └── 04-remote.el
```

2. Launch Emacs.
3. **Wait for automatic bootstrap:** On first boot, `use-package` will download all missing dependencies from MELPA/GNU. This takes 1–2 minutes.
4. **Install Icons:** Run the font installation steps from Section 2.
5. **Restart Emacs.**

---

## 4. Tips, Tricks & Known Issues Solved

### The MELPA "Not Found" (HTTP 404) Error

* **The Mechanism:** MELPA is a rolling-release repository. When a package updates, the old `.tar` is deleted from the server. If `use-package` tries to bootstrap a new environment with a stale local package index, it requests deleted files and crashes.
* **The Fix:** Run `M-x package-refresh-contents` to sync the index, then re-evaluate the buffer or restart. (This configuration includes an auto-refresh hook in `00-packages.el` to prevent this on fresh installs).

### LSP & Massive Codebases (Kernel / AOSP)

* **The Issue:** Running `clangd` on a 30M+ line codebase will freeze Emacs due to garbage collection thrashing and OS file-watcher exhaustion.
* **The Configuration Fix:** `init.el` raises `gc-cons-threshold` to 100MB and increases `read-process-max`. `03-development.el` sets `lsp-enable-file-watchers` to `nil` to prevent hitting `inotify` limits.
* **Requirement:** You must generate a `compile_commands.json` file at the root of your project for `clangd` to function.

### TRAMP for Embedded Targets

* **The Issue:** Opening remote files on stripped-down Buildroot/BusyBox targets often hangs indefinitely or corrupts the target's flash memory with backup files.
* **The Configuration Fix:** `04-remote.el` forces TRAMP to use a `dumb` terminal (bypassing ANSI color prompt parsing bugs) and strictly redirects all remote autosaves to the local `~/.emacs.d/` directory to prevent write-amplification on the target's eMMC/NAND flash.

### macOS Java Stub Failure (PlantUML / Babel)

The Symptom: When executing a PlantUML block via C-c C-c, Babel fails with exit code 1 and throws the error: The operation couldn’t be completed. Unable to locate a Java Runtime.
The Mechanism: macOS ships with a blank Java stub located at /usr/bin/java. When launched from the GUI, Emacs inherits the default system $PATH and executes this stub. The stub strictly looks inside /Library/Java/JavaVirtualMachines/ for a valid JDK. If you installed Java via Homebrew, the binaries are placed in /opt/homebrew/ to avoid requiring sudo, meaning the macOS stub finds nothing and crashes.
The Fix: You must manually fulfill the macOS stub's requirement by symlinking the Homebrew JDK into the system's Java virtual machines directory. Run the following command in your external terminal (requires administrator privileges):
```Bash
sudo ln -sfn $(brew --prefix)/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk
```

_Note: Using $(brew --prefix) ensures this command works identically on both Apple Silicon (/opt/homebrew/) and older Intel Macs (/usr/local/). Restart Emacs after running this command._

---

## 5. PlantUML Integration

### Download the PlantUML Binary
Emacs needs to know exactly where the compiler lives. Download the compiled .jar directly from the PlantUML releases page and place it in your Emacs configuration directory so it tracks with your dotfiles:

```Bash
curl -L -o ~/.emacs.d/plantuml.jar https://github.com/plantuml/plantuml/releases/download/v1.2026.6/plantuml-1.2026.6.jar
```

### Emacs Configuration (org-babel)
To wire the pipeline together, add the following to your 03-development.el file. This configuration registers PlantUML as a valid language for execution and explicitly defines the local execution mode.

```
;; Enable plantuml-mode for syntax highlighting
(use-package plantuml-mode
  :ensure t
  :config
  ;; Strictly define the path to the JAR downloaded in Step 2
  (setq plantuml-jar-path (expand-file-name "plantuml.jar" user-emacs-directory))
  (setq org-plantuml-jar-path plantuml-jar-path)
  
  ;; Force Emacs to use the local JAR file rather than pinging an external API
  (setq plantuml-default-exec-mode 'jar))

;; Tell org-babel it is allowed to execute PlantUML blocks
(with-eval-after-load 'org
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((plantuml . t)
     (C . t)
     (python . t)))
  
  ;; Prevent Emacs from asking "Do you want to execute this?" every time you hit C-c C-c
  (setq org-confirm-babel-evaluate nil))
```

---

## 5. Essential Commands Reference

* **Reload Config:** `M-x eval-buffer` (Applies changes in the current `.el` file instantly).
* **Upgrade Packages:** `M-x package-upgrade-all`.
* **Find File in Project:** `C-c p f` (Projectile).
* **Search Project:** `C-c p s r` (Ripgrep integration).
* **Git Interface:** `C-x g` (Magit).
* **Edit Config:** `C-c e` (Jumps directly to `init.el`).

*Note: Harmless native-compiler warnings (`Warning (bytecomp): ...`) may appear during the first boot. You can safely ignore these; they will disappear once Emacs finishes background compilation.*
