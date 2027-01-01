# 🪪 Системна картка (System Stack)

Повний реєстр заліза, віконного оточення та CLI/TUI утиліт цієї збірки.

---

## 💻 Залізо та база (Hardware & Core)

* **ОС:** Arch Linux (`x86_64`)
* **Файлова система:** Btrfs + автоматичні снепшоти (`snapper` + `snap-pac`)
* **Процесор:** 13th Gen Intel Core i5-13420H (12 потоків, до 4.60 GHz)
* **Відеокарти:** NVIDIA GeForce RTX 4050 Laptop GPU + Intel UHD Graphics (керування через `envycontrol`)
* **Оперативна пам'ять:** 32 GB RAM
* **Дисплеї:** 15" 1920x1080 @ 144Hz + 27" 1920x1080 @ 60Hz
* **Палітра оформлення:** Everforest Dark Medium (`#2d353b` фон / `#a7c080` акцент)
* **Шрифт та курсор:** `JetBrainsMono Nerd Font` + `Bibata-Modern-Classic`

---

## 🪟 Графічне оточення (Wayland / Niri)

| Пакет | Джерело | Призначення |
| :--- | :--- | :--- |
| **`niri`** | `pacman` | Скролюючий тайлінговий Wayland-композитор |
| **`niri-scratchpad-bin`** | `AUR` | Випадаючий скретчпад-термінал (`Win + -`) |
| **`waybar`** | `pacman` | Верхня статусна панель |
| **`fuzzel`** | `pacman` | Лаунчер програм та меню вибору (`Mod + D`) |
| **`mako`** + **`libnotify`** | `pacman` | Демон сповіщень |
| **`cliphist`** + **`wl-clipboard`** | `pacman` | Історія буфера обміну (`Mod + Alt + V`) |
| **`awww`** + **`swaybg`** | `AUR` / `pacman` | Двошарові шпалери (чіткий фон робочого столу + блюр в `Mod + O`) |
| **`swaylock-effects`** + **`swayidle`** | `AUR` / `pacman` | Локскрін із розмиттям (`Mod + Alt + L`) та автоблокування |
| **`vesktop-bin`** | `AUR` | Кастомний клієнт Discord із Vencord та TUI-темою `system24` |
| **`bibata-cursor-theme-bin`** | `AUR` | Темна тема курсора |

---

## 🐚 Термінал, оболонка та навігація

| Пакет | Джерело | Призначення |
| :--- | :--- | :--- |
| **`alacritty`** | `pacman` | GPU-прискорений емулятор терміналу |
| **`fish`** | `pacman` | Інтерактивна оболонка (з `pwfeedback` для `sudo`) |
| **`starship`** | `pacman` | Кастомний Powerline-промпт |
| **`zellij`** | `pacman` | Термінальний мультиплексор |
| **`atuin`** | `pacman` | База історії команд на SQLite (`Ctrl + R`) |
| **`fzf`**, **`zoxide`**, **`fd`**, **`ripgrep`** | `pacman` | Нечіткий пошук та миттєва навігація по системі |
| **`stow`** | `pacman` | Менеджер символічних посилань для `~/dotfiles` |

---

## 🛠️ TUI-інструменти, медіа та моніторинг

| Пакет | Джерело | Призначення |
| :--- | :--- | :--- |
| **`yazi`** (+ `ffmpeg`, `poppler`, `7zip`, `jq`, `imagemagick`) | `pacman` | Файловий менеджер із прев'ю медіа та обробкою зображень (`y`) |
| **`neovim`** + **LazyVim** | `pacman` / GitHub | IDE у терміналі з темою Everforest (`v`) |
| **`lazygit`** | `pacman` | Візуальний Git-клієнт (`lg`) |
| **`eza`**, **`bat`**, **`glow`**, **`tealdeer`** | `pacman` | Сучасні утиліти для файлів, коду, рендеру Markdown та довідок |
| **`mpv`**, **`yt-dlp`**, **`ytfzf`**, **`cava`** | `pacman` / `AUR` | Термінальний плеєр SoundCloud/YouTube та живий еквалайзер |
| **`btop`**, **`bottom`**, **`nvtop`**, **`bandwhich`**, **`gping`**, **`dust`** | `pacman` | Повний моніторинг CPU, GPU, мережі та дисків |
| **`pulsemixer`**, **`bluetui`** | `pacman` | TUI-мікшер звуку та менеджер Bluetooth |
| **`envycontrol`** | `AUR` | Перемикач гібридної графіки Intel / NVIDIA |
| **`aichat`**, **`newsboat`** | `pacman` | Консольний AI-клієнт та RSS-читач |
| **`fastfetch`**, **`cbonsai`**, **`tty-clock`** | `pacman` / `AUR` | Системне інфо та термінальна естетика |

