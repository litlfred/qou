---
# qou-elvm
$schema: bean/1.0.0
title: "One Lean theorem stating every item: seven pages (ordered Farkas, cemetery group, descent lemma, plaquette loops, Bernoulli recursion, multiplicative formal group, Pauli ladder)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T06:36:00Z
updated_at: 2026-12-28T06:36:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21232.

## Done when
- [ ] Each page has one Lean theorem that states all of its items, over a commutative ring where the statement allows it.
- [ ] Second reading (signed 2026-12-28 at 7cc1dbdf70, on 2 clauses); owner card; merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 7cc1dbdf70: the seven pages against the seven `*_every_item` statements and the definitions they use. I compiled the seven files and the files they build on; each theorem uses only propext, Classical.choice and Quot.sound. No page text changes in this batch.

- `aether-parameter-formal-group`: L(s) = -log(1 - s) in divided power series is additive for F and has the coefficients (n-1)! on the coordinate, so it is the logarithm. "log q" for q with constant term 1 is the right reading over a general ring.
- `bernoulli-numbers-integer-recursion`: the T with cos · T = sin is unique, so it is the series of tan, and (2k-1)! t_(2k-1) is the tangent number of the page.
- `pauli-ladder-vacuum-scalar`: `fillings n k` is exactly the set of fillings with total level k, so its size is the coefficient of t^k.
- `ordered-ring-farkas`, `plaquette-loop-area-law`: every item is there.

Two clauses. The proofs are in `/mnt/project-files/second-readings/` and compile against this head with the standard axioms.

1. `cemetery-group-emergence`: the page speaks of modules M and N, and the theorem of lists of pairs. The link is proved in `KLRInductionCharacter`, but the theorem that the page names does not use it. `cemetery-group-on-modules.lean` has the page on modules: `cemetery_modules` for both induction products, and `coarse_kernel_not_closed_modules`, which builds L(ab) ⊕ L(ba)⟨1⟩ as a graded module of the KLR algebra over any commutative ring, with τ(M) = 0 and τ(M ∘ L(c)) = 2. `exists_admissible` shows that suitable polynomials Q exist. The page should then name a theorem that states these.
2. `descent-lemma`: the page has End_C(A_n) in a category C, and the theorem has R-linear endomorphisms of modules only. `descent` in `descent-in-a-linear-category.lean` gives the surjective linear map, and the surjective algebra homomorphism on the commutant of e, for every split pair in a linear category.

Note, not a condition: in the tower part the counits are not stated. They follow from the other equations, and `tower-counit.lean` has them in two lines.

**Clauses settled, read at 75f73473f6.** Both additions are in. `cemetery_group_modules_every_item`, which the page and its proof page now name, states both parts on graded modules of the KLR algebra over a commutative ring, and that admissible polynomials exist. `descent_lemma_every_item` has the clause for every split pair in a linear category, and the counits of the tower. I read them and compiled the changed files; standard axioms only. The second reading is complete.

Merged, PR #21234.
