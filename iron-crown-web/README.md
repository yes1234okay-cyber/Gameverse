# IRON CROWN — Browser Vertical Slice
A mobile-friendly, single-player 3D browser prototype for Chapter One: **Ashes in the Snow**.

## Run
Open `index.html` from a static web server (ES modules require HTTP). It imports Three.js 0.160 from jsDelivr and Google Fonts. Internet access is required for those CDN assets. For a quick local server, run `python -m http.server 8000` in this directory and open `http://localhost:8000`.

## Controls
- Desktop: WASD / arrows move, Shift sprint, Space strike, Q Arc Pulse, E interact.
- Mobile: on-screen directional pad and action buttons.
- Approach people and glowing objects, then interact.

## Included vertical-slice systems
- Third-person 3D camera and procedural snowbound Frostvale village
- Player avatar, NPCs, hostile scouts, named captain encounter
- Chapter-one objective chain, dialogue choices and side-story collectible
- Melee, area pulse, enemy health, player vitality, XP/Insight and level-up
- Touch controls and responsive HUD

## Important
This is an early gameplay vertical slice, not a finished game. It uses procedural placeholder geometry and requires playtesting, asset art, animation, sound, save data, accessibility work and performance profiling. The web build is a separate prototype; Roblox conversion will use the Luau project under `iron-crown/`. All characters and setting are original. Comic-book influence is expressed through bold archetypes, dramatic reveals, artifacts, factions and power progression rather than copied protected characters or designs.
