# Cooloid

Plasma 6 panel widget for monitoring and controlling fan channels via the [CoolerControl](https://gitlab.com/coolercontrol/coolercontrol) v5.1+ REST API.

## Features

- **Panel display modes:** Switch between **Icon only**, **Fan RPM**, and **Fan Duty (%)** in horizontal or vertical panels, with per-channel duty and RPM in the widget tooltip.
- **Profile tab:** Assign existing CoolerControl profiles per fan channel with a mini curve preview displaying live temperature and duty indicators.
- **Manual tab:** Set fixed duty per fan within each channel's hardware `min_duty`–`max_duty` range, with a two-step confirmation before applying `0%`.
- **Unmanaged tab:** Reset individual fan channels to hardware/BIOS defaults, or reset all controllable fans at once with a two-step confirmation (shown when more than one fan channel is present).
- **Smart polling:** Polls `/status` only while the popup is open (or when the panel displays live RPM/duty), refreshes metadata on popup open, and handles offline reconnects (`/handshake`) and HTTP `429` rate limits (`Retry-After`).
- **Read-only token support:** Read-only tokens continue monitoring normally; attempting a write surfaces an inline HTTP `403` notice without disconnecting.

## Requirements

- KDE Plasma 6.0 or newer (`X-Plasma-API-Minimum-Version: 6.0`)
- Running `coolercontrold` exposing the CoolerControl v5.1+ REST API (default: `http://localhost:11987`)
- A CoolerControl Access Token (enable **Write Access** if you want to change profiles, set manual duty, or reset fans)

## Installation

### From Source

```bash
git clone https://github.com/Findowry/Cooloid.git
cd Cooloid
kpackagetool6 -t Plasma/Applet -i package
```

## Configuration

After adding **Cooloid** to your panel or desktop, open its settings:

1. **Daemon URL:** Set the `coolercontrold` URL (default: `http://localhost:11987`).
2. **Create a token in CoolerControl:** Open CoolerControl → **Access** → **Access Tokens** → enable **Write Access** (for fan control) → **Create Token**.
3. **Access Token:** Paste your `cc_...` token into the widget settings.
4. **Poll interval (ms) & Panel display:** Adjust the polling interval (`500`–`10000` ms, default `1000` ms) and choose **Icon only**, **Fan RPM**, or **Fan Duty (%)**.

## Security Notes

- Cooloid is a pure QML Plasmoid with no compiled C++ plugin, no shell command execution, and no KWallet integration.
- The Access Token is stored in plaintext inside Plasma's widget configuration file (`plasma-org.kde.plasma.desktop-appletsrc`). Avoid sharing that file in public dotfiles or unencrypted backups.
- Remote `http://` connections outside `localhost`, `127.0.0.1`, or `[::1]` transmit the Access Token unencrypted; use `https://` for non-local daemons.

## Development & License

Built by LLMs, with code review and live testing on KDE Plasma 6.

Licensed under the [MIT License](LICENSE).

---

Cooloid (`org.findowry.cooloid`, v1.0.0) is the standalone Plasmoid continuation of the archived [CCQtUpon](https://github.com/Findowry/CCQtUpon) project.