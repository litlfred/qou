---
# qou-5fdx
$schema: bean/1.0.0
title: 'Gravity B: prove or refute conj:gravitational-coupling-fefferman'
status: completed
type: task
priority: normal
created_at: 2026-11-29T16:44:44Z
updated_at: 2026-12-07T17:03:17Z
parent: qou-e5dy
---

Stated in #10363: a functional E[Θ] on contact CR 3-manifolds, natural in the categorical data, whose Euler–Lagrange equation with the q-action gives a field equation with coupling κ(q). Open: prove, refute, or narrow.

Source: /mnt/project-files/gravity-newton-g-2026-11-29/report.md (filed 2026-11-29 by the thread "File today's explorations under milestones").

## 2026-12-07 — claimed (thread "Derive the Standard Model scope", owner: "Work all including the three generations")

## 2026-12-07 — refuted as stated (draft PR #12888)
`QOU/Core/FeffermanFibreSourceObstruction.lean` (sorry-free, standard axioms): contracting G + Λg = κT with the null fibre generator K gives G(K,K) = κT(K,K); G(K,K) = Ric(K,K) = 1/2 on the Fefferman metric (Sparling–Graham Ric(K,K) > 0 in general), and every source pulled back from M has T(K,K) = 0. No κ, no Λ (`no_einstein_pulledBack`). The working source ½ξ⊗ξ is fibre-coupled (ξ(K) = 1). Narrowed route B (add a fibre-coupled term) is proposed in docs/audits/2026-12-07-gravity-route-b-fibre-obstruction.md; restating the conjecture block needs the owner.

## 2026-12-07 — closed: PR #12888 merged
The bean asked to prove, refute or narrow. The 2026-11-29 form is refuted (fibre obstruction, Lean ring-first). The conjecture was restated with a fibre-coupled source on the owner's card. The restated conjecture stays open as conj:gravitational-coupling-fefferman under epic qou-e5dy.
