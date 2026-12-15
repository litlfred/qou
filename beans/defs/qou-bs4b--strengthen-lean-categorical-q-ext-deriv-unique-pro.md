---
# qou-bs4b
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-q-ext-deriv-unique — prove idempotency of the contact projection'
status: in-progress
type: task
tags:
    - lean
created_at: 2026-12-08T00:28:19Z
updated_at: 2026-12-15T13:30:00Z
parent: qou-u3jb
---

lean.ref is QOU.QExtDeriv.existsUnique_dq with pi_V idempotent as a hypothesis. Strengthen: prove pi_V o pi_V = pi_V for pi_V = Theta_A wedge iota_xi from iota_xi^2 = 0, graded Leibniz for iota_xi and Theta_A(xi) = 1, then instantiate existsUnique_dq so the block prop:categorical-q-ext-deriv-unique needs no idempotency hypothesis in the de Rham case.

2026-12-15 (thread 'Strengthen seven QOU-chapter Lean proofs'): PR #14649 (issue #14645), head fc09b98a, with the merge steward. Idempotency proved (QOU.ContactProjection.piV_idem); lean.ref now QOU.ContactProjection.q_ext_deriv_unique, no idempotency hypothesis in the contact case. Independent agreement review pass recorded. Complete when #14649 merges.
