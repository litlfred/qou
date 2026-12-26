---
# qou-t3d1
$schema: bean/1.0.0
title: 'Drain the 15844 admit: split PhaseBoundaryMinorZeros (matrix-use 2, per-theorem 3)'
status: completed
type: task
priority: normal
tags:
    - strangler-admit
created_at: 2026-12-19T15:00:00Z
updated_at: 2026-12-24T07:48:31Z
parent: qou-t3cf
---

On 2026-12-19 at 14:50Z the owner tapped "Admit temporarily, then drain" on the card in the thread "Write proof sketches as full proofs". This followed the owner's ruling at 13:38Z: "Not permanent admit on strangulations. Need to fix once others land."

Admitted in PR 15844:
- `docs/audits/matrix-use-baseline.json`: `lean/QOU/Transcendental/Confinement/PhaseBoundaryMinorZeros.lean` type 2.
- `docs/audits/transcendental-per-theorem-baseline.json`: the same module, debt 3.

Drain, once the other PRs have landed:
- Move `laurent_unitZeros_finite`, `principalMinor_unitZeros_finite` and `principalMinor_zeros_gt_one_finite` to a Core module over a domain.
- State the minors through the End or Gram route. Case 4 of the matrix-to-end skill may keep Matrix; if it does, ask the owner.
- Run `--shrink` on both baselines.

## 2026-12-19 16:00Z — partly drained (PR 15844, head 5cce558965)

- `laurent_unitZeros_finite` moved to `QOU/Confinement/PhaseBoundaryMinorZeros.lean`, over `[CommRing R] [IsDomain R]`.
- The per-theorem admit is down from 3 to 2. The two principal-minor theorems stay in the Transcendental module, now stated over a generic domain.
- A first attempt (c4185b2bfb) moved them to Core too. The pre-transcription ratchet then flagged the module as new post-transcription T4 (0 -> 4), so it was reverted.
- What is left: debt 2 and matrix-use type 2. Clearing either needs a Matrix-free statement of the minors, or an owner ruling that T4 Gram-minor modules may sit outside the boundary.



## 2026-12-24 07:40Z claimed
Claimed by 'Build knot-theory Lean layer' (refill after litlfred asked why threads sit idle). Any PR that changes a printed or predicted number must be marked needs-owner-merge.



## 2026-12-24 07:49Z claim released
'Build knot-theory Lean layer' can't open a workspace because the account is at its session limit. The bean is free again.

## 2026-12-26 21:25Z — closed (knot-theory layer thread)

Already drained on main by afd41b6da40 ("t3cf: principal minor zeros & constant active support in pure Core (Module.End, no baselines)"): the principal-minor theorems are stated over `Module.End` in `MathlibExt/EndPrincipalBlock.lean` (`LaurentPolynomial.principalMinor_unitZeros_finite`), the Transcendental module `QOU/Transcendental/Confinement/PhaseBoundaryMinorZeros.lean` no longer exists, and neither `matrix-use-baseline.json` nor `transcendental-per-theorem-baseline.json` mentions it.
