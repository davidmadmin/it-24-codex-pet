# IT-24 Codex Pet

IT-24 is a custom animated companion for the Codex desktop app. It was designed
as a calm, professional systems robot inspired by e-commerce UX work, shop
development, operational analytics, and warehouse automation.

![IT-24 animation contact sheet](previews/contact-sheet.png)

## Version 1.1

The natural-motion update keeps IT-24's visual design while improving animation
continuity:

- Pointer hover now triggers an attentive ready stance instead of a hand wave.
- The hop uses compression, lift, apex, landing, and recovery at stable scale.
- Failure shows brief disappointment followed by a composed recovery.
- Active work connects research, statistics, and coding as one planted motion.
- Review moves continuously from inspection to presenting the attached display.

## Active Work Loop

Codex exposes one generic active-work state to pets. IT-24 uses its six frames
as a repeating work sequence:

1. Cool-blue sensor scanning for research.
2. Amber KPI bars for statistics and operational analysis.
3. Blue-white interface taps for coding.

These phases are visual storytelling inside one animation. Codex does not
currently tell a pet whether the underlying task is specifically research,
analytics, or coding.

![IT-24 active work animation](previews/animations/running.gif)

## Install

Clone the repository and run:

```bash
./scripts/install.sh
```

The script installs the package to:

```text
~/.codex/pets/it-24/
```

Alternatively, copy `pet/pet.json` and `pet/spritesheet.webp` to that directory
manually.

In Codex, open **Settings > Appearance > Pets**, refresh custom pets, and select
**IT-24**. Use `/pet` or **Wake Pet** to show the floating companion.

## Animation States

| State | Frames | Codex condition |
| --- | ---: | --- |
| `idle` | 6 | Codex is inactive or ready |
| `running-right` | 8 | The overlay pet moves right |
| `running-left` | 8 | The overlay pet moves left |
| `waving` | 4 | Pointer hover; attentive ready stance |
| `jumping` | 5 | App-controlled positive/reactive movement |
| `failed` | 8 | A task fails, is blocked, or is cancelled |
| `waiting` | 6 | Codex needs approval, clarification, or user input |
| `running` | 6 | Codex is actively processing a task |
| `review` | 6 | Work is ready for review or inspection |

## Codex Pet Format

The app reads a fixed sprite atlas:

- WebP with transparency
- `1536 x 1872` pixels
- 8 columns by 9 rows
- `192 x 208` pixels per cell
- Unused cells fully transparent

The install manifest is `pet/pet.json`.

## Repository Layout

```text
pet/                 Installable Codex package
source/canonical-base.png
source/rows/         Selected generated animation strips
source/prompts/      Generation prompts
previews/            Contact sheet and GIF previews
qa/                  Deterministic validation evidence
scripts/install.sh   Local installer
```

## Validation

The included atlas passed:

- Exact atlas dimension and RGBA validation.
- Used/unused cell occupancy checks.
- Transparent-pixel residue checks.
- Per-frame component inspection.
- Visual consistency and animation-state review.
- Loop, baseline, apparent-scale, and first-to-last transition review.

See `qa/validation.json` and `qa/review.json`.

## Branding And Attribution

IT-24 incorporates the black INTRA-TEC symbol supplied by the project's creator
for this personal pet. No public redistribution license for the mark or mascot
artwork is asserted. The symbol's white source-image background is not part of
the mark.

This repository is a personal project by David (`davidmadmin`). It is not an
official OpenAI project and is not presented as an official INTRA-TEC release.

## License

Repository scripts and documentation are available under the MIT License.
INTRA-TEC names, marks, logos, and the IT-24 visual artwork are excluded from
that license and remain rights-reserved. See [TRADEMARKS.md](TRADEMARKS.md).
