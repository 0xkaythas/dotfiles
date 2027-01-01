# 🪪 System Stack & Hardware Registry

Complete inventory of hardware specs, Wayland desktop components, and CLI/TUI utilities used in this build.

---

## 💻 Hardware & Base System

* **OS:** Arch Linux (`x86_64`)
* **Filesystem:** Btrfs with automatic pre/post snapshots (`snapper` + `snap-pac`)
* **CPU:** 13th Gen Intel Core i5-13420H (12 threads, up to 4.60 GHz)
* **GPUs:** NVIDIA GeForce RTX 4050 Laptop GPU + Intel UHD Graphics (managed via `envycontrol`)
* **Memory:** 32 GB RAM
* **Displays:** 15" 1920x1080 @ 144Hz (internal) + 27" 1920x1080 @ 60Hz (external)
* **Color Palette:** Everforest Dark Medium (`#2d353b` background / `#a7c080` accent)
* **Typography & Cursor:** `JetBrainsMono Nerd Font` + `Bibata-Modern-Classic`

---

## 🪟 Desktop Environment (Wayland / Niri)

| Package | Source | Role |
| :--- | :--- | :--- |
| **`niri`** | `pacman` | Scrollable-tiling Wayland compositor |
| **`niri-scratchpad-bin`** | `AUR` | i3-style floating dropdown scratchpad (`Win + -`) |
| **`waybar`** | `pacman` | Top status bar (workspaces, system stats, tray) |
| **`fuzzel`** | `pacman` | Minimalist Wayland application & dmenu launcher (`Mod + D`) |
| **`mako`** + **`libnotify`** | `pacman` | Lightweight Wayland notification daemon |
| **`cliphist`** + **`wl-clipboard`** | `pacman` | Wayland clipboard history manager (`Mod + Alt + V`) |
| **`awww`** (`swww` fork) + **`swaybg`** | `AUR` / `pacman` | Dual-layer wallpaper setup (sharp desktop + blurred Overview backdrop) |
| **`swaylock-effects`** + **`swayidle`** | `AUR` / `pacman` | Blurred screen locker (`Mod + Alt + L`) & idle management |
| **`vesktop-bin`** | `AUR` | Custom Discord client with Vencord & `system24` TUI theme |
| **`bibata-cursor-theme-bin`** | `AUR` | Dark modern cursor theme |

---

## 🐚 Terminal, Shell & Navigation

| Package | Source | Role |
| :--- | :--- | :--- |
| **`alacritty`** | `pacman` | GPU-accelerated terminal emulator |
| **`fish`** | `pacman` | Interactive shell (with `sudo` `pwfeedback` enabled) |
| **`starship`** | `pacman` | Custom Powerline prompt |
| **`zellij`** | `pacman` | Terminal multiplexer & persistent workspace manager |
| **`atuin`** | `pacman` | SQLite-backed shell history search (`Ctrl + R`) |
| **`fzf`**, **`zoxide`**, **`fd`**, **`ripgrep`** | `pacman` | Fuzzy finding & instant filesystem navigation |
| **`stow`** | `pacman` | Symlink farm manager for `~/dotfiles` |

---

## 🛠️ TUI Utilities, Media & Monitoring

| Package | Source | Role |
| :--- | :--- | :--- |
| **`yazi`** (+ `ffmpeg`, `poppler`, `7zip`, `jq`, `imagemagick`) | `pacman` | Terminal file manager with media previews & image processing (`y`) |
| **`neovim`** + **LazyVim** | `pacman` / GitHub | Terminal IDE configured with Everforest (`v`) |
| **`lazygit`** | `pacman` | Visual Git TUI client (`lg`) |
| **`eza`**, **`bat`**, **`glow`**, **`tealdeer`** | `pacman` | Modern replacements for `ls`, `cat`, Markdown rendering, and `man` pages |
| **`mpv`**, **`yt-dlp`**, **`ytfzf`**, **`cava`** | `pacman` / `AUR` | CLI SoundCloud/YouTube streaming & live audio visualizer |
| **`btop`**, **`bottom`**, **`nvtop`**, **`bandwhich`**, **`gping`**, **`dust`** | `pacman` | Full CPU, GPU, network bandwidth, latency, and disk monitoring |
| **`pulsemixer`**, **`bluetui`** | `pacman` | PipeWire audio mixer & Bluetooth TUI manager |
| **`envycontrol`** | `AUR` | Hybrid Intel / NVIDIA GPU mode switcher |
| **`aichat`**, **`newsboat`** | `pacman` | CLI AI assistant & terminal RSS reader |
| **`fastfetch`**, **`cbonsai`**, **`tty-clock`** | `pacman` / `AUR` | System fetch utility & terminal aesthetics |

