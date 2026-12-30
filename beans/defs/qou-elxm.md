---
# qou-elxm
$schema: bean/1.0.0
title: "Reducible representations and fixed points"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-29T00:29:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue: https://github.com/litlfred/qou/issues/21461

Pages: reducible-reps.

## Done when
- [ ] Each page has one Lean theorem that states all of its claims.
- [ ] Second reading (signed 2026-12-29 at 5bc7a8895282); owner card (wording changes); merged.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at f2dac49ba7ae, `reducible-reps` against `reducible_every_item`. The theorem compiles here and uses only `propext`,
`Classical.choice`, `Quot.sound`.

A subgroup `H` of `GL(V)` is a fair way to state the `PSL(2)` claims: take for `H` the elements that lie over the image. A fixed line,
the triangular and the diagonal shape and the span do not change when an element is multiplied by a scalar, and commutators of lifts lie
over commutators. The one place where it does not carry over by itself is clause 1.

Agree: fixed point if and only if triangular; second fixed point if and only if diagonal; the two characters, and the unipotent,
commutative commutator subgroup; Burnside; the basis `F^c E^a K^n` for every unit `q`, so freeness over the ring of the parameter; the
exponent `q^{2n(a'-c')}`, since `K^n F^{c'} E^{a'} = q^{2n(a'-c')} F^{c'} E^{a'} K^n` and `E^a F^{c'}` is `F^{c'} E^a` up to lower degree;
the divided powers when all `[m]` are units, and their absence for `m >= l` when `[l] = 0`; `E, F -> 0`, `K^2 -> 1`; the full matrix
algebra on the plane. The last paragraph agrees with the hypotheses of `prop:skew-poisson-integration`.

Open:
1. Lean, item 4. The page names the maps `z -> tz` and `z -> tz + 1` in `PSL(2)`. The theorem gives only some pair `x, y` in `GL`, with
`x y != y x` there. Two elements of `GL` that do not commute can commute in `PSL`. State the maps (`e_0 -> t e_0`, `e_1 -> s e_0 + e_1`
with `s = 0` and `s = 1`), and that `x y` is not a scalar multiple of `y x`.
2. Page, graded algebra. The paragraph assumes that `q - q^{-1}` is invertible. Then `q^2 - 1` is a unit, so `q^2 = 1` holds only in the
zero ring, and "commutative exactly when `q^2 = 1`" is empty there. Say that `gr U_q` is not commutative over a nonzero ring. If the
equivalence stays, say that it is for the relation `E F - F E = c (K - K^{-1})` with any scalar `c`, as in Lean.
3. "Lusztig's form is a different algebra" is not in the theorem. Either drop it, or say and prove what it means: `E^l` is nonzero in
`U_q`, but in Lusztig's form it is `[l]! E^{(l)} = 0`, so the natural map is not injective.

Read again at b68361b3fc6b; the theorem compiles here on the standard axioms. Clause 1 is settled: item 4 names both maps and shows that
`x y` is not a scalar multiple of `y x`. Clause 2 is settled: the page says that `gr U_q` is not commutative, and gives the equivalence for
the relation with a general scalar `c`. Clause 3 is settled on the page, but one point is left in Lean:

Open: the last part of item 8, `[n]! x = e^n -> e^n = 0`, is for `x, e` in `B`, and `B` is a commutative ring in the theorem. Lusztig's
form is not commutative, so the case that the page names is not covered. State it for every ring `B'` with `[Ring B'] [Algebra R B']`; the
proof is the same.

Settled at 5bc7a8895282: the last part of item 8 is now for every ring `B'` that is an `R`-algebra, commutative or not. The theorem
compiles here on `propext`, `Classical.choice`, `Quot.sound`.
