import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit.IntegralQuadCos

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GaussianLimit`: `abs_heat_le`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W} (F : W.Frame)

namespace Frame

/-- The exponential bound with a tilt of size `a` in the direction of `x`. -/
theorem abs_heat_le [DecidableEq ι] {t a M : ℝ} (ht : 0 ≤ t) (ha : 0 ≤ a) (x : ι → ℤ)
    (hM : ∀ y ∈ W.w.support, F.rad y ≤ M) (h1 : a * F.rad x * M ≤ 1) (h2 : a * t ≤ 1 / 2) :
    |W.heat t x| ≤ exp (-(a * F.rad x ^ 2 / 2)) * W.heat t 0 := by
  obtain ⟨l, hl⟩ : ∃ l, l = a • F.A.symm (F.B (castVec x)) := ⟨_, rfl⟩
  have e1 (y : ι → ℤ) : dot y l = a * pair (F.B (castVec y)) (F.B (castVec x)) := by
    rw [dot_eq_pair, hl, pair_smul_right, ← F.pair_eq, F.A.apply_symm_apply]
  have e2 : W.quad l = a ^ 2 * F.rad x ^ 2 := by
    rw [hl, quad_smul, F.quad_eq, F.A.apply_symm_apply, rad_sq]
  refine (W.abs_heat_le ht x l fun y hy => ?_).trans
    (mul_le_mul_of_nonneg_right (exp_le_exp.2 ?_) (W.heat_zero_nonneg t))
  · rw [e1, abs_mul, abs_of_nonneg ha]
    calc a * |pair (F.B (castVec y)) (F.B (castVec x))| ≤ a * (F.rad y * F.rad x) :=
          mul_le_mul_of_nonneg_left (abs_pair_le _ _) ha
      _ ≤ a * (M * F.rad x) := by
          have := mul_le_mul_of_nonneg_right (hM y hy) (F.rad_nonneg x)
          exact mul_le_mul_of_nonneg_left this ha
      _ ≤ 1 := by linarith
  · rw [e1, e2, pair_self, ← rad_sq]
    have := mul_le_mul_of_nonneg_right h2 (mul_nonneg ha (sq_nonneg (F.rad x)))
    nlinarith

end Frame

end Walk

end LatticeWalk.Decay
