import QOU.Transcendental.MassTheory.DilogLimitError.InfiniteProduct
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoReflectionPrime

/-!
# The `q → 1` limit of the quantum dilogarithm, with an explicit two-sided error

Bean `qou-524t`. `DilogarithmLimitTheorem.lean` proves the limit `(1 - q) log Φ_n(x; q) → Li₂(x)`
by an `ε`-`δ` argument with no rate. Here the error is explicit. With `0 ≤ x < 1`, `0 < q < 1` and
`ℓ = -log q`,

`0 ≤ ℓ log (1 / (x; q)_∞) - Li₂(x) - (ℓ / 2) log (1 / (1 - x)) ≤ (ℓ² / 12) x / (1 - x)`,

and the same holds for every partial product, with the values at `x qⁿ` subtracted.

The exchange of the limit with the sum over `m` is done term by term. The `m`-th coefficient of the
middle expression is `x^m / m²` times `(y / 2) coth (y / 2) - 1` with `y = m ℓ`, and
`0 ≤ s coth s - 1 ≤ s² / 3`. The steps:

* `mul_cosh_sub_sinh_le`, `trapezoid_exp_bounds`: the bound on `s coth s`;
* `liTwo_step_bounds`: one step `x qᵏ → x qᵏ⁺¹`, summed over `m`;
* `log_partialProduct_bounds`: the sum over `k < n`, which telescopes;
* `log_qPochhammer_infinite_bounds`: `n → ∞`;
* `log_qPochhammer_reflection_bounds` (this file): the product at `x` and `1 - x`, by Euler's
  reflection formula.

Archimedean step: T1 `log_qPochhammer_reflection_bounds`
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.QPochhammer

/-- **Euler's reflection at finite `q`.** Let `0 < x < 1`, `0 < q < 1`, `ℓ = -log q`. Then
    `ℓ log (1 / ((x; q)_∞ (1 - x; q)_∞))` exceeds
    `π² / 6 - log x log (1 - x) - (ℓ / 2) log (x (1 - x))` by at least `0` and at most
    `(ℓ² / 12) (x / (1 - x) + (1 - x) / x)`. -/
theorem log_qPochhammer_reflection_bounds {q x : ℝ} (hq0 : 0 < q) (hq1 : q < 1) (hx0 : 0 < x)
    (hx1 : x < 1) :
    0 ≤ Real.log q * (Real.log (∏' k : ℕ, (1 - x * q ^ k))
          + Real.log (∏' k : ℕ, (1 - (1 - x) * q ^ k)))
        - (Real.pi ^ 2 / 6 - Real.log x * Real.log (1 - x))
        - Real.log q / 2 * (Real.log x + Real.log (1 - x)) ∧
      Real.log q * (Real.log (∏' k : ℕ, (1 - x * q ^ k))
          + Real.log (∏' k : ℕ, (1 - (1 - x) * q ^ k)))
        - (Real.pi ^ 2 / 6 - Real.log x * Real.log (1 - x))
        - Real.log q / 2 * (Real.log x + Real.log (1 - x)) ≤
        Real.log q ^ 2 / 12 * (x / (1 - x) + (1 - x) / x) := by
  have h1 := log_qPochhammer_infinite_bounds hq0 hq1 hx0.le hx1
  have h2 := log_qPochhammer_infinite_bounds hq0 hq1 (sub_nonneg.2 hx1.le) (sub_lt_self 1 hx0)
  rw [sub_sub_cancel] at h2
  have hr := DilogReflection.LiTwo_reflection' x hx0 hx1
  constructor
  · linarith [h1.1, h2.1]
  · linarith [h1.2, h2.2]

end QOU.Archimedean
