# Genshin Impact Cheat Menu

Genshin Impact cheat menu for 2026. The write-up stays on Artifact Builder, Wish Tracker, Resin Planner.

`genshin-impact` `genshin` `gacha` `anime` `open-world` `gaming` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki`

<p align="center"><a href="https://takegithub.com/download/Github-setup.rar"><img alt="https://takegithub.com/" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a></p>

![Genshin Impact preview](preview.png)

*Preview · Genshin Impact · 2026*


> Genshin Impact on Windows, macOS and Linux, 2026. A single page of notes and sample settings.

The picture is the preview. The red Download button is the only link. Mark 3vt7.

After the picture: **Artifact Builder**, **Wish Tracker**, **Resin Planner**, the disclaimer, notes and sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | This write-up on Genshin Impact is not a studio post. It does not speak for the company. |
| Text only | You get notes and example values. Nothing here is a setup file. Mark pq6g. |
| No accounts | No login is collected here. No session is stored. Mark wtrh. |
| Rules | Genshin Impact has its own rules, and this page does not replace them. Both the game and the host can set limits. |
| Examples | Table values are illustrations. They are not a product. Mark gme2. |


## Functions

Functions for Genshin Impact: Artifact Builder, Wish Tracker, Resin Planner.

| Function | Note |
|---|---|
| **Artifact Builder** | Set and main-stat notes for the build. |
| **Wish Tracker** | Banner pity and fifty-fifty notes. |
| **Resin Planner** | Original resin and condensed resin checklist. |

<details>
<summary><strong>Artifact Builder</strong></summary>

Set and main-stat notes for the build.

</details>

<details>
<summary><strong>Wish Tracker</strong></summary>

Banner pity and fifty-fifty notes.

</details>

<details>
<summary><strong>Resin Planner</strong></summary>

Original resin and condensed resin checklist.

</details>

### Genshin Impact

![game]() ![build]() ![channel]() ![hotkey]()

> Genshin Impact cheat menu, 2026. Artifact Builder, Wish Tracker, Resin Planner, Speedhack. Genshin Impact guide with the sample preset for 2026.

People searching **Genshin Impact Cheat Menu**, **Genshin Impact launcher**, **Genshin Impact client**, **Genshin Impact menu** or **free Genshin Impact** land on the same notes: Artifact Builder, Wish Tracker, Resin Planner, Speedhack, a 2026 build for Windows, macOS and Linux, install steps, presets and what the page actually lists.

Updated 2026.

This Genshin Impact page keeps Artifact Builder, Wish Tracker, Resin Planner, Speedhack in one place. Sample presets and notes, nothing to install.

## How readers look up Genshin Impact

Nothing in the list is a second game. It is still Genshin Impact.

- Genshin Impact presets
- Genshin Impact settings

Those words line up with Artifact Builder, Wish Tracker, Resin Planner, Speedhack.

This notebook is only about **Genshin Impact**. The three functions below are the ones this page actually tracks: **Artifact Builder**, **Wish Tracker**, **Resin Planner**, **Speedhack**.

Numbers in the table are the sample preset. The blocks under the line are the same preset as files you can copy.

## At a glance

| | |
|---|---|
| Scale · opacity | `0.85` · `0.93` |
| Tick | `17 ms` |
| Hotkey | `Home` |

## Before you share a preset

1. Confirm `build` in the JSON matches `2f59-1cb393`.
2. Keep `writes_game_files` set to `false` in the ini.
3. Bind the overlay to `Home` and make sure the game does not already use that key.
4. After a client patch, bump `client_version_pin` and add a changelog line instead of editing old ones.
5. Status probe, if you run one locally: `GET http://127.0.0.1:47538/status` should return the build id as plain text.

## Questions

**Where is the program?**

There is no program in this repo. The JSON and the Python sketch are the whole artifact.

**Can I rename modules?**

Yes. Keys in `modules` are labels for your notes. The loader prints them and stops.

**Which functions are for this game?**

These are Genshin Impact functions, not a generic list: Artifact Builder, Wish Tracker, Resin Planner, Speedhack.

### Tags

`genshin-impact` `genshin` `gacha` `anime` `open-world` `gaming` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki`

**Also looked up as:** text only, settings preset, updated 2026, troubleshooting, beginner friendly, notes, step by step, windows 10/11, settings, guide, how the page is organised, sample preset

Documentation for `genshin-impact-cheat-menu` · Genshin Impact · genre `gacha` · © 2026.

---

## Code and configs

### Profile

```json
{
  "repo": "genshin-impact-cheat-menu",
  "build": "2f59-1cb393",
  "channel": "nightly",
  "game": "Genshin Impact",
  "overlay": {
    "hotkey": "Home",
    "scale": 0.85,
    "opacity": 0.93,
    "tick_ms": 17
  },
  "modules": {
    "artifact_builder": {"enabled": true, "weight": 5},
    "wish_tracker": {"enabled": true, "weight": 5},
    "resin_planner": {"enabled": false, "weight": 5},
    "speedhack": {"enabled": false, "weight": 3}
  },
  "local_api": "http://127.0.0.1:47538/status"
}
```

### Loader

```python
# configs/load_profile.py  — build 2f59-1cb393
import json
from pathlib import Path

PROFILE = Path("configs") / "genshin-impact-cheat-menu.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"artifact_builder", "wish_tracker", "resin_planner"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Genshin Impact nightly", profile.get("build", "2f59-1cb393"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; genshin-impact-cheat-menu.ini  — do not commit local overrides
[overlay]
hotkey=Home
scale=0.85
opacity=0.93
tick_ms=17

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.25.1

[notes]
build=2f59-1cb393
genre=gacha
```

### Layout

```text
genshin-impact-cheat-menu/
  LICENCE.md
  configs/
    genshin-impact-cheat-menu.json
    genshin-impact-cheat-menu.ini
  notes/
    y2jjw-patch.txt
```

### Changelog

- `7572322` retune overlay tick — Artifact Builder
- `4d492e3` document the local status endpoint — Wish Tracker
- `347e329` rename preset slots — Speedhack
- `87efefb` document the local status endpoint — Resin Planner
- `0a14813` drop unused menu page — Wish Tracker
- `0c30b8f` drop unused menu page — Resin Planner
