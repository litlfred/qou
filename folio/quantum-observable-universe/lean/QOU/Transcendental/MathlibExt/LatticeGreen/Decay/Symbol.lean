import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.HeatZeroLeOne

/-!
# The symbol of a symmetric walk on `ℤ^d`

The symbol `ψ` vanishes on the zone only at the origin and is at least a multiple of `|θ|²`
(`symb_lower`). Hence the heat kernel at the origin is at most `C t^(-d/2)` (`heat_zero_le`).
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- **The heat kernel at the origin decays like `t^(-d/2)`.** -/
theorem heat_zero_le [DecidableEq ι] :
    ∃ C > 0, ∀ t > 0, W.heat t 0 ≤ C * √(t⁻¹) ^ Fintype.card ι := by
  obtain ⟨c, hc, h⟩ := W.symb_lower
  refine ⟨((2 * π) ^ Fintype.card ι)⁻¹ * √(π / c) ^ Fintype.card ι, by positivity,
    fun t ht => ?_⟩
  obtain ⟨hi, hv⟩ := integral_gauss (ι := ι) (mul_pos ht hc)
  rw [heat, mul_assoc, ← mul_pow, ← sqrt_mul (by positivity),
    show π / c * t⁻¹ = π / (t * c) by field_simp, ← hv]
  refine mul_le_mul_of_nonneg_left ?_ (by positivity)
  refine (setIntegral_mono_on ((Continuous.continuousOn (by fun_prop)).integrableOn_compact
      isCompact_zone) hi.integrableOn measurableSet_zone fun θ hθ => ?_).trans
      (setIntegral_le_integral hi (ae_of_all _ fun _ => (exp_pos _).le))
  simp only [dot, Pi.zero_apply, Int.cast_zero, zero_mul, Finset.sum_const_zero, cos_zero, mul_one]
  rw [exp_le_exp, mul_assoc]
  exact neg_le_neg (mul_le_mul_of_nonneg_left (h θ hθ) ht.le)

end Walk

end LatticeWalk.Decay
