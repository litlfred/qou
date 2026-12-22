import QOU.Transcendental.Knot.MilnorCrofton.LuneFAdd
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner

/-!
# `MilnorCrofton`, step 27 of 30: `luneVol_eq`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 luneVol_eq
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- **The volume of a lune is proportional to its angle**:
`vol (B ∩ lune x y) = ∠(x, y)/(2π) · vol B` for nonzero `x, y`. -/
theorem luneVol_eq {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) :
    luneVol x y = angle x y / (2 * π) * (volume (ball1 : Set V)).toReal := by
  set x' := ‖x‖⁻¹ • x
  set y' := ‖y‖⁻¹ • y
  have px : 0 < ‖x‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr hx)
  have py : 0 < ‖y‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr hy)
  have hx1 : ‖x'‖ = 1 := norm_inv_norm_smul hx
  have hy1 : ‖y'‖ = 1 := norm_inv_norm_smul hy
  have hlune : lune x y = lune x' y' := by rw [lune_smul_left px, lune_smul_right py]
  have hang : angle x y = angle x' y' := by
    rw [angle_smul_left_of_pos _ _ px, angle_smul_right_of_pos _ _ py]
  have hL : luneVol x y = luneVol x' y' := by simp only [luneVol, hlune]
  rw [hL, hang]
  have hx0 : x' ≠ 0 := by intro h; rw [h, norm_zero] at hx1; exact zero_ne_one hx1
  set w := y' - ⟪y', x'⟫ • x'
  by_cases hw : w = 0
  · -- `y'` is `± x'`
    have hyx : y' = ⟪y', x'⟫ • x' := sub_eq_zero.mp hw
    have hc : ⟪y', x'⟫ ^ 2 = 1 := by
      have h := congrArg (fun v => ‖v‖) hyx
      simp only [norm_smul, hx1, hy1, mul_one, Real.norm_eq_abs] at h
      rw [← sq_abs, ← h]; norm_num
    rcases mul_self_eq_one_iff.mp (by nlinarith : ⟪y', x'⟫ * ⟪y', x'⟫ = 1) with h1 | h1
    · rw [h1, one_smul] at hyx
      rw [hyx, luneVol_self, angle_self hx0]; ring
    · rw [h1, neg_one_smul] at hyx
      have h2 := two_mul_luneVol_neg hx0
      rw [hyx, angle_self_neg_of_nonzero hx0, ← h2, div_mul_eq_mul_div,
        eq_div_iff (by positivity)]
      ring
  · set nn := ‖w‖⁻¹ • w
    have hw0 : 0 < ‖w‖ := norm_pos_iff.mpr hw
    have hn1 : ‖nn‖ = 1 := norm_inv_norm_smul hw
    have hxx : ⟪x', x'⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hx1]; norm_num
    have hxn : ⟪x', nn⟫ = 0 := by
      simp only [nn, w, inner_smul_right, inner_sub_right, hxx, real_inner_comm y' x']
      ring
    set θ := angle x' y'
    have hcos : cos θ = ⟪y', x'⟫ := by
      simp only [θ]; rw [cos_angle, hx1, hy1, real_inner_comm]; simp
    have hsin : sin θ = ‖w‖ := by
      simp only [θ]; rw [angle_comm]; exact sin_angle_eq_norm_perp hy1 hx1
    have hdir : dir x' nn θ = y' := by
      simp only [dir, hcos, hsin, nn, smul_smul, mul_inv_cancel₀ hw0.ne', one_smul, w]
      abel
    have hF := linear_of_additive (luneF x' nn) (fun t _ _ => luneVol_nonneg _ _)
      (fun t s ht hs hts => luneF_add hx1 hn1 hxn ht hs hts) θ (angle_nonneg _ _)
      (angle_le_pi _ _)
    have hFπ : luneF x' nn π = luneVol x' (-x') := by rw [luneF, dir_pi]
    have h2 := two_mul_luneVol_neg hx0
    have hL : luneVol x' y' = luneF x' nn θ := by rw [luneF, hdir]
    rw [hL, hF, hFπ, ← h2, div_mul_eq_mul_div, div_mul_eq_mul_div,
      div_eq_div_iff (by positivity) (by positivity)]
    ring
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
