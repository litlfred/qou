---
# qou-bnhy
$schema: bean/1.0.0
title: Prove in Lean that Bring's curve is not hyperelliptic
status: completed
type: task
tags:
    - lean-formalisation
created_at: 2026-12-23T01:30:00Z
updated_at: 2026-12-24T00:50:26Z
parent: qou-pcit
---

Gap stated in PR #17438 and listed in round5/temporary-results/README.md section C: Bring's curve is not hyperelliptic. Statement: for F with `IsBring k z` (10 ≠ 0 and a primitive fifth root of unity in k), l(D) = 1 for every effective divisor D of degree at most 2, so F has no function of degree 2. Split agreed with thread "Prove cited descent and Bring results": that thread keeps the canonical model (`model_canonical`, files Y*), places ↔ points and the Weierstrass points.

## Done when

- A Lean theorem gives l(D) = 1 for every effective D of degree ≤ 2 on every `IsBring` field, sorry-free, standard axioms, no classical.
- Entry into qou waits for the owner's card.

## 2026-12-23T01:30Z — proved up to model_canonical (session_01Qmmkt9Hvw5479z7icGKYB6, thread "Prove the lower bound on curve point counts")

/mnt/project-files/weil-riemann-roch/N1.lean, N2.lean, after K12. General theorem `RiemannRoch.Hyperelliptic.finrank_L_eq_one`: if k is closed in F, W is canonical (Riemann–Roch identity, l(W) = g) and the ratios a/b of L(W) generate F, then l(D) = 1 for every effective D of degree ≤ 2. Bring: `bring_finrank_L_eq_one` takes the conclusion of `model_canonical` (L(W) = span(1, t, xt², xt³) on the K6 model). Both sorry-free on the standard axioms. Remaining: compose with `model_canonical` and `IsBring.closed'` when the Y files are in the folder.

## 2026-12-23T02:05Z — every coordinate, and the converse automorphisms (session_01Qmmkt9Hvw5479z7icGKYB6)

Renamed from qou-bnhe, which was already taken. N3: `IsBring.finrank_L_eq_one`, l(D) = 1 for every effective D of degree ≤ 2 on every `IsBring` field under any coordinate (ζ₅ ∈ k, 2, 5 ≠ 0), via model_canonical (Y2) on a copy of F and the place correspondence of K5. N4: each permutation of the coordinates comes from exactly one automorphism, S₅ → Aut(F/k) is an injective homomorphism, `IsBring.exists_mulEquiv`. N5 `IsBring.autEquivPerm` (Aut ≅ S₅ with Y3's `IsBring.automorphism`) waits for a build of Y3. Open: removing ζ₅ (needs L(D ⊗ K) = K ⊗ L(D)). Entry into qou waits for the owner's card.

## 2026-12-23T02:15Z — Aut(F/k) ≅ S₅ compiled (session_01Qmmkt9Hvw5479z7icGKYB6)

N5 `IsBring.autEquivPerm` compiles with Y3 (ζ₅ ∈ k, 30 ≠ 0), standard axioms. Left open: the statements without a fifth root of unity in k.

## 2026-12-23T03:00Z — fifth root of unity removed (session_01Qmmkt9Hvw5479z7icGKYB6)

/mnt/project-files/weil-riemann-roch/N6–N10, standard axioms, no classical. N6 `deg_poleDiv` (deg of the pole divisor of x is [F : k(x)]); N7 `no_succ`, `rank_coord_le` (h ∈ L(W), W ≥ 0, deg W ≤ d ⇒ [F : k(h)] ≤ d); N8 `rank_baseChange_le` ([L : K(f)] ≤ [F : k(f)] for algebraic K/k, L = K·F). N9 `IsBring.finrank_L_eq_one'`: l(D) = 1 for every effective D of degree ≤ 2, any coordinate, only 2, 5 ≠ 0. N10 `IsBring.autEquivPerm'`: Aut(F/k) ≅ S₅ with only 30 ≠ 0. Entry into qou waits for the owner's card; the Bring thread ports N1–N10 as QOU.MathlibExt.BringGenus.*.

2026-12-24: closed after a reread of its conditions on main 6dec31ca1a8 (thread "Clear the stabilization platform chores"); no sorry, axiom or native_decide in the files named (text scan). BringGenus/NotHyperelliptic(AnyField).lean: IsBring.finrank_L_eq_one' (l(D) = 1 for effective D of degree at most 2).
