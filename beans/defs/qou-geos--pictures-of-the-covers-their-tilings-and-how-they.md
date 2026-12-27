---
# qou-geos
$schema: bean/1.0.0
title: 'Pictures of the covers, their tilings and how they connect'
status: in-progress
type: task
priority: normal
tags:
    - bring-geometry
    - figures
created_at: 2026-12-27T04:20:00Z
updated_at: 2026-12-27T11:30:00Z
parent: qou-geoc
blocked_by:
    - qou-geo1
    - qou-geo2
    - qou-geo3
    - qou-geo5
    - qou-geoe
---

litlfred, 2026-12-27: *"Can we add some illustrations to the the illustrate? These various covers their tilings and how they're connected. We don't need to do it now but once things do land and we get this figured out, that'll be a work item to make a comprehensive set of pictures to make this easier for people to visualize."*
Mirrors issue #20415. Waits for the maps it draws: qou-geo1, qou-geo2, qou-geo3, qou-geo5 and qou-geoe.
Pictures wanted: the {5,4} tiling of H² over Bring over the icosahedral sphere, with the 12 + 12 halves coloured; the cone and SU(2) as fibres of one family; the reduction at 2 as two spheres meeting in five points; the pair of Podleś spheres at q and 1/q with the one axis that survives; the 24 pentagons over the proton's 12 tetrahedra; the arctan chart on one fibre.
Follow the `visual-development` cycle: requirements accepted before drawing. Existing: `bring-kepler-small-stellated.md`, `bring-branch-point-sim.md`, qou-ftm4, issue #11034, PR #362.

Notes of 2026-12-27: `/mnt/project-files/proton-twelve-2026-12-27/` (`joint-diagram.md`, `bring-tiling.md`, `pre-archimedean.md`, `reeb-charge.md`).

## Done when

The set is accepted by litlfred and placed on the pages it explains.

## Requirements and first draft, 2026-12-27

Ten pictures, each with the one point it makes, what it rests on and its standing: [requirements](https://claude.ai/artifact/Xin7RKDoek7tESQxkjRXhh). Picture 1 (the {5,4} tiling, one copy of Bring's surface, and the icosahedron below) is drafted in two styles, computed and checked exactly: `/mnt/project-files/bring-geometry-2026-12-27/pictures/`, with its script. The style is on a card for litlfred. Not done: the blind review panel, and the other nine pictures.

## The set drawn and reviewed, 2026-12-27

litlfred chose greys with one blue. All ten pictures are drawn, with captions: [page](https://claude.ai/artifact/ELxZaQkfG5EQcvSUYE9ujf). Scripts, SVG, PNG and witnesses: `/mnt/project-files/bring-geometry-2026-12-27/pictures/`.

Blind panel (design, mathematics, cold reader) and a fourth reader of pictures with captions. No count, label or angle was wrong. Corrected after review: the arrow "forget the direction" is by hand, not Lean; only the *standard* Podleś sphere is the circle quotient of SU_q(2); "three times" on a line is with multiplicity; the left group of picture 3 acts on the universal cover of the unit tangent bundle; the q range is q > 0, q ≠ 1. The last changes were checked by the author of the drawings only.

Found on the way (for qou-geoj): S₄ acts freely on the 24 pentagons but not on the 12 tetrahedra, where stabilisers have order 2. The pairing needs three choices: the coordinate, a double transposition, and one of four matchings.

Open: which pictures go into the paper, asked on a card.

## Placed in the paper, 2026-12-27

litlfred chose "Place the five settled ones": pictures 1, 2, 3, 4 and 7 are in PR 20589 (four on Bring's surface, one in q-geometry), handed to the merge steward. Still to place: 5 (by hand, needs a proof), 6 and 9 (their Lean is not on main), 8 (needs three choices, qou-geoj), 10 (contains a reading, qou-geok).

2026-12-27: five of the ten pictures are on main (PR #20589). The other five wait: one drawn by hand, two on proofs not on main, one on three choices, one on a reading.
