# Desktop Framework

> A modular desktop framework for Hyprland with a unified CLI, pipeline-driven workflows, and plugin-based theming.

Desktop Framework transforms a traditional Hyprland configuration into a structured, modular, and maintainable system.

Instead of managing independent configuration files and scripts, Desktop Framework provides a unified command-line interface, modular components, a plugin-based theme engine, and pipeline-driven automation for managing the desktop.

---

## Features

* Unified `desktop` CLI
* Modular desktop architecture
* Pipeline-driven wallpaper engine
* Wallust-based theming
* Dynamic Wallust integration
* Waybar module
* Hyprlock module
* SwayNC module
* Rofi launcher module
* Powermenu module
* Session management
* Built-in diagnostics (`desktop doctor`)
* Desktop backup and update commands

---

## Project Status

**Current Version:** `v2.0.0`

Status:

* Tested with simulated desktop tools; needs testing on real hardware

## Repository Structure

```text
desktop-framework/
├── desktop/
│   ├── commands/
│   ├── configs/
│   ├── core/
│   ├── modules/
│   ├── pipelines/
│   └── scripts/
│
├── docs/
├── assets/
├── .github/
│
├── install.sh
├── uninstall.sh
├── update.sh
│
├── README.md
├── CHANGELOG.md
├── LICENSE
└── CONTRIBUTING.md
```

## Install

```bash
./install.sh --dry-run   # preview
./install.sh
desktop validate
desktop session start
```

Settings live in `~/.config/desktop-framework/config.sh`. Run `./uninstall.sh` to restore your old configs.
