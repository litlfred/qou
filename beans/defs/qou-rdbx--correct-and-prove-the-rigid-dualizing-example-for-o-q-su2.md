---
$schema: bean/1.0.0
title: 'Correct, then prove, the rigid dualizing complex of O_q(SU(2)) (ex:rigid-dualizing-brings)'
status: todo
type: task
priority: normal
created_at: 2026-12-23T03:30:00Z
updated_at: 2026-12-23T03:30:00Z
parent: qou-pcit
---

Found 2026-12-23 while proving `thm:dual-rigid-bimodule` (qou-rdcx). The example contradicts the definition it interprets:

- Step 4 takes the rigidity isomorphism to be `omega = RHom_{A^e}(A, A^e)`. That is the inverse dualizing complex; `def:rigid-dualizing-complex` says so and was corrected in issue #9179. The example was not.
- Step 2 shifts by `[-3]`; with `Ext^3_{A^e}(A, A^e)` in degree 3 the inverse complex is `A_sigma[-3]`, so the rigid one is its inverse, shifted by `[3]` and twisted by the inverse automorphism.
- Step 1 calls `O_q(SU(2))` Artin-Schelter regular; that notion is for connected graded algebras, and this one is filtered. The right statement is for Hopf algebras (Brown-Zhang).
- Step 3 (the values of the Nakayama automorphism) and Step 5 have no proof and no citation.

## Done when
The example states what is proved, in Lean, for `O_q(SU(2))` over a commutative ring with q a unit, or is reworded after litlfred's card. No claim made.
