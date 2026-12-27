import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.ExistsBound

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `tendsto_one_sub_cos`.
-/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

theorem tendsto_one_sub_cos (a : ℝ) :
    Tendsto (fun r : ℝ => r ^ 2 * (1 - cos (r⁻¹ * a))) atTop (𝓝 (a ^ 2 / 2)) := by
  have h : ∀ᶠ r : ℝ in atTop, |r ^ 2 * (1 - cos (r⁻¹ * a)) - a ^ 2 / 2| ≤
      a ^ 4 * (5 / 96) * (r⁻¹) ^ 2 := by
    filter_upwards [eventually_ge_atTop (max 1 |a|)] with r hr
    have h1 : 1 ≤ r := (le_max_left _ _).trans hr
    have h0 : 0 < r := by linarith
    have h2 : |r⁻¹ * a| ≤ 1 := by
      rw [abs_mul, abs_of_pos (inv_pos.2 h0), inv_mul_le_iff₀ h0, mul_one]
      exact (le_max_right _ _).trans hr
    have h3 := cos_bound h2
    have e : r ^ 2 * (1 - cos (r⁻¹ * a)) - a ^ 2 / 2 =
        -(r ^ 2 * (cos (r⁻¹ * a) - (1 - (r⁻¹ * a) ^ 2 / 2))) := by
      field_simp; ring
    rw [e, abs_neg, abs_mul, abs_of_pos (by positivity : 0 < r ^ 2)]
    refine (mul_le_mul_of_nonneg_left h3 (by positivity)).trans (le_of_eq ?_)
    rw [← abs_pow, abs_of_nonneg (by positivity)]
    field_simp
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) h ?_
  simpa using ((tendsto_inv_atTop_zero (𝕜 := ℝ)).pow 2).const_mul (a ^ 4 * (5 / 96))

end Walk

end LatticeWalk.Decay
