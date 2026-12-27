---
# qou-ctpv
$schema: bean/1.0.0
title: "Pages that cite a theorem this paper already proves: link to the proof"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T08:20:00Z
updated_at: 2026-12-27T08:20:00Z
parent: qou-5vkl
---

Issue #20493. Two theorems are proved in Lean, but pages still cite them as outside input:

- Magnus–Peluso (reduced Burau of B₃ faithful): `prop:gauge-hecke-braid-three-faithful`. Four pages.
- Poincaré's polyhedron theorem for ideal tetrahedra: `idealPoincarePolyhedron`; volumes `quotientVolume_figureEight_proved`, `quotientVolume_fiveTwo_proved`. Four pages.

## Done when

- The pages link to the proofs, keep the credit, and say what stays cited.
- An agent other than the author reads the changes and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.
