---
# qou-hjsc
$schema: bean/1.0.0
title: 'Universal braid branching: formalise restriction of the seminormal rep rho_lambda to H_3'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:56:38Z
updated_at: 2026-12-22T15:49:27Z
parent: qou-59vq
---

Block prop:universal-braid-branching (mass-endomorphism). On 2026-12-11 the base-character table was computed in Lean from the Hoefsmit matrices over a commutative ring (universal_braid_branching_hoefsmit, hoef_trace_M_sq, hoef_trace_M_cube) and the closed form was proved over any commutative ring from the one-cell-removal rule. Remaining: prove that rule for the actual seminormal representation (HeckeTemperleyLieb/SeminormalRep.lean seminormalRep): T_1, T_2 act on a standard tableau only through the entries 1, 2, 3, so the trace of any word in T_1, T_2 on rho_lambda equals the sum over skew tableaux of lambda/mu of its trace on rho_mu (mu a partition of 3). This needs the restriction of a standard tableau to its first entries and a block decomposition of genMat 1, genMat 2.


- 2026-12-22: claimed by the drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR). Plan: discharge h_rec of universal_braid_branching for the real seminormal traces, using trace_seminormalRep_heckeIncl (one-cell removal, on main) and a bridge between corners and oneCellRemovals.


## 2026-12-22, backlog lane 2 (evening)

Backlog lane 2 (evening): the remaining rule is proved on branch lane2-markov-weights: QOU.SchurWeyl.SeminormalRestriction.trace_restrict (restriction of the seminormal representation to the first strands, by skew tableaux) and QOU.SchurWeyl.ThreeStrandCharacters.universal_braid_character, over any commutative ring where q and 1 - q^m are units. Same work as qou-urho. To be closed when that branch merges.


- 2026-12-22: the restriction rule is proved on branch claude/qou-hjsc-seminormal-restriction (BraidKnotOctonion/SeminormalRestriction.lean, trace_seminormalRepEndOf_heckeInclIter, ring form). Owner card posted before the PR.


- 2026-12-22 drum thread: proved in BraidKnotOctonion/SeminormalRestriction.lean (trace_seminormalRepEndOf_heckeInclIter), PR #17314. Owner card: 'Add the Lean file only' — lean.ref of prop:universal-braid-branching unchanged.


- 2026-12-22: PR #17314 closed. Lane 2's owner-approved trace_restrict (issue #17098) is the same theorem and reuses fDimSkew and heckeInclLE.
