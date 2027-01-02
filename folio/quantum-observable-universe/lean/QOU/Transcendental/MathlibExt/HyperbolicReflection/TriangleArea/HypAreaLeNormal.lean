import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Region.LintegralRegionLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.HypAreaLeAux

/-!
# The area of a hyperbolic triangle

Archimedean step: T3 `hypArea_le_normal`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory

/-- The case where the first side lies on the imaginary axis. -/
theorem hypArea_le_normal {n₁ n₂ : Form} {a b c : ℝ} (ha : 0 < a) (ha' : a ≤ Real.pi / 2)
    (hb : 0 < b) (hb' : b ≤ Real.pi / 2) (hc : 0 < c) (hc' : c ≤ Real.pi / 2)
    (h1 : n₁.pair n₁ = 1) (h2 : n₂.pair n₂ = 1) (hv1 : n₁.v = Real.cos a) (hv2 : n₂.v = Real.cos b)
    (h12 : n₁.pair n₂ = -Real.cos c) {P : ℍ} (hP : 0 < P.re)
    (hP1 : wall n₁ P = 0) (hP2 : wall n₂ P = 0) :
    hypArea {z | 0 ≤ z.re ∧ 0 ≤ wall n₁ z ∧ 0 ≤ wall n₂ z} ≤
      ENNReal.ofReal (Real.pi - a - b - c) := by
  have hπ := Real.pi_pos
  have sa := Real.sin_pos_of_pos_of_lt_pi ha (by linarith)
  have sb := Real.sin_pos_of_pos_of_lt_pi hb (by linarith)
  have ca : 0 ≤ Real.cos a := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) ha'
  have cb : 0 ≤ Real.cos b := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) hb'
  have cc : 0 ≤ Real.cos c := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) hc'
  have k1 : n₁.u * n₁.w = -Real.sin a ^ 2 := by
    rw [Real.sin_sq, ← hv1]; simp only [Form.pair] at h1; linear_combination -h1
  have k2 : n₂.u * n₂.w = -Real.sin b ^ 2 := by
    rw [Real.sin_sq, ← hv2]; simp only [Form.pair] at h2; linear_combination -h2
  have k3 : n₁.u * n₂.w + n₂.u * n₁.w = 2 * (Real.cos c + Real.cos a * Real.cos b) := by
    simp only [Form.pair] at h12; rw [← hv1, ← hv2]; linear_combination -2 * h12
  have u1 : n₁.u ≠ 0 := by intro h; rw [h, zero_mul] at k1; nlinarith
  have u2 : n₂.u ≠ 0 := by intro h; rw [h, zero_mul] at k2; nlinarith
  have k4 : 0 ≤ Real.cos c + Real.cos a * Real.cos b := by positivity
  have hneg : n₁.u * n₂.u < 0 := by
    by_contra! h
    have h' := lt_of_le_of_ne h (mul_ne_zero u1 u2).symm
    have k5 : n₁.u * n₂.u * (n₁.u * n₂.w + n₂.u * n₁.w) =
        -(n₁.u ^ 2 * Real.sin b ^ 2 + n₂.u ^ 2 * Real.sin a ^ 2) := by
      linear_combination n₁.u ^ 2 * k2 + n₂.u ^ 2 * k1
    rw [k3] at k5
    have : 0 < n₁.u ^ 2 * Real.sin b ^ 2 + n₂.u ^ 2 * Real.sin a ^ 2 := by positivity
    have := mul_nonneg h (mul_nonneg zero_le_two k4)
    linarith
  rcases mul_neg_iff.1 hneg with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · exact hypArea_le_aux ha ha' hb hb' hc hc' h1 h2 hv1 hv2 h12 h3 h4 hP hP1 hP2
  · have := hypArea_le_aux hb hb' ha ha' hc hc' h2 h1 hv2 hv1
      (by rw [← h12]; simp only [Form.pair]; ring) h4 h3 hP hP2 hP1
    rw [show Real.pi - a - b - c = Real.pi - b - a - c by ring]
    convert this using 3
    ext z; tauto

end MathlibExt.UpperHalfPlaneWall
