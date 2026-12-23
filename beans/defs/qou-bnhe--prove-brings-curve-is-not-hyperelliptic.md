---
# qou-bnhe
$schema: bean/1.0.0
title: Prove in Lean that Bring's curve is not hyperelliptic
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-23T01:30:00Z
updated_at: 2026-12-23T02:05:00Z
parent: qou-pcit
---

Gap stated in PR #17438 and listed in round5/temporary-results/README.md section C: Bring's curve is not hyperelliptic. Statement: for F with `IsBring k z` (10 ≠ 0 and a primitive fifth root of unity in k), l(D) = 1 for every effective divisor D of degree at most 2, so F has no function of degree 2. Split agreed with thread "Prove cited descent and Bring results": that thread keeps the canonical model (`model_canonical`, files Y*), places ↔ points and the Weierstrass points.

## Done when

- A Lean theorem gives l(D) = 1 for every effective D of degree ≤ 2 on every `IsBring` field, sorry-free, standard axioms, no classical.
- Entry into qou waits for the owner's card.

## 2026-12-23T01:30Z — proved up to model_canonical (session_01Qmmkt9Hvw5479z7icGKYB6, thread "Prove the lower bound on curve point counts")

/mnt/project-files/weil-riemann-roch/N1.lean, N2.lean, after K12. General theorem `RiemannRoch.Hyperelliptic.finrank_L_eq_one`: if k is closed in F, W is canonical (Riemann–Roch identity, l(W) = g) and the ratios a/b of L(W) generate F, then l(D) = 1 for every effective D of degree ≤ 2. Bring: `bring_finrank_L_eq_one` takes the conclusion of `model_canonical` (L(W) = span(1, t, xt², xt³) on the K6 model). Both sorry-free on the standard axioms. Remaining: compose with `model_canonical` and `IsBring.closed'` when the Y files are in the folder.
