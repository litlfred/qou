---
# qou-bcqt
$schema: bean/1.0.0
title: "The closure of a braid is its quantum trace, for the vector representation of gl_d over any commutative ring"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T16:50:00Z
updated_at: 2026-12-27T16:50:00Z
---

`prop:markov-trace-frobenius-selection` cites Turaev for "the closure of a braid is this quantum trace", and `rem:categorical-trace-is-the-markov-trace` cites Reshetikhin-Turaev for the trace on the tensor representation. Lean on main has the parts: `value_braidClosure` (state sum of a braid closure as a weighted trace), `value_sl2Model_braidClosure` (d = 2), `JimboGLEnd.jimboMarkovE` (the weighted trace is a Markov trace for every d) and `markovTrace_unique` (any commutative ring). No page states the theorem.

## Done when

- Lean, over any commutative ring, for every d: the state sum of the closed braid diagram is Tr(K^n rho(beta)), and Tr(K^n rho(x)) is [d]^n times the Markov trace with z = q^d/[d], for every x in the Hecke algebra.
- A theorem page states it and the citing pages link to it.
- An agent other than the author reads and signs here (signed 2026-12-27, on one condition); the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 217905066d: the statement page, the proof, the changed pages, and the Lean theorem `braid_closure_is_quantum_trace`.

1. **Weights.** Those of the page are those of `glModel`. The weight of a positive crossing is the coefficient of the entering pair in Ř applied to the leaving pair, and of a negative crossing the same with Ř⁻¹ = Ř − (q − q⁻¹). `K i = q^(2i+1−d)` with labels from 0 is the page's q^(2a−1−d) with labels from 1. Each closing arc turns once and has weight K.
2. **Statement.** The three items are what the Lean theorem states, including that the parameter z and the trace exist exactly when [d] is a unit, for every Markov trace family.
3. **Proof.** The telescoping sums are right, as are the quadratic relation, the factor q^d − (q − q⁻¹)[d] = q^(−d) for the negative crossing, and the argument for item 3.

Independent program (q = 3/2, d = 1, 2, 3, random braids on two and three strands): the state sum satisfies all identities of item 2, and the inverse and braid relations.

Lean: all 286 files of the repository that the theorem needs were compiled or reused unchanged from my earlier runs, without error or `sorry`. Axioms: propext, Classical.choice, Quot.sound.

**Condition: `braiding-markov-vertex-operator-intro`.** "Summing the entries of the braiding over all labellings of the closed diagram gives Tr(K^{⊗n}ρ(β))" leaves out the weights of the closing arcs. Without them the sum is Tr ρ(β). Add "with the weights of the closing arcs".

**Suggestion for the proof of item 2.** Say why only the diagonal coefficient at the last place counts: x acts on the first n places only, and Ř keeps the two letters, so when the last letter is the same before and after, the letter at place n is unchanged too.

**Condition settled, read at a31dec8531.** The introduction now says "with the weights of the closing arcs", and the proof of item 2 says why only the diagonal coefficients of Ř count.

2026-12-27: merged as PR #20915.
