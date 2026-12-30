---
# qou-vdbd
$schema: bean/1.0.0
title: 'Prove Van den Bergh duality for O_q(SU(2)) in all degrees'
status: completed
type: task
priority: normal
created_at: 2026-12-23T04:35:00Z
updated_at: 2026-12-23T09:28:00Z
parent: qou-pcit
---

Follow-on of qou-rdbx. `thm:rigid-dualizing-oq-su2` gives conditions 1 and 2 of `def:rigid-dualizing-complex` and the duality in degree 3 only. Condition 3 of the definition has no proof, and its formula names no twist and no coefficient bimodule.

Goal, in Lean: for A = O_q(SU(2)) over a commutative ring, q a unit, every bimodule N and every i, `Ext^i_{A^e}(A, N) = Tor_{3-i}^{A^e}(U, N)`, natural in N, with `U = Ext^3_{A^e}(A, A^e)`, the bimodule A twisted by the Nakayama automorphism. General form: any module resolved by the Koszul complex of `MathlibExt/QuantumKoszul`.

## Done when
The theorem is in the paper with an explanatory proof, read by another Claude, and merged after litlfred's card. The wording of condition 3 is litlfred's choice, on the same card.
Claimed by the thread "Complete the universe chapter, blocks A–M" (branch `claude/rigid-dualizing-quantum-sl2`).

## Progress 2026-12-23

Proved: `QOU.QuantumObservableUniverses.vanDenBergh_oqSU2` (`Ext^i(A, N) = H_{3-i}(A, N^nu)`, natural in N, over any commutative ring and any unit q; `H_j = 0` for `j > 3`), branch `claude/van-den-bergh-duality-sl2` (2b2d876351), stacked on qou-rdbx. Text and explanatory proof are written; KG check passes. Open: agreement reading, ratchets, preflight, owner card (with the wording of condition 3).

05:30Z: every check and the agreement reading pass (db875f2811); owner card posted. The fix of `def:rigid-dualizing-complex` (condition 3 becomes the dualizing property; `A` any algebra over a field) is ready on `claude/rigid-dualizing-condition-three`, with a Lean form of all three conditions (`IsRigidDualizing`, complexes with one nonzero term) and `thm:rigid-dualizing-examples` proved and read. It is an option on the same card. PR text: /tmp/gw/vdb-pr.md, copied to round5/temporary-results. Old wording goes to fsh-guts when the PR opens. Not covered: complexes with several nonzero terms.

2026-12-23 09:28Z: completed. PR https://github.com/litlfred/qou/pull/18075 is merged. Condition 3 of def:rigid-dualizing-complex is merged too: https://github.com/litlfred/qou/pull/18076.
