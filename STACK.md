# Tech Stack & Architecture

## Core System
- **OS:** Arch Linux (Btrfs with Zstd compression + Snapper snapshots)
- **Kernel:** `linux-zen`
- **Compositor:** Niri (Scrollable-tiling Wayland)
- **Theme:** Everforest Dark Hard

## Terminal & Shell
- **Terminal:** Alacritty
- **Shell:** Fish + Starship prompt
- **Multiplexer:** Zellij (Integrated with `niri-scratchpad` on `Mod + ~`)
- **CLI Suite:** `eza`, `bat`, `fd`, `ripgrep`, `zoxide`, `atuin`, `btop`, `fastfetch`, `neovim`

## Peripherals & Hardware Control
- **Mouse / Keyboard:** Logitech MX Master 4 + MX Keys S via `logiops` (`/etc/logid.cfg`)
- **Gestures:** Thumb haptic panel (`0x01a0`) mapped to Niri workspaces & columns with `allow-inhibiting=false`
- **Brightness:** `brightnessctl` (`eDP-1`)

## Virtualization & Security Lab
- **Hypervisor:** QEMU / KVM + Libvirt + Quickemu (`~/VMs/archlinux-latest.conf`)
- **Guest OS:** Arch Linux + `[blackarch]` repository (LUKS encrypted)
- **Guest WM:** `spectrwm` (C-based dynamic tiling on X11, `Mod4` keybindings) + `rofi` + `spice-vdagent`
- **Workflow Aliases:** `lab` (SSH), `lab-up` (background boot), `lab-gui` (Spicy viewer)
