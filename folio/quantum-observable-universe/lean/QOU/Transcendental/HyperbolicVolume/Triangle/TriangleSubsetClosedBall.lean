import QOU.Transcendental.HyperbolicVolume.Triangle.CrossSum

set_option autoImplicit false

/-!
# The volume over a triangle: `triangle_subset_closedBall`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Triangle`.

Archimedean step: T3 `triangle_subset_closedBall`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- A positively oriented triangle with vertices in a closed disc lies in that disc. -/
theorem triangle_subset_closedBall {o v1 v2 v3 : ℂ} {R : ℝ} (hA : 0 < cross (v2 - v1) (v3 - v1))
    (h1 : ‖v1 - o‖ ≤ R) (h2 : ‖v2 - o‖ ≤ R) (h3 : ‖v3 - o‖ ≤ R) :
    triangle v1 v2 v3 ⊆ Metric.closedBall o R := by
  intro w ⟨a, b, c⟩
  rw [Metric.mem_closedBall, dist_eq_norm]
  have hb := barycentric o v1 v2 v3 w
  rw [cross_sum] at hb
  set A := cross (v2 - v1) (v3 - v1)
  have hA' : (A : ℂ) ≠ 0 := by exact_mod_cast hA.ne'
  have hw : w - o = (A : ℂ)⁻¹ * ((cross (v3 - v2) (w - v2) : ℂ) * (v1 - o)
      + (cross (v1 - v3) (w - v3) : ℂ) * (v2 - o) + (cross (v2 - v1) (w - v1) : ℂ) * (v3 - o)) := by
    rw [hb, ← mul_assoc, inv_mul_cancel₀ hA', one_mul]
  have hs : cross (v3 - v2) (w - v2) + cross (v1 - v3) (w - v3) + cross (v2 - v1) (w - v1) = A := by
    have := cross_sum v1 v2 v3 w; linarith
  rw [hw, norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hA]
  have hn : ‖(cross (v3 - v2) (w - v2) : ℂ) * (v1 - o)
      + (cross (v1 - v3) (w - v3) : ℂ) * (v2 - o) + (cross (v2 - v1) (w - v1) : ℂ) * (v3 - o)‖
      ≤ A * R := by
    refine (norm_add₃_le).trans ?_
    simp only [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg a, abs_of_nonneg b,
      abs_of_nonneg c]
    calc _ ≤ cross (v3 - v2) (w - v2) * R + cross (v1 - v3) (w - v3) * R
          + cross (v2 - v1) (w - v1) * R := by gcongr
      _ = A * R := by rw [← hs]; ring
  calc A⁻¹ * _ ≤ A⁻¹ * (A * R) := by gcongr
    _ = R := by field_simp

end QOU.HyperbolicVolume
