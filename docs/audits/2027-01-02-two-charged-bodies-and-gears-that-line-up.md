# Two charged bodies, and gears that line up

2027-01-02. Work item qou-vwl3. Research note: no page, number or definition changes.

Owner, 2027-01-02, as relayed by the swarm manager: *"use hugygen q-sprail for two charge lines.... the gears of each particples need to line up"*.

## The rules, committed before anything is proved

General model: finitely many strands `X_i` of degree `d_i`, each charged by a line `L` with a whole number `c_i`. `u` is the crossing of `L` with itself, so `L^m` goes around `L^n` by `u^(2mn)`.

- **Rule M (meeting).** Two confined bodies `A`, `B` meet by their full turn. On a joint label it is a number. The *charge part* of it is the part of its exponent along the electric charge `Q`, in the form that gives the exponents. The *strength* `c` is the number with `charge part = q^(2 c Q_A Q_B)`.
- **Rule T (tick).** One tick turns gear `i` by one tooth, `1/d_i` of a turn, and the line by what makes up for it.
- **Rule J (lined up).** An object that does one tick when it is carried around is *aligned* if it meets every strand trivially and has trivial twist.
- **Rule W (wavelets).** A wavelet of a gear after `n` ticks is its phase to the `n`, times a radius factor to the `n`. Two wavelets multiply. Ticks are added up. The radius factor must come from the book.

**Tests, fixed now.**
1. The charge part must depend on `Q_A Q_B` only.
2. `c` counts as derived only if it follows from the rules with no value chosen. If rule J fixes the line only up to a period, the representative is a choice.
3. A strand count `n` counts as entering only if it is the value of a process between the bodies, read from outside.
4. Nothing is compared with a measured number in this note.

## Answer in short

1. **The charges enter as a product.** The charge part of the full turn of two bodies is `q^(2c Q_A Q_B)`. For small `h = q − q⁻¹` the first order is `c Q_A Q_B h`. Opposite charges give the inverse.
2. **The strength `c` is not fixed by the rules.** It is `2κ/(2 + κ)`, where `κ` is the strength of the line: two hypercharges `Y`, `Y'` cross by `q^(κ Y Y')`. The book leaves `κ` free. For `κ > 0` it can be any number between 0 and 2. Under the one-scale premise `κ = 6/5` and `c = 3/4`, so the turn is `q^(3/2 · Q_A Q_B)`.
3. **The gears line up for every state,** and without the line they stand as before after the least common multiple of the degrees, 6 in the Standard Model.
4. **Lining up fixes the line only up to a period, and only where the phases are roots of unity.** For real `q > 1` and a positive line crossing `u ≠ 1` there is no aligned object except the empty one, so rule J says nothing there. Picking a representative is a choice.
5. **`[n][n+1]` does occur between two bodies, but `n` is not a count of strands inside.** It is the weak label of a body that is not a weak singlet. This is another process than the meeting of two charges, so the book's formula for α is not the strength `c`.
6. **The Huygens sum gives one more geometric sum,** `1/(1 − ρ^N)` with `N` the least common multiple. The book does not fix the radius factor `ρ` for a tick.

## 1. Two charged bodies

`A` and `B` are confined, neutral in colour, taken after the vacuum has chosen the direction in `V`. On a joint label `C` the full turn is `θ_C/(θ_A θ_B)`, with `θ` the twist.

**The two parts.** With `q` the scale of `V`, the exponent of one crossing on states of weak weights `T`, `T'` and hypercharges `Y`, `Y'` has the diagonal part

    2 T T' + κ Y Y'        and        Q = T + Y.

| Statement | Lean |
|---|---|
| With strengths `k₁`, `k₂`: `(k₁+k₂)(k₁TT' + k₂YY') = k₁k₂ QQ' + (k₁T − k₂Y)(k₁T' − k₂Y')` | `strength_adds` |
| So `1/c = 1/k₁ + 1/k₂`, here `1/c = 1/2 + 1/κ` | the same, by hand |

- The second product is the meeting of a second, neutral charge `2T − κY`. In physics it belongs to the Z. The rule for `1/c` has the shape of the usual `1/e² = 1/g² + 1/g'²`.
- In terms of the line: `u = q^λ` and hypercharge `1/6` for one line give `κ = 36λ`. One scale for all letters is `λ = 1/30`, so `κ = 6/5`, `c = 3/4`. This agrees with `1/(Q,Q)`, `(Q,Q) = 4/3`, of [the gears note](2027-01-02-gears-the-line-and-the-charge-part-of-a-turn.md).
- **The weak angle.** In the usual notation `sin²θ_W = c/2 = κ/(2 + κ)`, so a free `κ` is a free angle. In the notation of [what is missing for the weak mixing angle](../../folio/meqou-annexes/appendix-standard-model/weak-mixing-angle-what-is-missing.md) it is `κ = 2r`, and `r/(1 + r)` is the same formula. The one-scale premise is that page's *one channel* premise: one scale for all pairs among the five strands. It gives `r = 3/5` and 3/8 there and here. The page reaches the same value from two more premises, a trace action and areas. None is derived.
- General model: each part of `Q` in a strand or a line adds the inverse of its strength to `1/c`.

**Assumptions.**
1. At long distance only the part of the turn that belongs to the charge symmetry is left. The neutral part and the parts that exchange the members of a pair are dropped. The book does not derive this.
2. `V` and the line have one strength each, the same for all bodies.
3. The diagonal part of the crossing is the form on weights above. This is the standard form of the crossing; it is used by hand.
4. Only for `c = 3/4`: the one-scale premise. The degrees 2 and 3 enter `c` there. So 3/4 is the page's 3/8 in another form, not a new result.

**Against the tests.** Test 1 is met. Test 2 fails: `c` depends on `κ`, which is free. So `c` is a candidate for the strength only together with a rule for `κ`.

## 2. The gears

| Statement | Lean |
|---|---|
| One tick of all gears, with the line turned back, is trivial on every state | `tick_trivial` |
| Without the line, all gears stand as before exactly after multiples of the least common multiple of the degrees | `tick_order` |

The line can be turned back if the degrees have no common factor in pairs and each charge is suited to its degree (by hand, Chinese remainder theorem). Each tick is then the identity on all states. So **lining up by itself puts no condition on the strength**: it is about the charges. A condition arises only if the tick is made by carrying an object around, which is rule J.

**Rule J at roots of unity.** There each gear has an object `J_i` that turns its strand by one tooth. Take all `J_i` with `n` copies of the line. Trivial meeting and trivial twist are equations for `u`.

- If there is a solution, the others differ from it by the roots of unity of order dividing `n · gcd(2, n)` (`aligned_period`, for two charges without common factor).
- For `n = 5` this is 5 solutions. Written as `u = e^(2πi ℓ/60)` the period of `ℓ` is 12. That is the book's `ℓ ≡ 1 mod 12` ([sign blindness](../../folio/meqou-geometry-and-mass/brings-surface/pointed-witt-glue-sign-blindness.md)), found again.
- The representatives are not alike. What is left after lining up is the form `2ℓk²/5`. For `ℓ = 1` and `49` it is the one of a single strand of degree 5 at level one, which is the one-scale reading. For `ℓ = 13` and `37` it is another (by hand).
- The fifth solution is `ℓ = 25`. There `2ℓk²/5 = 10k²` is a whole number, so what is left over does not see itself at all. Here `u` has order 12. Rule J does not exclude this case.
- The choice of `n` is an input as well.

**Rule J for real `q > 1` and positive `u ≠ 1`.** That `u` is positive is an assumption, `u = q^λ` with `λ` real. If `u` were a root of unity while `q` is real, a bundle of lines could do a tick by itself. At `u = 1` the lines meet nothing. The strands then have no objects `J_i`: the objects that can be undone are the lines only (by hand, for a generic `q`). With `u > 1`, `n` lines go around a charged strand by 1 only if `n = 0` (`no_aligned_real`; for `0 < u < 1` take the inverse). If the determinant strands are trivial, they turn nothing and give no condition. So among positive `u` the strength is **not fixed at all** by rule J.

*What could take its place for real `q`:* "all letters of all gears cross with one scale". This fixes `u` exactly. It is the one-scale premise, and it is a reading of "the gears need to line up", not a consequence of it.

## 3. Can a strand count enter?

- **In the meeting of two charges: no** count of strands inside a body, apart from its charge. The full turn has powers of `q` as values. A whole number `[n]` comes in only when a strand is closed.
- **With a closed strand: yes.** Carry a closed strand `V`, without line charge, around a body of weak spin `n` and compare with the free loop. The reading is

      q^(2n+1) + q^(−2n−1) − [2] = h² [n][n+1]        (loop_reads_casimir)

  The book knows this number as the value of its `q`-Casimir ([uniqueness](../../folio/meqou-foundations/quantum-observable-universes/q-casimir-unique.md)). New here is only that it is read from outside.
- **What `n` is:** the label of the body, half the number of `V` strands in its symmetric part. The inside of the body drops out of it, as in [#22845](https://github.com/litlfred/qou/pull/22845). `n = 9` would be a body of weak spin 9. A weak singlet has `n = 0` and the reading is 0. An electrically neutral body can have another `n`. A charged strand has a further factor from the line, and a closed strand of another kind gives other numbers.
- It is no product of two charges, has the factor `h²`, and has no extra factor `q`. So test 3 is met by this process and not by the meeting of two charges. **The book's `q[9][10]` and the strength `c` are two different things.**

## 4. Huygens: adding up the ticks

Let `ρ` be the radius factor of the product of the two wavelets for one tick.

| What is added up | Result | Lean |
|---|---|---|
| a gear summed over its `d` teeth, after `n` ticks | `d` if `d` divides `n`, otherwise 0: the other ticks cancel | `teeth_sum` |
| so without the line only the ticks `0, N, 2N, …` are left | `(1 − ρ^(KN))/(1 − ρ^N)` for the first `KN` ticks | `common_ticks` |
| with the line turned back, every tick is in phase | nothing cancels; `(1 − ρ^K)/(1 − ρ)` for `K` ticks | `tick_trivial`, by hand |

- **The selection of common ticks and the lined-up line are two alternatives.** If the line makes up for the gears, there is nothing left to cancel.
- **The radius factor.** The book's spiral has a forced pitch, `cot ω = √(q + 1 + q⁻¹)`, so its radius changes by `e^(−2π cot ω)` in a full turn ([audit of the facet spiral](2026-12-04-facet-q-spiral-brocard-and-flip-window.md)). This spiral belongs to one triangular face. Two things are missing for charge lines: a rule that it applies to them, and which angle the radius follows, that of each gear or the net one. These give different `ρ`. I have not chosen.
- **What remains in every case** is a function of `ρ^N`. If `ρ` were `q^(−2)`, it would be `q^N/(h[N])`, with the single integer `[6]` in the Standard Model. That is an example, not a result.

The book's own Huygens statement (stationary phase, [item 2](../../folio/meqou-geometry-and-mass/q-geometry/huygens-q-geodesic-caustic-and-belt-folding.md)) says that a path counts where the phase does not change to first order. Ticks are whole steps, so the sum over teeth takes its place here. That is my reading.

**The owner's answer**, card of 2027-01-02, on what "the gears need to line up" means at real `q`: *"Only the ticks line up (Recommended)"*, with the text *"As proved today for every model. The strength of the line stays open until a rule is found. Nothing is added to the book."* So `κ` stays open. The one-scale premise is only named here, not adopted.

## What is open

- A rule that fixes the line strength `κ` for real `q`, or the same: the [weak mixing angle](../../folio/meqou-annexes/appendix-standard-model/weak-mixing-angle-what-is-missing.md).
- Why the neutral and the exchanging weak parts are absent at long distance.
- The step from the strength `c` to a coupling.

## Checks

- Lean: [`GearsThatLineUp.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/GearsThatLineUp.lean), no `sorry`, standard axioms.
- By script, exact: `c = 3/4` from `κ = 6/5`; `n = ±5` for `ℓ = 1, 13, 37, 49`; the closed strand for `n` up to 11 at `q = 3/2`.
- No value of a coupling is computed or compared.
- Literature: none was opened for this note. The twist formula, the form of the crossing on weights, and the objects `J_i` ("simple currents") are textbook knowledge and marked by hand.
