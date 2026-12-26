import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.Darboux
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.Analysis.Calculus.LHopital
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Convex.StrictConvexBetween
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.InnerProductSpace.Convex
import Mathlib.Analysis.Normed.Affine.Isometry
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Geometry.Euclidean.Inversion.Calculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.OpenPos
import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs

/-!
# The Möbius energy of a closed curve: `inversion_line`

Archimedean step: T3 `inversion_line`

-- Ref: [freedman1994] §2, Theorem 2.1 and Corollary 2.2
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The inverse of a line that misses the centre is a circle without one point. -/
theorem inversion_line {n w b : E} (hn : n ≠ 0) (hw : ‖w‖ = 1) (h : ⟪w, n⟫ = 0) :
    insert b (range fun a : ℝ => b + (‖n + a • w‖ ^ 2)⁻¹ • (n + a • w))
      = circle (b + (2 * ‖n‖ ^ 2)⁻¹ • n) w (‖n‖⁻¹ • n) (2 * ‖n‖)⁻¹ := by
  have hN : 0 < ‖n‖ := norm_pos_iff.2 hn
  have hD (a : ℝ) : ‖n + a • w‖ ^ 2 = ‖n‖ ^ 2 + a ^ 2 := by
    rw [norm_add_sq_real, inner_smul_right, real_inner_comm, h, norm_smul, hw, Real.norm_eq_abs, mul_one, sq_abs]
    ring
  ext z
  constructor
  · rintro (rfl | ⟨a, rfl⟩)
    · refine ⟨0, -(2 * ‖n‖)⁻¹, by ring, ?_⟩
      rw [zero_smul, zero_add, smul_smul, add_assoc, ← add_smul]
      rw [show (2 * ‖n‖ ^ 2)⁻¹ + -(2 * ‖n‖)⁻¹ * ‖n‖⁻¹ = 0 by field_simp; ring, zero_smul, add_zero]
    · have hp : 0 < ‖n‖ ^ 2 + a ^ 2 := by positivity
      refine ⟨a / (‖n‖ ^ 2 + a ^ 2), ‖n‖ / (‖n‖ ^ 2 + a ^ 2) - (2 * ‖n‖)⁻¹, by field_simp; ring, ?_⟩
      simp only [hD]
      rw [smul_add, smul_smul, smul_smul, add_assoc, add_left_comm _ ((a / _) • w), ← add_smul, add_comm (_ • n)]
      congr 3 <;> field_simp
      ring
  · rintro ⟨x, y, hxy, rfl⟩
    rcases eq_or_ne (y + (2 * ‖n‖)⁻¹) 0 with hy | hy
    · left
      have hy' : y = -(2 * ‖n‖)⁻¹ := by linarith
      have hx : x = 0 := by rw [hy', neg_sq] at hxy; simpa using hxy
      rw [hx, hy', zero_smul, zero_add, smul_smul, add_assoc, ← add_smul,
        show (2 * ‖n‖ ^ 2)⁻¹ + -(2 * ‖n‖)⁻¹ * ‖n‖⁻¹ = 0 by field_simp; ring, zero_smul, add_zero]
    · right
      set r := y + (2 * ‖n‖)⁻¹ with hr
      have hy2 : y = r - (2 * ‖n‖)⁻¹ := by rw [hr]; ring
      have h1 : x ^ 2 + r ^ 2 = r / ‖n‖ := by
        rw [hy2] at hxy
        have : x ^ 2 + r ^ 2 = 2 * r * (2 * ‖n‖)⁻¹ := by linarith
        rw [this]; field_simp
      refine ⟨‖n‖ * x / r, ?_⟩
      have h2 : (‖n‖ ^ 2 + (‖n‖ * x / r) ^ 2)⁻¹ = r / ‖n‖ := by
        rw [show ‖n‖ ^ 2 + (‖n‖ * x / r) ^ 2 = ‖n‖ ^ 2 * (x ^ 2 + r ^ 2) / r ^ 2 by field_simp; ring, h1]
        field_simp
      simp only [hD, h2]
      rw [smul_add, smul_smul, smul_smul, add_assoc, add_left_comm _ (x • w), ← add_smul, add_comm (_ • n)]
      congr 3
      · field_simp
      · rw [hy2]; field_simp; ring

end MobiusEnergy
