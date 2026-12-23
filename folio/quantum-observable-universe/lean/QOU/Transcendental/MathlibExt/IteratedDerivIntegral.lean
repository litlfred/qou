import QOU.Transcendental.MathlibExt.IteratedDerivIntegral.IteratedFDerivIntegralUnitInterval

/-!
# Higher derivatives of an integral that depends on a parameter

Let `f(x, t)` be smooth on an open set `W` that contains `U × [0, 1]`, where `U` is an open subset
of any real normed space, with values in any real normed space.  Then every iterated derivative of
`x ↦ ∫₀¹ f(x, t) dt` on `U` is the integral of the iterated derivative of `f` in `x`.  So a bound
for the iterated derivatives of the functions `f(·, t)` is a bound for that of the integral.

* `iteratedFDeriv_integral_unitInterval`: the formula.
* `norm_iteratedFDeriv_integral_le`: the bound.

Archimedean step: T3 `iteratedFDeriv_integral_unitInterval`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V]

/-- A bound for the iterated derivatives of the integrand is one for those of the integral. -/
theorem norm_iteratedFDeriv_integral_le {W : Set (E × ℝ)} (hW : IsOpen W) {U : Set E}
    (hU : IsOpen U) (hUW : ∀ x ∈ U, ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) {f : E × ℝ → V}
    (hf : ContDiffOn ℝ ∞ f W) (j : ℕ) {x : E} (hx : x ∈ U) {C : ℝ}
    (hC : ∀ t ∈ Icc (0 : ℝ) 1, ‖iteratedFDeriv ℝ j (fun y => f (y, t)) x‖ ≤ C) :
    ‖iteratedFDeriv ℝ j (fun y => ∫ t in (0 : ℝ)..1, f (y, t)) x‖ ≤ C := by
  rw [iteratedFDeriv_integral_unitInterval hW hU hUW hf j hx]
  refine (intervalIntegral.norm_integral_le_of_norm_le_const fun t ht => hC t
    (uIoc_subset_Icc_of_le zero_le_one ht)).trans_eq ?_
  simp

end MathlibExt
