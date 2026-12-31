---
# qou-bf0z
$schema: bean/1.0.0
title: Formalise missing statement clauses in prop:habiro-pochhammer-bridge (weighted Habiro ratio) and prop:markov-trace-ratio-exact (writhe framing & LP dual rescaling)
status: in-progress
type: bug
priority: normal
tags:
    - result-completeness
    - stabilization
    - lean
created_at: 2026-12-30T12:04:00Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
---

Caught during Wave-9 Batch-4 cold 3-round-trip `proof-narrative-lean-equiv` screening on `origin/main` @ `1416b836a58edb38e00fac849ad1028ba4913e71` (left unstamped as `pass`).

## Evidence (`origin/main` @ `1416b836a58`)

1. **`prop:habiro-pochhammer-bridge`** (`folio/meqou-standard-model/mass-archimedean-realisation/habiro-pochhammer-bridge.{ts,md}` -> `QOU.BraidKnot.HabiroPochhammerBridge`):
   - `.md` asserts the $a_m(u)$-weighted Habiro average ratio identity $\frac{\sum_m a_m(u)(q;q)_m}{\sum_m a_m(u)(u;u)_m} = \langle \prod_{k=1}^m (1 + u^k) \rangle_{\mathrm{Hab}}$, whereas `HabiroPochhammerBridge.lean` proves only the single-term Pochhammer product factorization $(q;q)_m = (u;u)_m \prod_{j=1}^m (1 + u^j)$ (omitting the weighted sum / cleared-denominator ratio identity).
2. **`prop:markov-trace-ratio-exact`** (`folio/meqou-standard-model/mass-archimedean-realisation/markov-trace-ratio-exact.{ts,md,lean}`):
   - `.md` asserts (a) the writhe-framed Jones ratio $J_{\beta_1}(q)/J_{\beta_2}(q) = (-q^{-3/2})^{w(\beta_2) - w(\beta_1)} \mathrm{tr}_M(\beta_1)/\mathrm{tr}_M(\beta_2)$ and (b) LP primal feasibility/minimiser invariance and dual optimality rescaling $(y_0, y, w) \leftrightarrow (c y_0, y, c w)$ under $\mathrm{tr}_M \mapsto c\,\mathrm{tr}_M$ ($c > 0$), whereas `markov-trace-ratio-exact.lean` omits both the writhe factor (`J₁ := C * tr_M₁`) and the LP primal/dual rescaling theorem (and `gram_entry_proportional` is `C * tr_M_ij = C * tr_M_ij := by rfl`).

## Acceptance Criteria
- Formalise and bundle the missing mathematical clauses over `[CommRing R]` / `[IsStrictOrderedRing R]` (or narrow the prose on an owner card if intended as prose-only commentary), then record a cold 4-key `proof-narrative-lean-equiv` attestation.

Claimed by Swarm-1 (2026-12-31 15:29Z)
