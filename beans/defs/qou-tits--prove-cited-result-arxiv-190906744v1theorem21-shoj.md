---
# qou-tits
$schema: bean/1.0.0
title: Prove cited result arxiv-1909.06744v1#theorem:2.1 (shoji2019) in Lean
status: todo
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T17:29:18Z
updated_at: 2026-12-24T01:02:33Z
parent: qou-5vkl
---

Cited result `arxiv-1909.06744v1#theorem:2.1` (shoji2019) is stated in Lean but not proved: `cited-result-audit.py` puts it on the rung **stated**, i.e. the linked declarations are named hypotheses with no proof (origin/main 25f7442672, 2026-12-23).

Lean: `HeckeTemperleyLieb/SpringerCorrespondenceGLn.lean`
Declarations: `QOU.Springer.SpringerThm21`

Statement as extracted (may be garbled by PDF extraction): Let x ∈Guni. (i) Hi(Bx, ¯Ql) has a structure of Sn-module, called the Springer representa- tion of Sn. (ii) H2dx(Bx, ¯Ql) is an irreducible Sn-module. (iii) The map x 7→H2dx(Bx, ¯Ql) induces a “canoni

## Done when
- [ ] A theorem with no `sorry` or axiom states the result, over a commutative ring where the result allows it (owner rule 2026-12-23), and carries `Cited result: arxiv-1909.06744v1#theorem:2.1` in its doc comment.
- [ ] `cited-result-audit.py` reports it as **proved**.

No empirical values in the proof. List: /mnt/project-files/milestone-drain-2026-12-22/round5/cited-34-unproved.tsv. Filed by lane 3 (session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW) at the request of the lane 1 thread.

2026-12-23T17:43:32Z, lane R5-N7: `SpringerThm21 S` without `PointCounts S` is a statement about arbitrary data, so it is not true for every `S`; the hypothesis cannot simply be dropped (see also qou-spg1, completed). What remains is to construct the action on the cohomology of the actual Springer fibres and prove the two counts for it. Mathlib has no etale cohomology. An algebraic route over commutative rings: the Garsia–Procesi ring of the shape (the cohomology ring of the fibre by De Concini–Procesi and Tanisaki), with the theorem that its top degree is the Specht module. That proves an algebraic model, not the etale statement.

## Finding 2026-12-23 (lane R5-N1): statement to correct
`SpringerThm21 S` is a claim about an arbitrary `SpringerData S`, whose spaces `H` and action are free. For such S the claim can fail, so no theorem `forall S, SpringerThm21 S` exists. It becomes provable only when `H^i(B_x)` is defined (l-adic cohomology of the Springer fibre is not in Mathlib). What can be proved from the present definitions: clause (iv) implies (ii) and (iii), by the classification of unipotent classes and of the Specht modules. Not claimed.



## 2026-12-24 01:02Z Saito PBW thread (relayed)
litlfred/qou#18604 is with the merge steward. It proves that clause (iv) of Springer's theorem implies (ii) and (iii), and that every clause holds for the Garsia-Procesi rings with no hypothesis. Shoji's Theorem 2.1 is about étale cohomology and stays CITED; do not count it as proved. Remaining: identify these rings with the cohomology of the Springer fibres (De Concini-Procesi, Tanisaki).
