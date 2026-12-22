---
# qou-su2p
$schema: bean/1.0.0
title: 'SU(2) representations and sl_2 modules: prove the passage from the group to the Lie algebra'
status: in-progress
type: task
priority: high
created_at: 2026-12-22T23:06:08Z
updated_at: 2026-12-22T23:06:08Z
---

**Goal.** Prove in Lean the step that three blocks still cite: finite-dimensional continuous complex representations of SU(2) and finite-dimensional modules over sl_2(C) correspond, with the same tensor products, invariant subspaces, isomorphisms and swap symmetry.

**Blocks that keep `provedIn` until then:** prop:su2-clebsch-gordan and prop:sym2-adjoint-traceless-spin-two (Fulton-Harris), prop:spin-labels at q = 1 (Kassel Ch. V). The sl_2 and U_q(sl_2) halves are proved: Sl2Mod.su2_clebsch_gordan, Sl2Mod.sym2_adjoint_iso, UqSl2Mod.spin_labels.

**Done when:**
- [ ] the Clebsch-Gordan decomposition, with the Sym^2/Lambda^2 placement, is stated and proved for representations of the group SU(2)
- [ ] every irreducible finite-dimensional continuous representation of SU(2) is isomorphic to one V_j
- [ ] the three blocks point at those theorems and `provedIn` is removed

Owner direction 2026-12-22: results are to be fully proved in Lean and not cited.
