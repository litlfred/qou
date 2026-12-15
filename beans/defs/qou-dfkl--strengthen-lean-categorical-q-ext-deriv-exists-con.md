---
# qou-dfkl
$schema: bean/1.0.0
title: 'Strengthen Lean: categorical-q-ext-deriv-exists — construct pi_V and the graded pieces'
status: in-progress
type: task
tags:
    - lean
created_at: 2026-12-08T00:28:19Z
updated_at: 2026-12-15T13:30:00Z
parent: qou-u3jb
---

lean.ref is QOU.QExtDeriv.dq, a definition for arbitrary d : X -> Y and pi_V : Y -> Y. Strengthen: construct the contact projection pi_V = Theta_A wedge iota_xi on Omega^(k+1)(A) and the de Rham differential between graded pieces, and instantiate dq there, so the block prop:categorical-q-ext-deriv-exists holds for the actual Omega^k(A) rather than for parameters.

2026-12-15 (thread 'Strengthen seven QOU-chapter Lean proofs'): PR #14649 (issue #14645), head fc09b98a, with the merge steward. QOU.ContactProjection constructs π_V = θ∘ι and proves it idempotent from ι² = 0 + Cartan relation; exterior-algebra model in MathlibExt.ContactProjection; block lean.ref now QOU.ContactProjection.q_ext_deriv_exists. Not done: the de Rham d (stays any morphism into the forms) and the grading. Complete when #14649 merges.
