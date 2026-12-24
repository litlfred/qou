---
# qou-wz23
$schema: bean/1.0.0
title: 'Wenzl 1988, Corollary 2.3 and Theorem 2.2: path idempotents of the Hecke algebra'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T21:05:00Z
updated_at: 2026-12-24T00:35:00Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"), 2026-12-23.

Cited results: wenzl1988#corollary:2.3 (parts a to e) and wenzl1988#theorem:2.2.

What main already has: `HeckeSplit.exists_split_quantum_integers` (the splitting when [1], ..., [n+1] are units, which is Wenzl's "n-regular") and `SkewHowe.tabIdem` (the idempotents when every 1 - q^m is a unit).

## Done when
- [x] Corollary 2.3 (a) to (e) over every commutative ring where [1], ..., [n+1] are units, with the recursion through the restriction of tableaux.
- [x] Theorem 2.2 carries its claim id on a theorem.
- [x] Doc comments that cite numbers which the paper does not have (Theorem 2.1, Lemma 3.2 for the weight, Theorem 5) name the right result.

## Progress 2026-12-23
All three are done on the lane branch (`BraidKnotOctonion/WenzlPath/`: `OrthogonalForm.theorem_2_2`, `Corollary.corollary_2_3`), standard axioms only. The bean closes when the pull request merges.

Paper text that still gives wrong numbers from this paper (a change of paper text, so it waits for the owner's card): `mass-archimedean-realisation/rho-k-graded-expansion.md` ("Theorem 5 (Markov multiplicativity)" is equation (3.1)), and the literature notes of `schur-weyl-mass-decomposition`, `y-lambda-recipe-from-partition`, `macdonald-hook-telescope`, `wedderburn-trace-identity` ("Thm. 3.4", "Cor. 3.5", "Cor. 3.6" are Lemma 3.4, Lemma 3.5 and Theorem 3.6).

## Closed 2026-12-24

Merged in PR #18541 (merge commit a0ddce3459, 00:17Z): `WenzlPath/OrthogonalForm.lean` (Theorem 2.2) and `WenzlPath/Corollary.lean` (Corollary 2.3), over commutative rings; only irreducibility asks for a field. Wrong Wenzl numbers in paper text are not corrected yet: that needs the owner's card (noted on qou-rm32).
