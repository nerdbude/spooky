<p align="center"><img src="/img/logo.png" width="200"></p>
<p align="center">A ZSH theme based on Dracula</p>

**SPOOKY** is a minimal yet expressive ZSH theme, designed for developers and system administrators who want useful context and clean visuals – with a dash of Dracula vibes 🧛‍♂️.

Created by [0x17](https://corteximplant.com/@0x17) / [nerdbude.com](https://nerdbude.com)

---

## ✨ Features

-  **Root-aware prompt icon**  
  → Red icon when logged in as `root`, purple otherwise
- 📂 **Directory only** prompt  
  → Only the current folder name, not the full path
-  **Git branch display**  
  → Shows current branch name and status:
  - `` → Clean working tree  
  - `` → Uncommitted changes
- ▲ **SSH indicator**  
  → Shows remote hostname if connected via SSH
- 🕒 **Time** in the right prompt
- 🎨 **Dracula-inspired color scheme**
- 🧠 Clean, modular ZSH scripting
- 💡 Works beautifully with Nerd Fonts

---

## 📸 Preview
<p align="center"><img src="/img/prompts.png" width="300"></p>

## 🧱 Requirements

- ZSH
- Nerd Fonts
- Git
- Dracula theme

## ⚙️ Installation
### Manual

```sh
mkdir -p ~/.zsh/themes
cp spooky.zsh-theme ~/.zsh/themes/
```

add to `.zshrc`:
```zsh
source ~/.zsh/themes/spooky.zsh-themes/
```

Or, if using a ZSH framework (like Oh My Zsh), place the file into the appropriate custom theme directory and se

```zsh
ZSH_THEME="spooky"
```

Restart your terminal or source your `.zshrc`.

### NixOS
