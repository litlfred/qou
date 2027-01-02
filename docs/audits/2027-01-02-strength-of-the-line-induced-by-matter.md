# Can matter give the line its strength?

2027-01-02. Work item qou-vwl3. Research note: no page, number or definition changes. Follows the note on two charged bodies (#22857), where the strength of the line is free. By the owner's card of 2027-01-02 it stays open until a rule is found. A later decision of the owner on the same day, as relayed, answers this by an axiom: *"change SM axioms so V and W bound to L. where does that get us?"* (draft #22870). This note is about what can be had without that axiom.

Asked by the swarm manager: does the matter that crosses the line give it a quadratic form without a choice, and is "the line's own strength is the strength its loops induce" a well-posed condition?

## The rules, committed before anything is proved

General model: letters `i` (all letters of all strands), each with a whole line charge `c_i`. The matter is every set of letters, the exterior object. The line `L` meets itself by `u`, so a closed strand of charge `Q` around `a` lines gives `u^(2aQ)`.

- **Rule F (loops).** `F(a)` is the sum of `u^(2aQ)` over the matter, weighted by a trace. The *induced form* is the second order of `F(a)/F(0)` in `a`.
- **Rule S (self-consistent).** The line's own meeting `u^(a²)` is what its loops induce. Two versions: exactly for all `a`, or to second order.
- **Rule R (ratio).** All strengths, of the line and of each strand, are induced by the same loops with one common constant.

- **Rule D (duality), added before its proof.** From the owner, 2027-01-02, as relayed: *"strength of the line L.....   by duality needs to match matter"*. The manager's reading: a strand made of a letter of `V` and a letter of `W` is exterior when both crossings act together, `σ ⊗ σ = −1`. The line must cancel what is left of the full turn of two such strands in that state. To be settled: which strand the book means, and whether the exterior object of `V + W` in axiom S1 forces a value.

**Tests, fixed now.**
1. The first order of `F` must vanish, or the vacuum would be charged.
2. "Without a choice" means: nothing in the rule can be changed freely and change the result. The trace, the number of loops and their sign are checked one by one.
3. A rule must give a strength for every model, not only for the degrees 2 and 3.
4. If a result needs a statement that the axioms do not give, it is a premise and is called one.
5. Nothing is compared with a measured number.

## Answer in short

`κ` is the strength of the line: two hypercharges cross by `q^(κ Y Y')`. Degrees `d` of `V` and `e` of `W`. In the Standard Model `d = 2`, `e = 3`.

1. **Duality with the connecting pair gives exactly the one-scale value.** The pair is a letter of `V` with a dual letter of `W`. It is exterior with nothing left over exactly for `κ = de/(d + e)`, here 6/5. That is the value with `sin²θ_W = 3/8` on [the page](../../folio/meqou-annexes/appendix-standard-model/weak-mixing-angle-what-is-missing.md).
2. **But this is not a theorem of the axioms.** The pair has a charge that no matter of one generation has. The exterior object of axiom S1 exists for every strength. So rule D for this pair is a premise. For positive `q` it is the same premise as "like and unlike strands have one scale", for all `d`, `e`.
3. **Duality with the matter itself cannot hold for all of it.** For real `q` different matter strands ask for different strengths.
4. **Loops give the same ratio, if one counts plainly.** All strands and the line induced with one common constant give `κ = de/(d + e)` for every model. The plain count and the common constant are premises. The category's own trace gives another ratio.
5. **"The line's strength is what its loops induce" is not a rule for the strength.** Exactly it has no solution for `u > 1` and weights `≥ 0`. Roots of unity are not treated. To second order it has one, but that depends on the number of loops, the sign and the trace.

So no rule without a choice was found. Two premises meet in one value: one scale for all strands, which is the same as the connecting pair, and the plain count.

## 1. Rule D: duality with matter

Write all scales as powers of `q`, with trivial determinants: `V` crosses itself with the scale `q^(−1/d)`, `W` with `q^(−1/e)`, and the line with `q^t`. The charges are `e` on `V` and `−d` on `W`. For `d = 2`, `e = 3` one line has hypercharge 1/6, and `κ = 36t`. In general the letters have `Y = 1/d` and `−1/e`, and `κ = (de)² t`.

**What is left over.** For two strands each made of a letter of `V` and a letter of `W`, the states with `σ ⊗ σ = −1` are symmetric in one letter and antisymmetric in the other. Both kinds have the same crossing, `−q^(−1/d − 1/e)` times the line. I checked the manager's computation: it is right, also for a dual letter.

| Exterior state asked of | Condition | Standard Model |
|---|---|---|
| the connecting pair, `V` with dual `W` | `t = 1/(de(d + e))`, `κ = de/(d + e)` | `κ = 6/5` |
| the pair `V W`, in the Standard Model the quark doublet | `κ = de(d + e)/(d − e)²`, none if `d = e` | 30 |
| a letter of `V` | `κ = d(d + 1)` | 6 |
| a letter of `W` | `κ = e(e + 1)` | 12 |

| Statement | Lean |
|---|---|
| The connecting pair gives `de(d + e)t = 1` | `connecting_iff` |
| For `d ≠ e`, so does one scale for the self-crossings of `V` and `W` | `one_scale_iff` |
| For all `d`, `e`: the connecting pair is exterior with nothing left over exactly if like and unlike strands have one scale | `connecting_iff_all_scales` |
| Letters of `V` and letters of `W` together ask for `d = e`, and then the pair `V W` fails for every `t` | `no_line_for_all` |
| For coprime degrees, the charge `±(d + e)` of the connecting pair is no charge of `Λ^i W ⊗ Λ^j V` | `connecting_not_matter` |
| If the crossing of `V + W` only swaps unlike letters, it has two factors `a`, `b` only if `a + b = 0` in the algebra | `no_trading` |

**Why the two are one condition.** Let `s_V = −1/d + e²t` and `s_W = −1/e + d²t` be the scales of the charged strands, and `m = −det` half the exponent of their full turn. Then `s_V + s_W − 2m = −1/d − 1/e + (d + e)²t`. The right side is what is left over for the connecting pair. This gives the owner's word "duality" a precise meaning.

**Which strand does the book mean?** [Quantum skew Howe duality](../../folio/meqou-foundations/braids-and-knots/quantum-skew-howe-duality.md) takes any two modules of the Hecke algebra. It names no strands and does not say that one is dual. In axiom S1 the exterior square of `W_x + V_y` contains the pair `W_x V_y`, both as they stand. The connecting pair is not in the generation.

**Is one scale a theorem of the exterior object of `V + W`? No, refuted.**
- The book's [exterior states of a sum](../../folio/meqou-foundations/dynamics-of-the-vacuum/exterior-states-of-a-sum.md) allow two scalars, one for each strand. Unlike letters are carried past each other in one fixed direction. These states are `Λ^i X ⊗ Λ^j Y` for any scalars (`sum_splits` in `ExteriorStatesOfASum.lean`). So the strength of the line is free there.
- [Matter without roots](../../folio/meqou-standard-model/sm-pieces/matter-without-roots.md) already says that one scale is not a consequence of the axioms.
- Asking the rule in both directions is a stronger condition. Then the full turn of `V_y` and `W_x` must be 1. For real `q` this makes the line transparent, `κ = 0`.
- Asking that the crossing of the sum has two factors, as on one strand, is impossible at `q² ≠ 1` unless the crossing trades letters. Here `no_trading` gives `a + b = 0`, and the like pairs have the factors `s q` and `−s q⁻¹`, so `q² = 1`. This last step is by hand, and it needs that the ring acts faithfully. A category in which `V` and `W` are two different strands has no such trading.

So the connecting pair is the right strand if one wants one exterior strand of five letters. That is the further datum the page names, in another form.

## 2. Rule F: loops of matter around the line

| Statement | Lean |
|---|---|
| For all matter, the loops do not tell the line from its antiline, if charges and weights balance. So there is no first order | `loops_symmetric` |
| One generation alone, in the quantum trace, has a first order proportional to `([2] − 2)([3] − 3)` | `one_generation_first_order` |
| Over all matter the squares of the charge add up to `2^(n−2) Σ c_i²`, `n` letters, if `Σ c_i = 0` | `squares_over_matter` |

- **Test 1.** It is met by the whole exterior object in the plain count. With the quantum trace it is met for the charge of the line, and fails for the weak charge `T`. It is not met by one generation with the quantum trace for `q ≠ 1`. There one needs the antimatter too.
- **Rule R, plain count.** Strengths are one over the sums of squares (`induced_ratio`). One root direction of `V` has the sum 1/2 over its letters, and hypercharge has `1/d + 1/e`. So `κ = 1/(1/d + 1/e) = de/(d + e)`: for every model the one-scale value. This is the known trace of the charges over one generation, which the page cites.
- **Rule R, quantum trace.** The ratio is another one. At `q = 3/2` the second orders of rule F are `29677/152100` for `Y` and `13/100` for `T`, a ratio of about 1.50 instead of 5/3. (`T` has the mean `1/10` there. With its spread `3/25` instead, the ratio is about 1.63.) So the trace is a choice.
- **Three strands on one line** cannot all have one scale (`no_one_scale_three`). The ratio rule still gives numbers there. So the two premises agree for two strands and part for three.

## 3. Rule S: the line's strength is what its loops induce

| Statement | Lean |
|---|---|
| For `u > 1`, finitely many loops with weights `≥ 0` never equal `u^(a²)` for all `a` | `no_exact_strength`, `loops_not_exact` |
| To second order the condition is `t = N t²`, so `t = 0` or `N t = 1` | `second_order_condition` |

In this section `t = log u`. This is not the `t` of section 1, which is an exponent of `q`. With `F(a)/F(0) = 1 + 2a²t²⟨Q²⟩ + …` and the line's own `1 + a²t + …`, `N = 2⟨Q²⟩`. With the plain count `⟨Q²⟩ = Σc²/4`, so `t = 2/(de(d + e))` for whole charges `e`, `−d`. A solution exists for every model. It fails test 2:

- **Number of loops.** `k` loops divide `t` by `k`. Nothing in the rule gives `k`.
- **Sign.** With a minus sign for each odd loop, `F(0) = 0` in the plain count, so nothing can be divided by it.
- **Trace.** The quantum trace changes `⟨Q²⟩`.
- **It ignores `q`.** The plain count fixes `u` as a number, not as a power of `q`. Then `κ` depends on `q`.

So rule S is well-posed only to second order and is a new premise, with three choices inside.

## Against the tests

| | Test 1 | Test 2, no choice | Test 3, every model |
|---|---|---|---|
| D, connecting pair | – | fails: which strand | yes |
| D, all matter | – | no choice | fails |
| R, plain count | met | fails: trace, common constant | yes |
| S | met | fails: loops, sign, trace | only to second order |

## Literature

Searched on the web; summaries only, no paper opened. Strengths that come only from loops of matter are the "compositeness condition" for induced gauge fields: the field has no term of its own (["Compositeness Condition"](https://arxiv.org/abs/hep-ph/9706442), ["A Scale Invariance due to Compositeness Condition in the Induced Gauge Theory"](https://arxiv.org/abs/hep-th/0312151)). By the summaries, there too the answer depends on the number of kinds of matter and on a cut-off. This agrees with section 3. In the corpus: [the response of charged strands](2026-12-29-charged-strand-response.md) computes another thing, a vacuum response with a named choice.

## What is open

- A reason for one of the two premises. The nearest to the owner's sentence is the connecting pair: the strand that turns a letter of `V` into a letter of `W` is exterior with nothing left over. The owner's later decision takes this condition as an axiom instead.
- For the induced strength: a rule for the number of loops and for the trace.

## Checks

- Lean: [`InducedLineStrength.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/InducedLineStrength.lean), no `sorry`, standard axioms.
- By script, exact: the sums of squares for `(d, e) = (2,3), (2,5), (3,4), (3,5), (1,2)`, where one generation has half of the whole; the second orders and the spreads at `q = 3/2`.
- By hand: the crossing of the pair, `κ` in the table, the expansion of `F`.
- No comparison with a measured number.
