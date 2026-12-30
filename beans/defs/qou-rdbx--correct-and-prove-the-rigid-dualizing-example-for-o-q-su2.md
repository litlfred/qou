---
# qou-rdbx
$schema: bean/1.0.0
title: 'Correct, then prove, the rigid dualizing complex of O_q(SU(2)) (ex:rigid-dualizing-brings)'
status: completed
type: task
priority: normal
created_at: 2026-12-23T03:30:00Z
updated_at: 2026-12-23T09:28:00Z
parent: qou-pcit
---

Found 2026-12-23 while proving `thm:dual-rigid-bimodule` (qou-rdcx). The example contradicts the definition it interprets:

- Step 4 takes the rigidity isomorphism to be `omega = RHom_{A^e}(A, A^e)`. That is the inverse dualizing complex; `def:rigid-dualizing-complex` says so and was corrected in issue #9179. The example was not.
- Step 2 shifts by `[-3]`; with `Ext^3_{A^e}(A, A^e)` in degree 3 the inverse complex is `A_sigma[-3]`, so the rigid one is its inverse, shifted by `[3]` and twisted by the inverse automorphism.
- Step 1 calls `O_q(SU(2))` Artin-Schelter regular; that notion is for connected graded algebras, and this one is filtered. The right statement is for Hopf algebras (Brown-Zhang).
- Step 3 (the values of the Nakayama automorphism) and Step 5 have no proof and no citation.

## Done when
The example states what is proved, in Lean, for `O_q(SU(2))` over a commutative ring with q a unit, or is reworded after litlfred's card. No claim made.

Claimed 2026-12-23 by thread "Complete the universe chapter, blocks A–M", https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW. Route: for A = O_q(SL_2) over a commutative ring with q a unit, b and c are normal regular elements and A/(b, c) is the Laurent polynomial ring in a, so the trivial module has an explicit free resolution of length 3; its dual is again exact; then the Hopf structure carries Ext over A to Ext over the enveloping algebra. The physical last paragraph is outside the claim and goes on a card.

## Progress 2026-12-23

Proved as one theorem, `QOU.QuantumObservableUniverses.rigid_dualizing_oqSU2`, over any commutative ring and for any unit `q`, on the branch `claude/rigid-dualizing-quantum-sl2` (13b8cb0c55, contains the branch of qou-rdcx). Text, explanatory proof and corrected example are on the branch. KG check passes. Open: agreement reading, paper preflight, owner card, pull request after the one of qou-rdcx.

Later on 2026-12-23: agreement reading passed (9b27bc7563), all 14 ratchets clean, preflight passes at 23ae45e124, owner card posted. Waits for the tap, and for qou-rdcx to merge first.

2026-12-23 09:28Z: completed. PR https://github.com/litlfred/qou/pull/18073 is merged.
