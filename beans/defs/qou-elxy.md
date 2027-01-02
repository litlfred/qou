---
# qou-elxy
$schema: bean/1.0.0
title: "Small cases of the rigid dualizing complex of O_q(SU(2))"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T03:26:00Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-pcg3
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21473

Page: rigid-dualizing-brings.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2027-01-02 at dead94eb323c); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 8960d86265e6: `ex:rigid-dualizing-brings` against `small_cases_every_item`. It compiles here and uses only `propext`, `Classical.choice`,
`Quot.sound`.

Agree. The three relations and the exact divisibility conditions; the two homomorphisms that show them; the case `q = 1`, with `Ext^3(A, A) = A`; the
bimodule of item 3 as the inverse of `omega` on both sides; isomorphic exactly for `q^4 = 1`, and `omega = A` exactly for `q^2 = 1`.

Clause 1, first paragraph. The page now starts with any commutative ring `R` and says that `omega[3]` is a rigid dualizing complex for `A` by
`thm:rigid-dualizing-examples`. That theorem says so if and only if `A` has finite injective dimension as an `R`-module, which depends on `R` only, since `A` is
free. It fails for example for `R = k[x, y]/(x, y)^2`. With the field of the old wording the sentence was right. Please state the condition, for
example "exactly when `R` has finite injective dimension as an `R`-module, for example if `R` is a field or `R = Z`". The rest of the page needs no condition.

Clause 2, statements on the page that are not in the named theorem. (a) For all automorphisms `s`, `t`, the map `x @ y -> x s^-1(y)` is an isomorphism
`A_s @ A_t = A_{ts}`; the theorem has only `nu` and its inverse, and does not name the map. `canon_tensor` has all `s`, `t`, also without the map. (b) The
isomorphisms `A_s -> A_t` are the right multiplications by units `w` with `s^-1(z) w = w t^-1(z)`; `canon_iso_iff` has only when one exists. (c) `nu^2` is the
identity for `q^4 = 1`; it is the third item of `canon_iso_inverse_iff`. (d) For `q = 1` the three one-forms and their product are left invariant.
Please add these to `small_cases_every_item`.

Settled at dead94eb323c. Clause 1: the page states the condition of finite injective dimension, for its first sentence only. Clause 2:
`small_cases_every_item` has the map `x @ y -> x s^-1(y)` for all `s`, `t` and every algebra, the isomorphisms as right multiplications by units,
`nu^2 = id` exactly for `q^4 = 1`, and the left invariance of the three one-forms and of their product.
How it was checked: the theorem compiles here on Lean 4.24 in the version before the port (commit 887061bd1bf9) and uses only `propext`,
`Classical.choice`, `Quot.sound`. Its statement is the same at dead94eb323c; I compared the texts. I did not compile the Lean 4.35 version.
