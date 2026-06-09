# dotfiles

Personal i3 desktop configuration for Fedora Linux.
Inspired by [rexim/dotfiles](https://github.com/rexim/dotfiles).

## Stack

| Component | Tool |
|---|---|
| OS | Fedora Linux |
| Window Manager | i3wm |
| Terminal | urxvt |
| Shell | zsh (minimal) |
| Editor | Neovim |
| Font | Iosevka |
| Bar | i3status |
| Launcher | rofi |
| Notifications | dunst |
| File Manager | ranger |
| Video | mpv |
| PDF | zathura |
| Colors | Gruber Darker |

---

## Quick Start (Fedora)

```bash
git clone https://github.com/sudershankhhadka/i3-customization.git ~/dotfiles
cd ~/dotfiles
chmod +x deploy.sh
./deploy.sh all
```

Log out → select **i3** at login screen → done.

---

## Manual Install by Distro

### Fedora (DNF)

```bash
# Install packages
sudo dnf install i3 i3status rxvt-unicode git zsh tmux \
    dunst feh picom xss-lock i3lock \
    scrot flameshot xclip \
    blueman pavucontrol pamixer brightnessctl \
    rofi ranger mpv zathura zathura-plugins-all \
    neovim nano lightdm lightdm-gtk

# Install Iosevka font
sudo dnf copr enable peterwu/iosevka -y
sudo dnf install iosevka-fonts -y
fc-cache -fv

# Switch display manager to LightDM
sudo systemctl disable gdm
sudo systemctl enable lightdm
```

### Ubuntu / Debian (APT)

```bash
# Install packages
sudo apt update
sudo apt install i3 i3status rxvt-unicode git zsh tmux \
    dunst feh picom xss-lock i3lock \
    scrot flameshot xclip \
    blueman pavucontrol pamixer brightnessctl \
    rofi ranger mpv zathura \
    neovim nano lightdm

# Install Iosevka font (manual)
wget https://github.com/be5invis/Iosevka/releases/latest/download/PkgTTC-Iosevka.zip
unzip PkgTTC-Iosevka.zip -d ~/.local/share/fonts/
fc-cache -fv
```

### Arch Linux (Pacman)

```bash
# Install packages
sudo pacman -S i3-wm i3status rxvt-unicode git zsh tmux \
    dunst feh picom xss-lock i3lock \
    scrot flameshot xclip \
    blueman pavucontrol pamixer brightnessctl \
    rofi ranger mpv zathura zathura-pdf-mupdf \
    neovim nano lightdm lightdm-gtk-greeter

# Install Iosevka font
sudo pacman -S ttf-iosevka-nerd

# Enable LightDM
sudo systemctl enable lightdm
```

### openSUSE (Zypper)

```bash
# Install packages
sudo zypper install i3 i3status rxvt-unicode git zsh tmux \
    dunst feh picom xss-lock i3lock \
    scrot flameshot xclip \
    blueman pavucontrol pamixer brightnessctl \
    rofi ranger mpv zathura \
    neovim nano lightdm
```

---

## Deploy Configs

After installing packages, deploy the dotfiles:

```bash
git clone https://github.com/sudershankhhadka/i3-customization.git ~/dotfiles
cd ~/dotfiles
chmod +x deploy.sh
./deploy.sh MANIFEST.linux
```

This symlinks all configs to the correct locations in your home directory.

---

## Setting Up the Login Manager

### If using GDM (GNOME default)

GDM on Fedora 43+ hides Xorg sessions by default. Fix it:

```bash
sudo nano /etc/gdm/custom.conf
```

Add under `[daemon]`:
```
WaylandEnable=false
DefaultSession=i3
```

Restart GDM:
```bash
sudo systemctl restart gdm
```

### If using LightDM (recommended)

```bash
sudo systemctl disable gdm
sudo systemctl enable lightdm
sudo reboot
```

At LightDM login screen, select **i3** from the session dropdown.

---

## First Boot into i3

When you first log into i3:

1. It may ask to generate a config — press **Enter** to accept
2. Open a terminal: `Super + Enter`
3. Test app launcher: `Super + D`
4. Switch workspaces: `Super + 1` through `Super + 6`

---

## Key Bindings

| Action | Key |
|---|---|
| Open terminal | `Super + Enter` |
| App launcher | `Super + D` |
| Window switcher | `Alt + Tab` |
| Close window | `Super + Shift + Q` |
| Switch workspace | `Super + 1-6` |
| Move window to workspace | `Super + Shift + 1-6` |
| Next workspace | `Super + Tab` |
| Previous workspace | `Super + Shift + Tab` |
| Screenshot (interactive) | `Print Screen` |
| Screenshot (full) | `Super + Print Screen` |
| Lock screen | `Super + Shift + X` |
| Fullscreen | `Super + F` |
| Split horizontal | `Super + H` |
| Split vertical | `Super + V` |
| Tabbed layout | `Super + Q` |
| Toggle floating | `Super + Shift + Space` |
| Reload i3 config | `Super + Shift + R` |
| Exit i3 | `Super + Shift + E` |
| Volume up/down | Media keys |
| Brightness up/down | Media keys |
| Mute | Media mute key |

---

## Workspaces

| Workspace | Purpose | Auto-assigned Apps |
|---|---|---|
| 1:cmd | Terminal | urxvt |
| 2:web | Browser | Brave, Firefox, Chrome |
| 3:code | Editor / IDE | Neovim, Emacs |
| 4:files | File manager | Ranger |
| 5:music | Music | cmus |
| 6:misc | Everything else | — |

---

## Touchpad

Tap-to-click and natural scrolling are configured via xinput in `i3/config`.

If your touchpad device ID differs, find it with:

```bash
xinput list
```

Then update these lines in `i3/config`:

```
exec xinput set-prop <ID> "libinput Tapping Enabled" 1
exec xinput set-prop <ID> "libinput Natural Scrolling Enabled" 1
```

---

## Clipboard

X11 has two clipboards:
- **Primary** — auto-copied on mouse select, paste with middle click
- **Clipboard** — Ctrl+C, paste with Ctrl+V

To sync clipboard to primary (for pasting into nano):

```bash
xclip -o -selection clipboard | xclip -selection primary
```

Add this alias to ~/.zshrc:

```bash
alias nanopaste='xclip -o -selection clipboard | xclip -selection primary'
```

---

## Troubleshooting

**Super+Enter not opening terminal**
```bash
DISPLAY=:0 i3-msg "exec urxvt"
```

**i3 not showing at login screen**
Check /usr/share/xsessions/i3.desktop exists. If using GDM, disable Wayland in /etc/gdm/custom.conf.

**Touchpad not working**
```bash
xinput list
xinput list-props <ID> | grep -i tap
```

**Screen tearing**
Make sure picom is running:
```bash
picom &
```

Or add to i3 config:
```
exec --no-startup-id picom
```
