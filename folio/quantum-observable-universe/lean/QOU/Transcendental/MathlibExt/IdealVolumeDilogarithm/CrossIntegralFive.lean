import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.CrossIntegralOneSub

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 11 of 12: `crossIntegral_five`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.crossIntegral_five`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The five-term relation in the cross-ratios. -/
theorem crossIntegral_five : SuslinFiveTerm crossIntegral := by
  intro x y x0 x1 y0 y1 xy
  have x1' := sub_ne_zero.2 x1
  have y1' := sub_ne_zero.2 y1
  have yx := sub_ne_zero.2 (Ne.symm xy)
  have a₁ : area ![1, 0] ![(0 : ℂ), 1] ≠ 0 := by simp [area]
  have a₂ (z : ℂ) : area ![1, 0] ![z, 1] ≠ 0 := by simp [area]
  have a₃ (z w : ℂ) (h : z - w ≠ 0) : area ![z, 1] ![w, 1] ≠ 0 := by simpa [area] using h
  have b₁ (z : ℂ) (h : z ≠ 0) : area ![(0 : ℂ), 1] ![z, 1] ≠ 0 := by simpa [area] using h
  have h := idealIntegral_five (a := ![1, 0]) (b := ![0, 1]) (c := ![y, 1]) (e := ![x, 1]) (f := ![1, 1]) a₁ (a₂ y) (a₂ x) (a₂ 1)
    (b₁ y y0) (b₁ x x0) (b₁ 1 one_ne_zero) (a₃ _ _ yx) (a₃ _ _ y1') (a₃ _ _ x1')
  rw [idealIntegral_eq_crossIntegral (b₁ y y0) (b₁ x x0) (b₁ 1 one_ne_zero) (a₃ _ _ yx) (a₃ _ _ y1') (a₃ _ _ x1'),
    idealIntegral_eq_crossIntegral (a₂ y) (a₂ x) (a₂ 1) (a₃ _ _ yx) (a₃ _ _ y1') (a₃ _ _ x1'),
    idealIntegral_eq_crossIntegral a₁ (a₂ x) (a₂ 1) (b₁ x x0) (b₁ 1 one_ne_zero) (a₃ _ _ x1'),
    idealIntegral_eq_crossIntegral a₁ (a₂ y) (a₂ 1) (b₁ y y0) (b₁ 1 one_ne_zero) (a₃ _ _ y1'),
    idealIntegral_eq_crossIntegral a₁ (a₂ y) (a₂ x) (b₁ y y0) (b₁ x x0) (a₃ _ _ yx)] at h
  have X1 := sub_ne_zero.2 (Ne.symm x1)
  have Y1 := sub_ne_zero.2 (Ne.symm y1)
  have p₁ : crossIntegral ((1 - x) / (1 - y)) = -crossIntegral ((y - x) / (y - 1)) := by
    rw [← crossIntegral_one_sub (div_ne_zero yx y1') (fun h => x1 (by rw [div_eq_one_iff_eq y1'] at h; linear_combination -h))]
    congr 1; field_simp; ring
  have Yi : 1 - y⁻¹ ≠ 0 := fun h => y1 (by field_simp at h; linear_combination h)
  have p₂ : crossIntegral ((1 - x⁻¹) / (1 - y⁻¹)) = -crossIntegral ((y - x) / (x * (y - 1))) := by
    rw [← crossIntegral_one_sub (div_ne_zero yx (mul_ne_zero x0 y1')) (fun h => ?_)]
    · congr 1; field_simp; ring
    · rw [div_eq_one_iff_eq (mul_ne_zero x0 y1')] at h
      exact mul_ne_zero y0 x1' (by linear_combination -h)
  rw [p₁, p₂]
  have q₀ : area ![(0 : ℂ), 1] ![1, 1] * area ![y, 1] ![x, 1] / (area ![(0 : ℂ), 1] ![x, 1] * area ![y, 1] ![1, 1]) =
      (y - x) / (x * (y - 1)) := by
    rw [div_eq_div_iff (mul_ne_zero (b₁ x x0) (a₃ _ _ y1')) (mul_ne_zero x0 y1')]; simp [area]; ring
  have q₁ : area ![1, 0] ![(1 : ℂ), 1] * area ![y, 1] ![x, 1] / (area ![1, 0] ![x, 1] * area ![y, 1] ![1, 1]) =
      (y - x) / (y - 1) := by simp [area]
  have q₂ : area ![1, 0] ![(1 : ℂ), 1] * area ![0, 1] ![x, 1] / (area ![1, 0] ![x, 1] * area ![0, 1] ![1, 1]) = x := by simp [area]
  have q₃ : area ![1, 0] ![(1 : ℂ), 1] * area ![0, 1] ![y, 1] / (area ![1, 0] ![y, 1] * area ![0, 1] ![1, 1]) = y := by simp [area]
  have q₄ : area ![1, 0] ![x, 1] * area ![0, 1] ![y, 1] / (area ![1, 0] ![y, 1] * area ![0, 1] ![x, 1]) = y / x := by simp [area]
  rw [q₀, q₁, q₂, q₃, q₄] at h
  linarith

end MathlibExt.GeneralLinear
