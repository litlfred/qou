---
# qou-lvlf
title: Sort the definitions that mention a basis, matrix, order or ground vertex, and restate the faulty ones
status: in-progress
type: task
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:57:59Z
updated_at: 2026-12-28T21:36:34Z
parent: qou-x2v3
---

First count by words: 95 of 375 definitions. This is not a count of faults. Read each and sort into: a declared chart (keep); answer independent of the basis but defined through it (restate, add a chart theorem); answer depends on the basis or path (repair). Known so far: `def:stable-atom`, `def:unstable-atom`, `def:lp-stable` (bean `qou-kvok`), `def:demand-profile`, `def:lepton-number-categorical`, `def:electrical-network`, `def:atomic-mass-gb-nf`.

Restatements go to the owner in small groups, as cards.

Evidence: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.


2026-12-28: all 100 definitions with a hit were read (docs/audits/chart-in-definition-verdicts.json, PR #21410): 59 sound, 11 charts, 12 restate, 18 depend on a choice. List: python3 scripts/chart-in-definition-audit.py --list. Next: owner cards in small groups, first the 18 that depend on a choice. A further chart from PR #21403: the finite part at t = 1 of the regular-representation generating function depends on the coordinate.
