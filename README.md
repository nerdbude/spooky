<p align="center"><img src="/img/logo.png" width="500"></p>

**SPOOKY** is a minimal yet expressive [ZSH](https://www.zsh.org)/[ohmyzsh](https://ohmyz.sh) theme, designed for developers and system administrators who want useful context and clean visuals – with a dash of Dracula vibes 🦇.

<center>Created by <a href="https://corteximplant.com/@0x17">0x17</a> / <a href="https://nerdbude.com">$NB</a></center>

---

## ✨ Features

- **Root-aware prompt icon**  
  → Red icon when logged in as `root`, purple otherwise
- **Directory only** prompt  
  → Only the current folder name, not the full path
- **Git branch display**  
  → Shows current branch name and status:
  -  → Clean working tree  
  -  → Uncommitted changes
-  **SSH indicator**  
  → Shows remote hostname if connected via SSH
- **Time** in the right prompt
- **Dracula-inspired color scheme**
- Clean, modular ZSH scripting
- Works beautifully with Nerd Fonts

---

## 📸 Preview
<p align="center"><img src="/img/prompts.png" width="500"></p>

## 🧱 Requirements

- ZSH
- Nerd Fonts/Icons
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
If you're using nixos and configuring zsh with `programs.zsh = {}`, you can create a derivative for spooky as follows:

```nix
let
  spookyTheme = pkgs.fetchFromGitHub {
    owner = "nerdbude";
    repo = "spooky";
    rev = "main";
    sha256 = "DF9eysodZyW0cdscvPXoakxNJrkUa/F0MT8b3X/O740="; #check the right hash here
  };
```
Then ZSH needs to know that it should use the wonderful SPOOKY. This works within `programs.zsh`:

```nix
programs.zsh = {
        enable = true;
        ohMyZsh = {
          enable = true;
          custom = "${spookyTheme}";
		  theme = "spooky";
		  };
	};
```

Then the obligatory `nixos-rebuild switch` and SPOOKY lives in your terminal.
