import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.LogIntegral.IntegralLogCosF
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-!
# Riemann sums with a logarithmic singularity: `integral_stepF`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `integral_stepF`
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace MathlibExt.MurakamiYokota

/-- The step function whose integral is the Riemann sum without the term `p`. -/
noncomputable def stepF (b h : ℝ) (T : Finset ℕ) (x : ℝ) : ℝ :=
  ∑ j ∈ T, (Ioc (((j : ℝ) - 1) * h) (j * h)).indicator (fun _ => Real.log |cosF b (j * h)|) x

theorem integral_stepF (b : ℝ) {h : ℝ} (hh : 0 < h) (T : Finset ℕ) :
    ∫ x, stepF b h T x = h * ∑ j ∈ T, Real.log |cosF b (j * h)| := by
  unfold stepF
  rw [integral_finset_sum _ fun j _ => (integrable_indicator_iff measurableSet_Ioc).2
    (integrableOn_const (by simp)), Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [integral_indicator_const _ measurableSet_Ioc, Real.volume_real_Ioc_of_le (by nlinarith),
    smul_eq_mul]
  ring

end MathlibExt.MurakamiYokota
