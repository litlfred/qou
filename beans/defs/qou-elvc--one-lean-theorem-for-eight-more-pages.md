---
# qou-elvc
$schema: bean/1.0.0
title: "One Lean theorem stating every item: seven pages (vortex lines, twisted transport, channel ranks, strand maps, chirality pullback, hypercharge glue, quark slots)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T03:05:00Z
updated_at: 2026-12-28T03:05:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Pages vortex-lines-move-with-the-fluid, twisted-transport-energy-budget, channel-ranks, maps-between-strands-basis, chirality-pullback, hypercharge-glue-witt-class, slot-from-even-shape.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 807787dfea, on one clause); owner card; merged.

Head `elvc-head` 807787dfea stored on the storage branch, base main a531120392. All seven theorems compile and use only the standard axioms. Chern-Simons orientation was taken out (a draft exists; its dependencies are about 978 modules).

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 807787dfea: the seven pages against their theorems, with the definitions used. The seven files, the files that import them and the two sidecars compile (179 files in the import closure); axioms propext, Classical.choice, Quot.sound at most. Signed on one clause.

**Clause: vortex-lines-move-with-the-fluid.** After the four items the page states a fifth result in italics: in every real normed space E with a symmetric continuous bilinear form B, the form Ω_t(Dφ_t a, Dφ_t b) at φ_t(x) does not depend on t. `vortex_lines_move` does not state it. It is `vform_flow`, so it can be added as a last conjunct. A version with that conjunct, which compiles with the same axioms, is in the project files as second-readings/vortex-lines-move-all-statements.lean (it adds `universe u`, the conjunct, and one line of proof).

Checked on the other six:
- Hypercharge glue: 30 = 5 · 6 elements k(0,0,12) + j(1,1,5) give the quotient ℤ/5 with form 2k²/5. The new sentence in the proof is right: 2k² = 0 only for k = 0 in ℤ/5, so there is no Lagrangian and the order is exactly two. The passage from metric groups to the Witt group stays a citation, as the page says.
- Channel ranks and maps between strands: two-strand chirality is a hypothesis in Lean and part of axiom 5 in the definition on the page. The index shifts of the Chebyshev conditions agree.
- Quark slots, twisted transport, chirality pullback: every item is stated.

**Clause settled, read at 1f980ddb3f.** `vortex_lines_move` states the invariance of the vorticity form in every normed space as its last conjunct. It compiles; axioms propext, Classical.choice, Quot.sound. No other page or Lean text of this work has changed since 807787dfea.

Merged, PR #21191 (2026-12-28).
