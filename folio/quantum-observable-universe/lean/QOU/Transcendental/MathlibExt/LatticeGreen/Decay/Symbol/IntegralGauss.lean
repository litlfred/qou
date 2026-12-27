import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.SqLe

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `integral_gauss`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The Gaussian integral in `d` variables. -/
theorem integral_gauss {b : ℝ} (hb : 0 < b) :
    Integrable (fun θ : ι → ℝ => exp (-(b * sq θ))) ∧
      ∫ θ : ι → ℝ, exp (-(b * sq θ)) = √(π / b) ^ Fintype.card ι := by
  have e : (fun θ : ι → ℝ => exp (-(b * sq θ))) = fun θ => ∏ i, exp (-b * θ i ^ 2) := by
    funext θ; rw [← exp_sum, sq, Finset.mul_sum, ← Finset.sum_neg_distrib]; simp
  rw [e]
  refine ⟨Integrable.fintype_prod fun _ => integrable_exp_neg_mul_sq hb, ?_⟩
  rw [volume_pi, integral_fintype_prod_eq_pow (fun x : ℝ => exp (-b * x ^ 2)), integral_gaussian]

end LatticeWalk.Decay
