import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.AbsRescLe

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `integrable_quad`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

theorem integrable_quad [DecidableEq ι] (W : Walk ℝ ι) {s : ℝ} (hs : 0 < s) :
    Integrable fun u => exp (-(s / 2 * W.quad u)) := by
  obtain ⟨c, hc, h⟩ := W.quad_lower
  have hD : (0 : ℝ) < Fintype.card ι + 1 := by positivity
  refine (integral_gauss (ι := ι) (b := s / 2 * (c / (Fintype.card ι + 1)))
    (by positivity)).1.mono' (Continuous.aestronglyMeasurable (by fun_prop))
    (ae_of_all _ fun u => ?_)
  rw [norm_eq_abs, abs_of_pos (exp_pos _), exp_le_exp, neg_le_neg_iff, mul_assoc]
  refine mul_le_mul_of_nonneg_left (le_trans ?_ (h u)) (by positivity)
  rw [div_mul_eq_mul_div, div_le_iff₀ hD, mul_assoc]
  refine mul_le_mul_of_nonneg_left ((sq_le u).trans ?_) hc.le
  nlinarith [sq_nonneg ‖u‖]

end Walk

end LatticeWalk.Decay
