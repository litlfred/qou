---
# qou-hjsc
$schema: bean/1.0.0
title: 'Universal braid branching: formalise restriction of the seminormal rep rho_lambda to H_3'
status: todo
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:56:38Z
updated_at: 2026-12-14T23:39:24Z
parent: qou-59vq
---

Block prop:universal-braid-branching (mass-endomorphism). On 2026-12-11 the base-character table was computed in Lean from the Hoefsmit matrices over a commutative ring (universal_braid_branching_hoefsmit, hoef_trace_M_sq, hoef_trace_M_cube) and the closed form was proved over any commutative ring from the one-cell-removal rule. Remaining: prove that rule for the actual seminormal representation (HeckeTemperleyLieb/SeminormalRep.lean seminormalRep): T_1, T_2 act on a standard tableau only through the entries 1, 2, 3, so the trace of any word in T_1, T_2 on rho_lambda equals the sum over skew tableaux of lambda/mu of its trace on rho_mu (mu a partition of 3). This needs the restriction of a standard tableau to its first entries and a block decomposition of genMat 1, genMat 2.
