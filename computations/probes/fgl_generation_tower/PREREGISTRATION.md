# Preregistration: generations through the tanh/arctan formal group laws, stage by stage

Owner, 2026-12-07 (thread "Force hypercharge and generation count from anomalies"), verbatim:
*"Three generations.... Can we see that in the q-brings/suq2 tranform through arctan/tanH? ...
Can we track all this, including formal group laws, duality, through the transition?"*,
*"Do it on the tower ... What does it show?"*, *"Can we do f^-1\circ f\otimes f or potentially
with 1\otimes\qinvolution to see what happens across arctan with formal group lawm"*.
Committed before `probe.py` exists. Exact arithmetic only (sympy over ℤ, ℚ); no measured value.

## Objects

* `f = artanh`: `F_h(x, y) = f⁻¹(f(x) + f(y)) = (x + y)/(1 + xy)` (hyperbolic law, coordinate
  `o = tanh λ`, `TanhChartGroupLaw.lean`).
* `f = arctan`: `F_c(x, y) = (x + y)/(1 − xy)` (circular law, the compact form `|q| = 1`).
* The q-involution (bar, `q ↦ q⁻¹`) acts on both coordinates by `x ↦ −x` (bar-odd, audit
  2026-12-06 §1). Twisted coproduct: `F^bar(x, y) = F(x, −y)`.
* Generation ladder: the lepton of generation `g` is `T(2, 2g)` (N5), rapidity `g·(2λ)`, so its
  coordinate is the `g`-fold iterate `[g]_F(x) = f⁻¹(g f(x))`.
* The tower: stage `N` = truncation of every power series mod `x^{N+1}` (order in the coordinate,
  i.e. in `q − 1` up to a unit); stage index runs `N = 1 … 12`. Per prime `p ≤ 13`, the reduction
  mod `p`.

## Predictions (fixed now)

| # | Statement | Prediction |
|---|---|---|
| Q1 | coefficients of `F_h`, `F_c`, `[g]_F` lie in ℤ at every stage | yes (both laws are over ℤ) |
| Q2 | `[p]_{F_h}(x) ≡ x^p (mod p, mod x^{N+1})` for odd `p`, every stage `N ≥ p` | yes |
| Q3 | `[p]_{F_c}(x) ≡ (−1)^{(p−1)/2} x^p (mod p)`: across arctan, Frobenius is composed with the q-involution exactly at `p ≡ 3 (mod 4)`; first such prime is `3` | yes |
| Q4 | `F(x, −y)` is the formal difference; `F(x, F^bar(y, y))`… the twisted law is not associative as a law (it is `x − y` read through `f`) | twisted map is not a formal group law (associativity fails at stage 3) |
| Q5 | stage at which `[g]_{F_c}` and `[g]_{F_h}` first differ | stage 3 for every `g ≥ 2` (they agree up to `x ↦ ix`) |
| Q6 | ladder filter "the symmetry group has an element of order `2g`" across the transition: Bring `S₅` → `{1, 2, 3}`; icosahedral rotations `A₅ ⊂ SO(3)` → `{1}`; binary icosahedral `2I ≅ SL(2, 5) ⊂ SU(2)` → `{1, 2, 3, 5}` | as stated; three is a property of `S₅` including its odd permutations, not of `SU(2)` |
| Q7 | at the root of unity `q = e^{iπ/5}` (icosahedral level), the number of distinct non-trivial `σ^{2g}` on the 2-strand block before repetition | `ord(q⁴) − 1 = 4` |

A miss on any of Q1–Q5, Q7 is reported as a Negative of the stated identity; Q6 is a finite count,
reported as found. Nothing here is a derivation of three; the probe reports what each stage shows.

## Addendum (02:04Z, before the probe runs): three-level filtrations that saturate

Owner, verbatim: *"Is there 3 level group.filtration of symmetry groups operating here that would
give the three levels/saturated"*. Added predictions:

| # | Filtration | Prediction |
|---|---|---|
| Q8 | Temperley–Lieb / Hecke tower at `q = e^{iπ/ℓ}`: the largest spin of the semisimple quotient of `TL_n` grows with `n` until `n = ℓ − 2`, then stops (principal graph `A_{ℓ−1}`, depth `ℓ − 2`). At the icosahedral level `ℓ = 5` (golden index `4cos²(π/5)`) it saturates at `n = 3` strands | yes |
| Q9 | Chief series lengths: `A₅`: 1; `S₅`: 2; `2I`: 2; the double cover `2·S₅` (Bring's `S₅` lifted to `Spin`): 3, i.e. `1 ◁ ℤ/2 ◁ 2I ◁ 2·S₅` | yes |
| Q10 | Whether the three levels of Q8 or Q9 each carry exactly one generation of the ladder (one new `g` per level) | no: the ladder filter of Q6 does not align one-to-one with either filtration |
| Q11 | Formal-group filtrations `F(p^k ℤ_p)` and the height stratification | do not saturate at a finite level (infinite / heights 1, 2, …) |
