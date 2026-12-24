# Mass-tower slot: divided powers throughout (2026-12-04)

Owner, 2026-12-04 18:03Z, verbatim: *"(if not using divided powers in slot - dispatch agent to fix up, should ne in appropriate strangulation mileston)"*.
Bean qou-sdp4 (parent qou-nt06, strangler milestone qou-nt00; also serves qou-dk7p).

## What was there

The slot `f(x) = h Σ_{m≥0} ln(1 + x p^{2m+1})`, `p = q⁻¹`, `h = q − q⁻¹`, was evaluated by
`tools/qou-substrate/python/qou_substrate/divided_power.py::slot_f_commring_mpf` in two pieces:

* `|x| < 1/q`: the series `Σ_n (−1)^{n−1} xⁿ/(n[n]_q)`;
* `|x| ≥ 1/q`: a switch to the slot product, `h Σ_m log1p(x p^{2m+1})`, one logarithm per slot.

Production calls `f(1)` and `f(1/R̂_k)` with `1/R̂_k` close to 1, so the scored row mostly took the second route,
which is not a divided-power evaluation.

## What it is now

`f(x) = h · ln E(x)`, with

    E(x) = Π_{m≥0} (1 + x p^{2m+1}) = Σ_{n≥0} xⁿ p^{n²} / (p²; p²)_n      (Euler)

The coefficients `e_n = p^{n²}/(p²;p²)_n` are the `q`-divided powers, built by the recurrence
`(1 − p^{2n}) e_n = p^{2n−1} e_{n−1}`. The series is entire in `x` for `0 < p < 1`, so one series serves every `x`,
and there is one logarithm, taken at the end as `log1p(E − 1)` so small `x` keeps full relative precision.
`E` vanishes only at `x = −q^{2m+1}`; the evaluator refuses `x ≤ −q`.

## Lean

`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/SlotDividedPower.lean`, over every
`[CommRing R] [Algebra ℚ R]` in `(R⟦p⟧)⟦X⟧`, no `Real.log`, no `tsum`:

| Theorem | Statement |
|---|---|
| `prod_one_sub_mul_coeff_formalExclusionPexp` | `(Π_{i=1}^n (1 − p^{2i})) · [Xⁿ]Ξ = p^{n²}` (only `[CommRing R]`) |
| `formalExclusionPexp_eq_mul_rescale` | `Ξ(X) = (1 + pX) Ξ(p²X)` |
| `formalSlotLogSum_eq_rescale_add` | `L(X) = L(p²X) + log(1 + pX)` |
| `formalSlotLogSum_logDeriv` | `X∂Ξ = Ξ · X∂L`: the slot logarithm `L` is `ln Ξ` |
| `formalSlotFSeries_logDeriv` | the `h`-scaled form, `C(1 − p²) X∂Ξ = Ξ · X∂(formalSlotFSeries)` |

Proof of the main theorem: `B := X∂Ξ − Ξ·X∂L` satisfies `B(X) = (1 + pX) B(p²X)` and `B(0) = 0`; since each
`1 − p^{2n}` is a unit in `R⟦p⟧` (`geomSkipSeries`), every coefficient of `B` vanishes.
Checked with the overlay (`scripts/lean-overlay-env.sh build`), sorry-free, axioms `propext`, `Classical.choice`,
`Quot.sound`. Real evaluation (convergence at real `0 < p < 1`, `E(x) > 0` for `x > −q`) is not formalised here and stays
behind the transcendental boundary.

## Before / after

| Check | Result |
|---|---|
| New vs old evaluator, 90 dps, x ∈ {1e−12, 0.001, 0.1, 0.5, 1/q, 0.99, 1, 2, 10, 1000} | max relative difference 3e−90 |
| New vs old, 201 points in (0, 1], 90 dps | max relative difference 3.2e−90; time 0.52 s → 0.059 s |
| Terms needed | at most 79 (x = 1000); 47 at x = 1 |
| `computations/mtower_colour_fidelity.py` (K = 20) | witness values identical digit for digit; only timestamps, commit and script hash change |

So the change moves no number. B for 2H/3H/3He/4He/12C (cells P and G) and the ratios are unchanged.

## Literature

Euler's identity `Π_{m≥0}(1 + z t^m) = Σ_n t^{n(n−1)/2} zⁿ/(t;t)_n` (here `t = p²`, `z = xp`): G. E. Andrews,
*The Theory of Partitions*, Cor. 2.2; Gasper–Rahman, *Basic Hypergeometric Series*, (1.3.16)/(II.2). The
log-derivative argument through the `q`-difference equation is the standard uniqueness argument for first-order
`q`-difference equations, used here coefficientwise.

## Tests

`tools/qou-substrate/tests/test_slot_divided_power.py`: slot vs the defining slot sum at 9 points on both sides of the
old crossover, Euler product check, zero of `E` rejected.
