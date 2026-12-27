---
# qou-ch2g
$schema: bean/1.0.0
title: 'GAP: Euler characteristic of a triangulation equals 2 - 2g (split from qou-0nr6)'
status: in-progress
type: task
priority: low
tags:
    - mathlib-gap
    - bring-foundations
created_at: 2026-12-27T11:05:00Z
updated_at: 2026-12-27T11:45:00Z
parent: qou-6qbv
---

Split out of qou-0nr6 on 2026-12-27 (thread "Prove Radó triangulation in Lean"; owner ask "keep draining", coordinator relay chose the split).

**Statement wanted.** For a finite triangulation `T` of a compact connected surface, `#V - #E + #F` (`FiniteTriangulation.eulerChar`, in qou `MathlibExt/Rado/Triangulation.lean` from PR #20427, and in `tools/lean-rado`) equals `2 - 2g`, where `g` is the genus defined homologically (rank of H₁ is 2g), or equals the singular-homology Euler characteristic.

**Why it is not urgent.** `MathlibExt/BranchedCoverRiemannHurwitz.lean` (PR #20427) takes `chi = 2 - 2g` as a hypothesis (`riemann_hurwitz_genus`), and qou-0nr6 is a backup route since the map-first ruling.

**Route.** Simplicial homology of the realization equals singular homology (the comparison theorem), which with Mathlib's homology API gives independence of the triangulation. Several sessions. `MathlibExt/AffineSimplicialEmbedding.lean` and `MayerVietorisEuler` in the corpus already compute homological Euler characteristics; check them first.

No axiom or class may stand in for it.

2026-12-27 claimed (thread "Prove Radó triangulation in Lean"; coordinator relay of owner "keep draining"). Literature and corpus check first.

2026-12-27 algebraic half: PR 20569 (issue 20568), tools/lean-rado/Rado/SimplicialHomology.lean: mod-2 chain complex, d1 o d2 = 0, eulerChar_eq_betti (#V-#E+#F = b0-b1+b2), sorry-free, standard axioms. STILL OPEN: simplicial vs singular homology comparison (Betti numbers depend only on the space). Keep open.
