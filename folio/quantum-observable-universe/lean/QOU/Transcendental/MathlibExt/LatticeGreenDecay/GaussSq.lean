import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `gauss_sq`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 gauss_sq
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem gauss_sq {a : ℝ} (ha : 0 < a) :
    Integrable (fun k : ι → ℝ => exp (-(a * sq k))) ∧
      ∫ k : ι → ℝ, exp (-(a * sq k)) = (π / a) ^ (Fintype.card ι / 2 : ℝ) := by
  have e : (fun k : ι → ℝ => exp (-(a * sq k))) = fun k => ∏ i, exp (-a * k i ^ 2) := by
    funext k
    rw [← exp_sum, sq, Finset.mul_sum, ← Finset.sum_neg_distrib]
    exact congrArg _ (Finset.sum_congr rfl fun i _ => by ring)
  rw [e]
  constructor
  · exact Integrable.fintype_prod (f := fun _ x => exp (-a * x ^ 2)) fun _ =>
      integrable_exp_neg_mul_sq ha
  · rw [integral_fintype_prod_volume_eq_pow (fun x : ℝ => exp (-a * x ^ 2)), integral_gaussian,
      sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul (by positivity)]
    congr 1; ring

end LatticeGreenDecay
