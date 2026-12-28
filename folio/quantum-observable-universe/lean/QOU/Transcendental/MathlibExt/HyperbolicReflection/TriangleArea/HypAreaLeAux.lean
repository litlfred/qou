import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Region.LintegralRegionLe
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import QOU.Transcendental.MathlibExt.HyperbolicReflection.TriangleArea.ArcsinSubArcsin

/-!
# The area of a hyperbolic triangle

Archimedean step: T3 `hypArea_le_aux`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory

/-- The case where the first side lies on the imaginary axis, the second side is part of a circle
that the triangle lies outside of, and the third of one that it lies inside of. -/
theorem hypArea_le_aux {n₁ n₂ : Form} {a b c : ℝ} (ha : 0 < a) (ha' : a ≤ Real.pi / 2)
    (hb : 0 < b) (hb' : b ≤ Real.pi / 2) (hc : 0 < c) (hc' : c ≤ Real.pi / 2)
    (h1 : n₁.pair n₁ = 1) (h2 : n₂.pair n₂ = 1) (hv1 : n₁.v = Real.cos a) (hv2 : n₂.v = Real.cos b)
    (h12 : n₁.pair n₂ = -Real.cos c) (hu1 : 0 < n₁.u) (hu2 : n₂.u < 0) {P : ℍ} (hP : 0 < P.re)
    (hP1 : wall n₁ P = 0) (hP2 : wall n₂ P = 0) :
    hypArea {z | 0 ≤ z.re ∧ 0 ≤ wall n₁ z ∧ 0 ≤ wall n₂ z} ≤
      ENNReal.ofReal (Real.pi - a - b - c) := by
  obtain ⟨u₁, v₁, w₁⟩ := n₁
  obtain ⟨u₂, v₂, w₂⟩ := n₂
  have hπ := Real.pi_pos
  have ca : 0 ≤ Real.cos a := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) ha'
  have cb : 0 ≤ Real.cos b := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) hb'
  have lt1 : ∀ t, 0 < t → t ≤ Real.pi / 2 → Real.cos t < 1 := by
    intro t h h'
    rw [← Real.cos_zero]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl (by linarith) h
  have ca1 := lt1 a ha ha'
  have cb1 := lt1 b hb hb'
  have cc1 := lt1 c hc hc'
  simp only [Form.pair] at h1 h2 h12 hv1 hv2 hu1 hu2
  have hY := P.im_pos
  rw [wall, div_eq_zero_iff, or_iff_left hY.ne'] at hP1 hP2
  dsimp only at hP1 hP2
  set X := P.re with hX
  set Y := P.im with hY'
  rw [← hv1] at ca ca1
  rw [← hv2] at cb cb1
  -- centres and radii
  have hu2' : 0 < -u₂ := neg_pos.2 hu2
  have R1 : 0 < u₁⁻¹ := inv_pos.2 hu1
  have R2 : 0 < (-u₂)⁻¹ := inv_pos.2 hu2'
  have circ1 : ∀ x y : ℝ, (x - v₁ / u₁) ^ 2 + y ^ 2 - u₁⁻¹ ^ 2 =
      (u₁ * (x ^ 2 + y ^ 2) - 2 * v₁ * x + w₁) / u₁ := by
    intro x y; field_simp; linear_combination h1
  have circ2 : ∀ x y : ℝ, (-u₂)⁻¹ ^ 2 - ((x - v₂ / u₂) ^ 2 + y ^ 2) =
      (u₂ * (x ^ 2 + y ^ 2) - 2 * v₂ * x + w₂) / (-u₂) := by
    intro x y; have := hu2.ne; field_simp; linear_combination -h2
  have c1 : 0 ≤ v₁ / u₁ := div_nonneg ca hu1.le
  have c2 : v₂ / u₂ ≤ 0 := div_nonpos_of_nonneg_of_nonpos cb hu2.le
  have lin : ∀ x, ((-u₂)⁻¹ ^ 2 - (x - v₂ / u₂) ^ 2) - (u₁⁻¹ ^ 2 - (x - v₁ / u₁) ^ 2) =
      2 * (v₁ / u₁ - v₂ / u₂) * (X - x) := by
    intro x
    have e1 := circ1 X Y
    have e2 := circ2 X Y
    rw [hP1, zero_div] at e1
    rw [hP2, zero_div] at e2
    linear_combination e2 + e1
  have slope : 0 < v₁ / u₁ - v₂ / u₂ := by
    rcases (sub_nonneg.2 (c2.trans c1)).eq_or_lt with h | h
    · exfalso
      have z1 : v₁ / u₁ = 0 := by linarith
      have z2 : v₂ / u₂ = 0 := by linarith
      have z1' : v₁ = 0 := (div_eq_zero_iff.1 z1).resolve_right hu1.ne'
      have z2' : v₂ = 0 := (div_eq_zero_iff.1 z2).resolve_right hu2.ne
      rw [z1'] at h1 hP1 h12
      rw [z2'] at h2 hP2 h12
      set Z := X ^ 2 + Y ^ 2 with hZ
      have k1 : u₁ ^ 2 * Z = 1 := by linear_combination u₁ * hP1 + h1
      have k2 : u₂ ^ 2 * Z = 1 := by linear_combination u₂ * hP2 + h2
      have hZp : 0 < Z := by positivity
      have k3 : u₁ ^ 2 = u₂ ^ 2 := mul_right_cancel₀ hZp.ne' (k1.trans k2.symm)
      have k4 : u₁ = -u₂ := by
        rcases sq_eq_sq_iff_eq_or_eq_neg.1 k3 with h | h
        · linarith
        · exact h
      have : Real.cos c = 1 := by
        linear_combination h12 + (u₁ / 2) * hP2 + (u₂ / 2) * hP1 - u₁ * Z * k4 + k1
      linarith
    · exact h
  have hYsq : 0 < Y ^ 2 := by positivity
  have b1 : ∀ x ∈ Set.Icc 0 X, |x - v₁ / u₁| < u₁⁻¹ := by
    intro x hx
    have e1 := circ1 X Y
    rw [hP1, zero_div] at e1
    have e3 : X - v₁ / u₁ < u₁⁻¹ := lt_of_pow_lt_pow_left₀ 2 R1.le (by linarith)
    have e4 : v₁ / u₁ < u₁⁻¹ := by rw [div_eq_mul_inv]; exact mul_lt_of_lt_one_left R1 ca1
    rw [abs_lt]; constructor <;> linarith [hx.1, hx.2]
  have b2 : ∀ x ∈ Set.Icc 0 X, |x - v₂ / u₂| < (-u₂)⁻¹ := by
    intro x hx
    have e1 := circ2 X Y
    rw [hP2, zero_div] at e1
    have e3 : X - v₂ / u₂ < (-u₂)⁻¹ := lt_of_pow_lt_pow_left₀ 2 R2.le (by linarith)
    rw [abs_lt]; constructor <;> linarith [hx.1, hx.2]
  refine (lintegral_region_le R1 R2 hP.le b1 b2 ?_ ?_).trans ?_
  · intro x hx
    have := lin x
    have := mul_nonneg (mul_nonneg zero_le_two slope.le) (sub_nonneg.2 hx.2)
    linarith
  · rintro _ ⟨z, ⟨h3, h4, h5⟩, rfl⟩
    rw [mem_wall_iff] at h4 h5
    have e1 := circ1 z.re z.im
    have e2 := circ2 z.re z.im
    have p1 := div_nonneg h4 hu1.le
    have p2 := div_nonneg h5 hu2'.le
    dsimp only at p1 p2
    rw [← e1] at p1
    rw [← e2] at p2
    refine ⟨⟨h3, ?_⟩, z.im_pos, by rw [coe_re, coe_im]; linarith, by rw [coe_re, coe_im]; linarith⟩
    have e3 := lin z.re
    have e4 : 0 ≤ 2 * (v₁ / u₁ - v₂ / u₂) * (X - z.re) := by rw [← e3]; linarith
    have := nonneg_of_mul_nonneg_right e4 (by positivity)
    rw [coe_re]; linarith
  · refine ENNReal.ofReal_le_ofReal (le_of_eq ?_)
    have s1 : (X - v₁ / u₁) / u₁⁻¹ = u₁ * X - v₁ := by field_simp
    have s2 : (X - v₂ / u₂) / (-u₂)⁻¹ = -(u₂ * X - v₂) := by have := hu2.ne; field_simp
    have s3 : (0 - v₁ / u₁) / u₁⁻¹ = -Real.cos a := by rw [← hv1]; field_simp; ring
    have s4 : (0 - v₂ / u₂) / (-u₂)⁻¹ = Real.cos b := by
      rw [← hv2]; have := hu2.ne; field_simp; ring
    rw [s1, s2, s3, s4, Real.arcsin_neg (Real.cos a), ← Real.sin_pi_div_two_sub,
      ← Real.sin_pi_div_two_sub b,
      Real.arcsin_sin (by linarith) (by linarith), Real.arcsin_sin (by linarith) (by linarith)]
    have key := arcsin_sub_arcsin (s₁ := u₁ * X - v₁) (t₁ := u₁ * Y) (s₂ := -(u₂ * X - v₂))
      (t₂ := -u₂ * Y) hc hc' (by linear_combination u₁ * hP1 + h1)
      (by linear_combination u₂ * hP2 + h2) (by positivity) (by positivity)
      (by linear_combination -h12 - (u₁ / 2) * hP2 - (u₂ / 2) * hP1) (by
        have m1 := mul_nonneg hu1.le cb
        have m2 := mul_nonneg hu2'.le ca
        have : 0 ≤ Y * (u₁ * v₂ + -u₂ * v₁) := by positivity
        linarith)
    linarith

end MathlibExt.UpperHalfPlaneWall
