# Mirror Phone

A lightweight, zero-bloat Linux desktop launcher for [`scrcpy`](https://github.com/Genymobile/scrcpy) that gives you a **one-click GUI control window** to configure and launch wireless (or USB) Android screen mirroring — no terminal required after pairing.

![Mirror Phone Control Window](docs/screenshot-settings.png)

## Features

- **Unified control window on launch** — adjust every setting and click **Start Mirror** from one clean GTK dialog.
- **Persistent settings** — remembers your last `IP:port` and preferences in `~/.config/mirror-phone/`.
- **Smart auto-connect** — detects already-connected USB/Wi-Fi devices first, falls back to your last saved `IP:port`, and attempts `adb mdns` discovery.
- **Short port entry** — when Android assigns a new Wireless debugging port, just type the port number (e.g., `41235`) without retyping the full IP.
- **Low-latency tuning built in:**
  - **Video Codec:** `H.265` (cuts Wi-Fi bandwidth roughly in half on 2.4 GHz) or `H.264`
  - **Video Decoding:** `Software (Low Lag)` (`--hwdec=disabled`, avoids Intel VA-API stutter on Wayland) or `Auto (Hardware)`
  - **Resolution:** `Native`, `1280`, `1024`, `800`
  - **Bitrate:** `8M`, `4M`, `2M`, `1M`
  - **Max FPS:** `60`, `30`, `15`
  - **Video Buffer:** `0 ms`, `50 ms`, `100 ms`
  - **Audio Forwarding:** `On` / `Off`
  - **Stay Awake:** `On` / `Off`
  - **Phone Screen:** `Keep On` / `Turn Off`

## Prerequisites

- Linux desktop with GTK / Zenity (tested on Debian 13 + GNOME Wayland)
- [`scrcpy`](https://github.com/Genymobile/scrcpy) (in `PATH` or extracted under `~/.local/opt/`)
- `adb` (Android Platform Tools)
- `zenity`
- `notify-send` *(optional, for desktop notifications)*

On Debian/Ubuntu:

```bash
sudo apt install adb zenity libnotify-bin
```

Install `scrcpy` from your distro packages or the official [scrcpy releases](https://github.com/Genymobile/scrcpy/releases) (you can extract the Linux tarball to `~/.local/opt/` and symlink it into `~/.local/bin/scrcpy`).

## Installation

```bash
git clone https://github.com/RashithRandlE/mirror-phone.git
cd mirror-phone
chmod +x install.sh uninstall.sh bin/mirror-phone
./install.sh
```

This installs:
- `~/.local/bin/mirror-phone`
- `~/.local/share/applications/mirror-phone.desktop`

## First-Time Android Setup (Wireless Debugging)

You only need to pair your phone **once**:

1. On your Android phone, enable **Developer options → Wireless debugging**.
2. Tap **Pair device with pairing code**.
3. Run once in your terminal:
   ```bash
   adb pair <phone-ip>:<pairing-port> <6-digit-code>
   ```
4. From then on, just open **Mirror Phone** from your app menu, enter the current Wireless debugging port (if it changed), and click **Start Mirror**.

> **Tip:** Plugging in a USB cable with USB debugging enabled works automatically too — with near-zero latency.

## Handy `scrcpy` Shortcuts

| Shortcut | Action |
| --- | --- |
| `Alt+F` | Toggle fullscreen |
| `Alt+O` | Turn phone screen off (keeps mirroring) |
| `Alt+Shift+O` | Turn phone screen back on |
| `Alt+H` | Home button |
| `Alt+B` | Back button |
| `Alt+M` | Menu button |

## Troubleshooting

- **Black screen on lock screen / PIN / banking apps**
  This is enforced by Android's `FLAG_SECURE` security flag on non-rooted devices. You can still unlock on the phone once (keep **Stay Awake** `On`), or click the black `scrcpy` window and type your PIN/password blindly on your keyboard.
- **Phone swipes instantly, but the laptop display lags**
  - Switch **Video Decoding** to `Software (Low Lag)` (helps on Intel GPUs under Wayland).
  - Set **Video Buffer** to `0 ms` and **Video Codec** to `H.265`.
  - If your phone is on **2.4 GHz Wi-Fi**, frames hop `Phone → Router → Laptop` on a narrow half-duplex channel. Switching both devices to **5 GHz Wi-Fi**, using a **phone hotspot**, or plugging in **USB** will dramatically improve smoothness.

## Uninstall

```bash
./uninstall.sh          # keeps ~/.config/mirror-phone
./uninstall.sh --purge  # removes saved settings too
```

## License

[MIT](LICENSE)
