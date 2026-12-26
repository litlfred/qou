/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.OrderZero

/-!
# The convergence of the `q`-exponential in every regime of `q`

`[n]_q = 1 + q + ⋯ + q^{n-1}`, `[n]_q! = [1]_q ⋯ [n]_q`, and `exp_q(x) = ∑ xⁿ / [n]_q!`.

* `radius_of_one_lt` : if `1 < ‖q‖`, the series is entire; `radius_of_lt_one` : if `‖q‖ < 1`, the
  radius is `‖1 - q‖⁻¹`. Both hold over every nontrivially normed field.
* `radius_of_norm_eq_one` : for `‖q‖ = 1`, `q` not a root of unity, the radius of `exp_q` is
  `liminf ‖1 - qⁿ‖^{1/n} / ‖1 - q‖`.
* `radius_of_diophantine`, `dense_radius_eq_zero` : the value is `‖1 - q‖⁻¹` for a Diophantine
  angle, and `0` for a dense set of irrational angles.
* `factorial_asymptotic` : for `‖q‖ < 1`, `[n]_q! (1 - q)ⁿ = (q; q)_∞ + O(qⁿ)` and `(q; q)_∞ ≠ 0`.
* `factorial_inversion`, `tendsto_factorial_div` : `[n]_q! = q^{n(n-1)/2} [n]_{1/q}!`, and the quotient
  `[n]_q! / q^{n(n-1)/2}` tends to `1` as `q → ∞`.
* `order_zero` : for `1 < ‖q‖`, `∑ ‖xⁿ / [n]_q!‖ ≤ C exp (‖x‖^ε)` for every `ε > 0`.

On the unit circle let `C = ∑ xⁿ / ((1 - q) ⋯ (1 - qⁿ))`. The equation `(1 - x) C(x) = C(q x)` gives
`x C' / C = ∑ xⁿ / (1 - qⁿ)`, and `1 / C` has coefficients of the same absolute values as those of `C`.
So `C` and `∑ xⁿ / (1 - qⁿ)` have the same radius (`radius_cSer`).
-/
