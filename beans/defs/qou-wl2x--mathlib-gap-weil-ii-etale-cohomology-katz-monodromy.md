---
# qou-wl2x
$schema: bean/1.0.0
title: 'MATHLIB GAP: Deligne Weil II + étale cohomology (needed for Katz monodromy / Kowalski independence)'
status: todo
type: task
priority: normal
tags:
    - lean
    - mathlib-gap
    - rh
    - char-p
    - paper-qou
created_at: 2026-12-04T21:27:00Z
updated_at: 2026-12-14T23:38:52Z
parent: qou-rtxm
---

## Why

Carl (2026-12-04 4:25 PM ET, thread "RH restatement", msg cmsg_01CLiYvjTLE97k3bqmy2GDQMMnXmtPSCJEH4fvB7KyGu4p): "bean up to add -- needs Deligne's Weil II and étale cohomology, and Mathlib has neither."

Kowalski (2008) proves that the Frobenius angles of most curves in a family over F_q are Q-linearly independent. The proof combines (a) Katz's theorem that the geometric monodromy of the family is Sp_2g (Katz–Sarnak 1999), which rests on Deligne's Weil II and étale cohomology; (b) Chebotarev for function fields; (c) the large sieve; (d) an algebraic lemma (full hyperoctahedral Galois group W(C_g) ⇒ no nontrivial multiplicative relations among the roots).

(d) and the implication (a)+(b)+(c) ⇒ independence are being proved on branch claude/kowalski-algebraic-core-2026-12-04. (a) stays a named cited class because Mathlib v4.24.0 has no étale cohomology, no ℓ-adic sheaves, and no Weil II.

## To do

- [ ] Track upstream Mathlib progress on étale cohomology / ℓ-adic sheaves.
- [ ] When available: discharge the Katz monodromy class, then Kowalski unconditionally.
- [ ] Until then: keep the named class; never use it as proved.
