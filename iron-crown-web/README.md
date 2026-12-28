# IRON CROWN — Chapter One: Ashes in the Snow

A single-player, mobile-friendly third-person 3D browser vertical slice. The original game universe takes inspiration from the scale and visual drama of superhero comics while using original characters, lore, factions and designs.

## Run locally
Serve this folder over HTTP (ES modules are blocked by many browsers when opening a file directly):

```bash
python -m http.server 8000
```

Then open http://localhost:8000.

The page loads Three.js 0.160 and display fonts from public CDNs, so an internet connection is required for those resources.

## Controls

| Action | Keyboard | Touch |
|---|---|---|
| Move | WASD / Arrow keys | Direction pad |
| Sprint | Shift | Hold direction |
| Strike | Space | STRIKE |
| Arc Pulse | Q | ARC PULSE |
| Dodge | F | DODGE |
| Interact / speak | E | TALK |
| Field journal | J | JOURNAL button |
| Save | P | SAVE button |

## Chapter One content
- Frostvale village blockout with timber shelters, frozen creek, old stone arch, pine forest, snow drifts and falling snow.
- Third-person follow camera, custom player silhouette, three named NPCs and story dialogue.
- Opening mission chain: Tomas, Mara, medicine delivery, workshop recovery, ridge scouts, refuge supplies, signal fire and Ridge Captain.
- Optional Lost Locket discovery and journal clue.
- Melee hit checks, Arc Pulse area damage, dodge window, player vitality, enemy AI and a two-phase captain encounter with a telegraphed attack.
- XP, Insight, level-ups, local browser save/resume and a minimap.
- Comic-book-style splash panels for major story reveals and the chapter cliffhanger.

## Saving
Progress is stored in this browser's local storage. It does not sync between devices or browsers. Use Save before clearing browser data.

## Deployment
The repository includes .github/workflows/iron-crown-pages.yml. It syntax-checks the game module and uploads this folder to GitHub Pages on pushes to iron-crown-dev.

One-time repository setting still required: open the repository's Settings → Pages and set the publishing source to GitHub Actions. The current first deployment reported that Pages is not enabled, so no public game URL is live yet. Once Pages is enabled, push a change to iron-crown-web/ or run the workflow manually to deploy.

## Honest status
This is a playable-code vertical slice, not a finished AAA game or a Roblox-ready production build. The current character and environment are procedural low-poly placeholders. There are no custom skeletal animations, voice acting, full soundtrack, cloud saves, controller remapping, or engine-level QA yet. The Node syntax check passes in GitHub Actions; real device/browser playtesting is still required. The Roblox Luau project remains separate under iron-crown/.
