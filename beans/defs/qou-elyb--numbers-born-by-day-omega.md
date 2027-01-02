---
# qou-elyb
$schema: bean/1.0.0
title: "Surreal numbers born by day omega, and the false birthday claims"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T04:12:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21476

Pages: birthday-grading, birthday-grading-substrate, birthday-grading-remark, birthday-grading-archimedean, standard-part-classical-limit, standard-part-functor, surreal-blowup-examples.

## Done when
- [x] One Lean theorem states the corrected claims (birthday_strata_every_item, difference_quotient_every_item).
- [ ] Second reading (signed 2027-01-02 at 189f25cd8f47); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at dead94eb323c: the seven pages against `birthday_strata_every_item`, `difference_quotient_every_item` and `birthdayStage`.

Agree. The corrections are right: the list of the numbers born by day `omega`; `2e`, `e^2`, `omega^2`, `4 + 2e`; no bound for products; `hbar_q` and `d_H(q)`
born after day `omega`; the standard part of the Jackson derivative and of rational functions. Conway's numbers are an instance of `SurrealField`.

Five clauses are open.
1. `rem:birthday-grading-remark` states `b(0) = 0`, `b(n) = n`, `b(1/2) = 2` and `b(pi) = omega`, and the substrate page states that `2q - 1 = 1 + 2e`
   is born after day `omega`. Please add these to `birthday_strata_every_item`.
2. The pages `birthday-grading-archimedean` and `standard-part-functor` state that the morphisms with coefficients in a subring, which contains the structure
   constants and the coefficients of the identities, form a sub-category, and that `St` is a functor, linear and monoidal. I found no Lean statement of this.
   One lemma for a category with bases, a subring and a ring homomorphism on it would cover both pages.
3. `standard-part-classical-limit`: the sentence on the birthday of `4 + 2e` is in `birthday_strata_every_item`, not in the named theorem; please link
   `rem:birthday-grading-remark` there. The last sentence, "at `q = 1 + e` the standard part is `F(1)`", needs `g(1) != 0`.
4. `surreal-blowup-calculus-table-data`, last row: "choice of finite surreal, birthday at most omega" is false, for example for `4 + 2e`. With "real number" it is
   true. This table is not on the list of the seven pages, but it repeats the corrected error.
5. The same table gives `omega^omega` the birthday `omega^omega`. This is true. `birthday_toSurreal` has it for the ordinal, and I found no statement that the
   ordinal is the surreal power. Please add it, or call the entry the ordinal.

How it was checked: the theorem compiles here on Lean 4.24 in the version before the port (commit 887061bd1bf9) and uses only `propext`,
`Classical.choice`, `Quot.sound`. Its statement is the same at dead94eb323c; I compared the texts. I did not compile the Lean 4.35 version.
The port takes the surreal numbers from the package `CombinatorialGames`. The birthday is still the least birthday of a game for the number, and
`nadd_eq_val_add` identifies the two natural sums.

Settled at 189f25cd8f47, all five clauses. 1: `b(0)`, `b(n)`, `b(1/2)`, `b(pi)` and the birthday of `1 + 2e` are in `birthday_strata_every_item`. 2: the sub-category for
every subring and the functor for every ring homomorphism are in `structure_constant_functor_every_item`, and the two pages have their cases in
`coefficient_rings_every_item` and `standard_part_functor_every_item`. 3: the link and the condition `g(1) != 0` are on the page. 4 and 5: the table says "a real
number" and "the ordinal `omega^omega`", and the birthday of every ordinal is in the theorem.

Two links to correct, no mathematics: `birthday-grading-archimedean.md` and `standard-part-classical-limit.md` still have `{#standard-part-functor}` without the
prefix `meqou-foundations:`, although the term is now defined in that volume.
Remark, not a condition: the theorem gives the tensor product over the reals as a bilinear operation with the interchange law. It does not construct the
associator there, and the page does not claim it.
How it was checked: I compiled the changed files here on Lean 4.24, with small changes of syntax and of import names in my copy, not in the statements, on the older versions of the files below them. The theorems use only
`propext`, `Classical.choice`, `Quot.sound`. I did not compile on Lean 4.35. The author reports the build of the dependent files as unfinished.
