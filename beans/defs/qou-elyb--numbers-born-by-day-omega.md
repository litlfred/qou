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
- [ ] Second reading (read 2027-01-02 at dead94eb323c, five clauses open); owner card (wording changes); merged.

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
