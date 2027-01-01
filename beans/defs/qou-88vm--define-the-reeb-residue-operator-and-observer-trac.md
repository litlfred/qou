---
# qou-88vm
$schema: bean/1.0.0
title: Define the Reeb residue operator and observer trace on forms for conj:topological-charge-quantization
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - brings-surface
created_at: 2026-12-11T20:47:31Z
updated_at: 2026-12-27T16:01:19Z
parent: b9cj
---

Owner card 2026-12-11 ("Apply all"). The Lean predicate Res_xi >> Phi = Phi held trivially at Res_xi = id and was retired to fsh-guts; the block has no Lean ref. Missing objects: the Reeb residue operator on the Frobenius-Hopf aether and the observer trace on differential forms. Done when both are defined in Lean on real objects and the quantisation statement is stated as a named def : Prop (then proved or refuted).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).



## 2026-12-27 10:28Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



# qou-88vm: quantisation of the topological charge

Status: proved in Lean, card posted 2026-12-27 (cmsg_01H9cBvdoT3vcjHkS7QAyTqgREwqfUnHqq4RfsFGkVXKQC).
Branch wip/reeb-residue (local), commit d0e9411369; copy of the Lean at /mnt/project-files/reeb-residue/ReebResidue.lean.
New file MathlibExt/ReebResidue.lean: reebStep, reebDeriv, IsThermal, res, res_unique, id_ne_res,
IsObserverTrace, observerTrace_eq, ChargeQuantisation, chargeQuantisation, isThermal_two. Standard axioms.
Open part: the finite-order charge step (residue not unique there).

litlfred/qou#20700 is with the merge manager. Close this bean when it merges.



## 2026-12-27 16:02Z: litlfred/qou#20700 merged (2ff45236db)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.
