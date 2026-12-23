---
# qou-wz23
title: 'Wenzl 1988, Corollary 2.3 and Theorem 2.2: path idempotents of the Hecke algebra'
status: in-progress
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T21:05:00Z
updated_at: 2026-12-23T21:05:00Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"), 2026-12-23.

Cited results: wenzl1988#corollary:2.3 (parts a to e) and wenzl1988#theorem:2.2.

What main already has: `HeckeSplit.exists_split_quantum_integers` (the splitting when [1], ..., [n+1] are units, which is Wenzl's "n-regular") and `SkewHowe.tabIdem` (the idempotents when every 1 - q^m is a unit).

## Done when
- [ ] Corollary 2.3 (a) to (e) over every commutative ring where [1], ..., [n+1] are units, with the recursion through the restriction of tableaux.
- [ ] Theorem 2.2 carries its claim id on a theorem.
- [ ] Doc comments that cite numbers which the paper does not have (Theorem 2.1, Lemma 3.2 for the weight, Theorem 5) name the right result.
