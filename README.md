# 🌲 Arch Linux + Niri — Everforest Geek Setup

A fully keyboard-driven, cohesive Wayland rice styled in the **Everforest Dark Medium** palette and managed via `gnu stow`.

---

## ⌨️ Window & System Management (Niri)

| Keybinding | Action |
| :--- | :--- |
| `Mod + T` | Open terminal (**Alacritty**) |
| `Mod + D` | Application launcher (**Fuzzel**) |
| `Mod + O` | Scrollable workspace **Overview** (with blurred wallpaper backdrop) |
| `Mod + Q` | Close active window |
| `Mod + H / J / K / L` | Focus windows and workspaces |
| `Mod + Shift + H / L` | Move window column left / right |
| `Mod + R` | Cycle column width presets (`1/3` -> `1/2` -> `2/3`) |
| `Mod + F` | Maximize column width |
| `Mod + Grave` (`Win + ~`) | Toggle floating dropdown terminal with **Zellij** (Scratchpad) |
| `Mod + Shift + Grave` (`Win + Shift + ~`) | Toggle floating scratchpad state for any active window |
| `Mod + Alt + V` | Clipboard history (**Cliphist + Fuzzel**) |
| `Mod + Alt + L` | Lock screen (**Swaylock-effects** with live blur & clock) |
| `Print` / `Ctrl + Print` | Area / full-screen screenshot (saved to `~/Pictures/Screenshots`) |
| `Mod + Shift + E` | Exit Niri session |

---


## 🚀 Terminal, Navigation & Workflow (Fish + TUI)

| Command / Key | Tool | Description |
| :--- | :--- | :--- |
| `Alt + C` | **fzf + fd + eza** | Fuzzy jump into subdirectories with live tree preview |
| `Ctrl + T` | **fzf** | Insert fuzzy-matched file path into command line |
| `Ctrl + R` | **Atuin** | Search full SQLite command history |
| `zi` / `z <dir>` | **Zoxide** | Smart directory jumper based on frecency |
| `y` | **Yazi** | Terminal file manager with media/PDF previews (`q` quits into current dir) |
| `v` | **LazyVim** | Full-featured Neovim IDE setup |
| `lg` | **Lazygit** | Terminal UI for Git |
| `ls` / `ll` | **eza** | Modern `ls` replacement with icons and Git status |
| `cat <file>` | **bat** | Syntax-highlighted file viewer |
| `tldr <cmd>` | **tealdeer** | Concise, practical command examples |
| `helpme` / `stack` | **glow** | Render this cheatsheet or the hardware/software stack in terminal |

---

## 🎵 Media, Utilities & System Control

| Command | Tool | Description |
| :--- | :--- | :--- |
| `sc <query>` | **yt-dlp + fzf + mpv** | Search & stream **SoundCloud** in CLI (`Tab` queue, `Space` pause, `>/<` tracks) |
| `youtube <query>` | **ytfzf + mpv** | Ad-free **YouTube** search & playback |
| `cava` | **Cava** | Live terminal audio visualizer in Everforest gradient |
| `wall <image>` | **awww + swaybg** | Set wallpaper and auto-generate blurred backdrop for `Mod + O` |
| `weather` / `weather-full` | **curl + wttr.in** | One-line weather / 3-day ASCII forecast |
| `gpu-int` / `gpu-hyb` | **EnvyControl** | Switch GPU mode between integrated Intel (battery) and hybrid RTX 4050 |
| `aichat` | **AIChat** | Terminal AI assistant |
| `newsboat` | **Newsboat** | Terminal RSS feed reader |
| `up` | **yay + tealdeer** | Full system upgrade (with Btrfs snapshot) & `tldr` cache update |

---

## 🧩 Multiplexer & System Monitoring

* **`zellij`** — Terminal multiplexer: `Alt + n` (new pane), `Alt + h/j/k/l` (navigate), `Ctrl + p` -> `d` (detach session).
* **`btop`** / **`btm`** — Interactive CPU, RAM, and disk resource monitors.
* **`nvtop`** — Live GPU monitor for NVIDIA RTX 4050 and Intel UHD.
* **`pulsemixer`** — PipeWire TUI audio mixer (also triggered by clicking volume on Waybar).
* **`bluetui`** — Terminal Bluetooth manager.
* **`dust`** — Visual disk usage analyzer.
* **`bandwhich`** — Real-time per-process network bandwidth monitor (`sudo bandwhich`).
* **`gping <host>`** — Live ping latency graph.
* **`cbonsai -l -i`** / **`tty-clock -c -C 2`** — Endless ASCII bonsai tree / minimalist terminal clock.

---

## 📦 Installation & Deployment

```fish
git clone https://github.com/0xkaythas/dotfiles ~/dotfiles
cd ~/dotfiles
stow niri fish alacritty nvim atuin waybar starship fuzzel fastfetch swaylock cava
```


## 🖱 Hardware Gestures (LogiOps / MX Master 4)

- **Thumb Haptic Panel (`0x01a0`) + Up / Down**: Switch Niri workspaces (`Mod + Alt + PageUp / PageDown`, `allow-inhibiting=false`)
- **Thumb Haptic Panel + Left / Right**: Focus Niri columns (`Mod + Alt + Left / Right`, `allow-inhibiting=false`)
- **Thumb Haptic Panel Click**: Toggle workspace **Overview** (`Mod + Alt + O`)
- **Config**: `logiops/etc/logid.cfg` -> `/etc/logid.cfg`

## 🧪 Security Lab (QEMU / KVM + Quickemu)

| Command | Description |
| :--- | :--- |
| `lab` | Connect to encrypted `[blackarch]` VM via SSH (`port 22220`) |
| `lab-up` | Boot VM headless in background (`quickemu`) |
| `lab-gui` | Launch VM in **Spicy** viewer with `spectrwm` (`Mod4`) & `spice-vdagent` |
