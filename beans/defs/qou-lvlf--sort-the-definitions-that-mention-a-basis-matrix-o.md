---
# qou-lvlf
title: Sort the definitions that mention a basis, matrix, order or ground vertex, and restate the faulty ones
status: in-progress
type: task
priority: high
tags:
    - coordinate-free
created_at: 2026-12-28T20:57:59Z
updated_at: 2026-12-28T22:47:50Z
parent: qou-x2v3
---

First count by words: 95 of 375 definitions. This is not a count of faults. Read each and sort into: a declared chart (keep); answer independent of the basis but defined through it (restate, add a chart theorem); answer depends on the basis or path (repair). Known so far: `def:stable-atom`, `def:unstable-atom`, `def:lp-stable` (bean `qou-kvok`), `def:demand-profile`, `def:lepton-number-categorical`, `def:electrical-network`, `def:atomic-mass-gb-nf`.

Restatements go to the owner in small groups, as cards.

Evidence: `docs/audits/2026-12-28-coordinate-free-networks-analysis.md`.


2026-12-28: all 100 definitions with a hit were read (docs/audits/chart-in-definition-verdicts.json, PR #21410): 59 sound, 11 charts, 12 restate, 18 depend on a choice. List: python3 scripts/chart-in-definition-audit.py --list. Next: owner cards in small groups, first the 18 that depend on a choice. A further chart from PR #21403: the finite part at t = 1 of the regular-representation generating function depends on the coordinate.


2026-12-28 grouping of the 18:
- Card posted (qou-kvok): lp-stable, stable-atom, unstable-atom. Word or closed braid?
- Same question, wait for that answer: confined-particle, demand-profile, lepton-number-categorical, q-energy, beta-decay-skein, breit-wheeler-pair-production.
- Nucleon order: atomic-braid, canonical-braid-interface-composition, typed-garside-element, derived-mass-formula-light-isotopes. Already ruled 2026-12-19 (no ordering may be chosen; search for a canonical one), 2026-12-24 (say the order is assumed) and 2026-12-27 (rearrange and minimise again). No new card on the order itself; the pages need wording that follows those rulings.
- Basis or section choice: curvature-rank, quaternionic-spectral-resolvents, frobenius-dual-h3, gs-quotient-ideals-I8-I9, brings-coordinate-ring. To be examined next.

2026-12-28: lp-stable, stable-atom, unstable-atom are sound (f66ec2a6e9); 15 choice-dependent definitions left. Next: confined-particle, demand-profile, lepton-number-categorical, q-energy, beta-decay-skein, breit-wheeler-pair-production; then the four on nucleon order (wording, rulings 12-19/12-24/12-27); then curvature-rank, quaternionic-spectral-resolvents, frobenius-dual-h3, gs-quotient-ideals-I8-I9, brings-coordinate-ring. Then the 12 to restate.
