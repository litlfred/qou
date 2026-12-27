---
# qou-f8cp
$schema: bean/1.0.0
title: "The figure-eight knot complement is two regular ideal tetrahedra, of volume 2 Cl_2(pi/3)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T14:30:00Z
updated_at: 2026-12-27T15:10:00Z
---

Issue #20802. About a dozen pages cite `thurston1978` (some with Mostow) for this. Lean on main has the parts: `Word.exists_drawn_complement`, `Word.figureEight_table`, `gluing_criterion`. Join them.

## Done when

- One Lean theorem: homeomorphism of the complement of the drawn knot to two glued tetrahedra, complete hyperbolic structure, angles pi/3, volume 2 Cl_2(pi/3).
- One page, and links instead of the citations.
- An agent other than the author reads and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27 14:45Z: Lean done, `QOU.Core.FigureEightComplement.figureEight_complement` (standard axioms only). Page `q-geometry/figure-eight-complement` and its proof; thirteen pages link to it. Head f961de4f61 on claude/project-thread-g0novz, on top of qou-vidt. Waiting for a second reader.

2026-12-27 15:10Z: steps 1 and 2 of the proof page corrected after the second reader's remarks, head 5538aa43a9 (Lean unchanged since f961de4f61). Step 1 now defines the fold and the two adapted triangulations and derives the table; a program checked that the derived gluing is isomorphic to the table.
