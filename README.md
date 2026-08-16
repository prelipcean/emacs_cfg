# Emacs Modular Configuration Setup

This repository contains a clean, modular Emacs configuration optimized for C/C++ development, embedded systems, and efficient project navigation.

---

## 1. External Dependencies & Icons (macOS)
Emacs packages often rely on external system tools, custom fonts, and icon packs. Ensure these are installed via Homebrew:

*   **Ripgrep (for ultra-fast project searching):**
    ```bash
    brew install ripgrep
    ```
*   **Clangd / LLVM (for C/C++ LSP support):**
    ```bash
    brew install llvm
    ```
*   **Fonts & Icons (Required for Doom Modeline & UI):**
    `doom-modeline` requires a patched Nerd Font to display icons correctly. Install a popular coding font (such as JetBrains Mono Nerd Font) using Homebrew fonts:
    ```bash
    brew install --cask font-jetbrains-mono-nerd-font
    ```
    *(Note: Ensure your Emacs configuration references your installed Nerd Font, e.g., `"JetBrainsMono Nerd Font"`).*

---

## 2. Special Package Setup: All-The-Icons
Because `doom-modeline` relies heavily on glyphs and icons, you must install the font assets for `all-the-icons` inside Emacs the first time you run it:

1. Open Emacs.
2. Run the command:
   * **`M-x all-the-icons-install-fonts`**
3. Follow any prompts to download and install the required icon fonts into your system.

---

## 3. Essential Emacs Commands Reference
Keep this quick-reference handy for managing packages, reloading configurations, and syncing dependencies inside Emacs:

*   **Reload / Evaluate Current Buffer:**
    *   `M-x eval-buffer`
    *   *Use this whenever you edit an individual configuration file (like `02-editor.el`) to apply your changes immediately without restarting.*
*   **Refresh Package Archives (Sync/Fetch latest metadata):**
    *   `M-x package-refresh-contents`
    *   *Run this if Emacs cannot find a package or if package indexes are outdated.*
*   **Upgrade All Installed Packages:**
    *   `M-x package-upgrade-all`
    *   *Keeps all MELPA/GNU packages up to date.*
*   **Open Package Manager:**
    *   `M-x list-packages`
    *   *Opens the graphical package manager where you can manually install, delete, or upgrade packages.*
*   **Quickly Open init.el:**
    *   Press **`C-c e`** (as configured in your keybindings) to jump straight to your master initialization file.

---

## 4. First-Time Boot & Setup Instructions

1.  Place all your configuration files inside your **`~/.emacs.d/`** directory following this structure:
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
        └── 04-keybindings.el
    ```
2.  Launch Emacs.
3.  **Wait for automatic bootstrap:** On first boot, `use-package` will automatically download all required packages from MELPA and GNU ELPA. Look at the bottom message area; this may take 1–2 minutes depending on your internet connection.
4.  **Install Icons:** Run `M-x all-the-icons-install-fonts` to ensure modeline icons render correctly.
5.  **Restart Emacs:** Once packages and fonts finish installing, restart Emacs.

---

## 5. Quick Verification
*   **Search:** Press **`C-c p s r`** inside a project folder to test Ripgrep integration.
*   **LSP:** Open any `.c` or `.h` file; LSP mode will automatically attach and show breadcrumbs at the top.
*   **Syntax Checking:** Press **`C-c ! l`** to view Flycheck errors.

---
*Note: Any harmless native-compiler warnings appearing during the first boot will automatically disappear once byte-compilation finishes.*

