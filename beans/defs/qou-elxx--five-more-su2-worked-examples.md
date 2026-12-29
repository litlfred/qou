# qou-elxx
$schema: bean/1.0.0
title: "Five more SU(2) worked examples"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T02:25:00Z
updated_at: 2026-12-29T02:25:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21472

Pages: tannaka-dual-su2, categorical-connection-su2, direct-limit-algebra-su2, vacuum-state-su2, brane-boundary-su2.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (read 2026-12-29 at 49b50aa7b258, two clauses open); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 49b50aa7b258: the five examples against `tannaka_dual_every_item`, `connection_every_item`, `direct_limit_algebra_every_item`,
`vacuum_state_every_item` and `boundary_every_item`. All compile here and use only `propext`, `Classical.choice`, `Quot.sound`.

Agree. `ex:brane-boundary-su2`, `ex:vacuum-state-su2` and `ex:categorical-connection-su2`: every claim is in the named theorem. Both corrections are right:
the automorphisms of the fibre functor are `SL_2(C)` and only the unitary ones are `SU(2)`; the monodromy is trivial because `g^-1` is a parallel
frame on the whole group. For `ex:tannaka-dual-su2` all claims over the complex numbers are in the theorem.

Clause 1, last sentence of `ex:tannaka-dual-su2`. "The first step holds for the representations of any group on free modules over any commutative ring,
when their matrix coefficients are polynomials in those of one representation" is false. Counterexample: `R = 𝐑[e]/(e^2)`, `G = Z`, `V = R` with
`n -> 1 + n e`. The representations on free modules of finite rank with coefficients in the algebra of `V` are `n -> 1 + n e B` with `B` a real matrix,
and the equivariant maps are the `f_0 + e f_1` with `f_0 B = B' f_0`. Let `h : 𝐑 -> 𝐑` be additive with `h(1) = 0` and `h(sqrt 2) = 1`, and let `H_B` act on
the generalised eigenspace of `B` for `z` as `h(Re z)`. Then `1 + e H_B` is natural, monoidal, and the identity on `V`. On `W = R` with
`n -> 1 + sqrt(2) n e`, which is `(1 - sqrt 2) + sqrt 2 (1 + n e)`, it is `1 + e`. The theorem `family_ext` is right, because it assumes that the class
contains the modules `E^n` of the polynomials of degree at most `n` in the coefficients, and their tensor products; here `E = R + 𝐑 e n` is not free. Please
state this hypothesis on the page, and put the general statement into the theorem that the page names.

Clause 2, `ex:direct-limit-algebra-su2`. The page speaks of the operators that commute with left translations by `SU(2)`, in `D(SU(2))^{SU(2)}` and in "does not
commute with left translations". The theorem uses `LeftInvariant`, `Delta P = (id x P) Delta`, and has only the direction from it to the translations. So
it does not say that the operators invariant under the group are in `U(su(2))`, nor that multiplication by a non-constant function fails to
commute with a translation. Please add the converse: over the complex numbers, an operator that commutes with the left translations by all elements of
`SU(2)` is left invariant. It follows because a polynomial function on `SL_2` that vanishes on `SU(2)` is zero, applied to the first factor. The
argument works over `R` for every set of points of `SL_2(R)` that separates the elements of `O(R)`, since `O(R)` is free over `R`.
