# Changelog

All notable changes to Desktop Framework are documented in this file.

---

## v2.0.0

* Installer backs up existing configs, supports `--dry-run`, and has a matching uninstaller
* Wallust templates in the repo replace the external theme engine
* User settings in `~/.config/desktop-framework/config.sh`, with multi-monitor detection
* New: `desktop wallpaper pick`, `desktop wallpaper set`, timed rotation, `desktop module start|stop`
* Fixed: reload and doctor stopping early, empty help, incomplete backups, SwayNC reload and doctor,
  power menu, lock config path, Waybar JSON escaping, repeating wallpapers
* `desktop update` no longer upgrades the system unless given `--system`
* Removed unused duplicate scripts

---

## v1.0.0

### Added

* Unified `desktop` CLI
* Modular architecture
* Plugin-based theme engine
* Pipeline engine
* Wallpaper framework
* Session manager
* Waybar module
* Hyprlock module
* Rofi module
* SwayNC module
* Powermenu module
* Wallpaper automation
* Dynamic Wallust integration
* Backup command
* Update command
* Validation tools
* Desktop doctor
* Desktop status

### Changed

* Converted traditional dotfiles into a modular desktop framework.
* Standardized module lifecycle.
* Unified desktop management through a single CLI.

### Release

Initial stable public release.
