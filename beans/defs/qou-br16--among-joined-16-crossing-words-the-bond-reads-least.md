---
# qou-br16
$schema: bean/1.0.0
title: 'Prove conj:bond-least-reading: among joined 16-crossing words the bond reads least'
status: todo
type: task
priority: normal
tags:
    - interaction
    - lean
created_at: 2026-12-28T17:35:28Z
updated_at: 2026-12-28T17:35:28Z
parent: qou-imr0
---

conj:bond-least-reading, for 1 < q < 3/2.

Evidence (exact, no floating point in the comparison): the words with 6 + 6 + 4 crossings, each nucleon one of the four unlinked nontrivial six-letter words, every pair of strands unlinked, the first nucleon at the first three places, up to exchanging commuting letters: 1824 words. Colour reading in the rank five model of def:colourless-pair-reading as a polynomial in q. 192 words have the reading of the bond. For every other reading, the numerator of (reading minus bond reading) has no root in (1, 3/2] and is positive. One class of 8 words crosses at q = 1.5553, so the bound on q is needed.

Scripts: project files, interaction-chapters-2026-12-28/particle-particle/checks (en.cpp lists the words, cr.py and cr3.py compare).

## Done when

A hand proof or a Lean proof of the list and the comparison.
