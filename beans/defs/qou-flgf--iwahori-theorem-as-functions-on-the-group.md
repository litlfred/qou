---
# qou-flgf
$schema: bean/1.0.0
title: "Iwahori's theorem as functions on GL(V): the translation that the page left out"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T12:05:00Z
updated_at: 2026-12-29T23:26:04Z
parent: qou-5vkl
targets:
    - 'prop:hecke-algebra-of-flags'
---

The scope note of `prop:hecke-algebra-of-flags` says "The translation into functions on GL(V) is not formalised." Prove it: double cosets of the stabiliser B of a flag are the relative positions, and the Hecke algebra is isomorphic to the functions invariant under B on both sides, with convolution, over every nonzero commutative ring.

## Done when

- Lean without `sorry`, the scope note replaced.
- An agent other than the author reads and signs here. (Signed 2026-12-27.)
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## Notes

- 2026-12-27: proved at `flgf-head` 9ec3556a74 (merged into `claude/project-thread-g0novz`), issue #20638. Second reading requested.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at 9ec3556a74: items 6 and 7, their proofs, the changed scope sentence and `FlagGroupFunctions.lean`, with the definitions it uses. Signed, no condition. The Lean files were read, not compiled again by the reader.

- Convolution: the term φ(h) ψ(h⁻¹g) does not change when h is replaced by hb with b in B, so the sum over the cosets hB is well defined. The coefficient of MN at (c, gc) is Σ_d M(c, d) N(d, gc), and moving d = s_d c back to c gives φ_M(s_d) φ_N(s_d⁻¹g). So products keep their order: the map is a homomorphism, not an anti-homomorphism.
- M(d, e) = φ(s_d⁻¹ s_e): s_{gd}⁻¹ g s_d and s_e⁻¹ g⁻¹ s_{ge} fix c, and their product with s_d⁻¹ s_e in the middle is s_{gd}⁻¹ s_{ge}. So M commutes with G, it gives φ back, and it is the only such operator.
- C_w: the coefficient of A_w at (c, d) is 1 exactly when d has position w to c, so the function of A_w at g is 1 exactly when gc has position w to c. Item 6 follows from item 4 as written.
- `iwahori_group_functions` states additivity, R-linearity, products, the unit, injectivity, the image and the value on T_w. The remaining claims of item 7 are in two other theorems: independence of the representatives is `conv_section`, and representatives exist by `exists_section`. The author note of the page names all of them.

Independent check by a program in whole-number arithmetic, for GL(2, F_2), GL(2, F_3) and GL(3, F_2), with a flag that is not the standard one: every double coset of B is one C_w, all permutations occur, and the convolution of the characteristic functions of C_w and C_{s_i}, in this order, follows the rule of item 1 for every w and i.

Advice, not a condition: one sentence could connect item 7 with the form in Iwahori's paper and most books, a sum over the whole group: when the order of B is invertible in R, (φ * ψ)(g) = |B|⁻¹ Σ_{h ∈ G} φ(h) ψ(h⁻¹g). The sum over cosets needs no division, so it works over every ring.

## 2026-12-29 status-lag close (qou-y48h)
Closed on verified merge of [PR #20692](https://github.com/litlfred/qou/pull/20692) (merge commit `034a1f54e19`, issue `#20638`, commits `4017d927d8e` and `cd21df0532f`). Verified live on `origin/main` @ `34ebbd0a6ca1`: `HeckeTemperleyLieb/FlagGroupFunctions.lean` (`iwahori_group_functions`) has 0 `sorry`, items 6 and 7 replace the scope note in `prop:hecke-algebra-of-flags` with agreement review recorded, and independent second-reader signoff was recorded on `2026-12-27`.
