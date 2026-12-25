---
# qou-kzcn
$schema: bean/1.0.0
title: 'Lean: the cup algebra Vac(V) is Koszul at every n (exact 0 → A → Aⁿ → A → k → 0)'
status: in-progress
type: task
priority: normal
tags:
    - claimed:thread-cmsg_01CLiYvjTLE97k3bqmy2GDQM2BnWr1Lgbwtoj9eJkZAruF
created_at: 2026-12-25T14:15:00Z
updated_at: 2026-12-25T14:15:00Z
parent: qou-rtxm
---

Claimed by project thread "Prove the n = 2 Koszul dual ranks" (Dec 25 restart). Extends MathlibExt/QuantumPlaneKoszul (n = 2, PR 15609) to every invertible cup: d₂ h = (h ℓ_j)_j with ℓ_j = Σ_i E_ij x_i, d₁ (f_j) = Σ f_j x_j, augmentation. Route: injectivity of d₂ and exactness at A from the normal-word basis (CupAlgebraHilbertInstance, words avoiding x_a x_b), exactness at Aⁿ by rank count from the Hilbert recursion h_d = n h_{d−1} − h_{d−2}. Generic proofs in MathlibExt; no new T3 crossing (see qou-n280). Math PR needs Carl's own tap.
