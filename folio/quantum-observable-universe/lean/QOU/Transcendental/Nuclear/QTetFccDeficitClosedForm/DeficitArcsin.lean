import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm.HalfDeficitQPos

/-!
# The FCC deficit angle as an arcsine

From `1 - cos (δ/2) = h⁴/(2 D)` and `0 ≤ δ/2 ≤ π`: `sin (δ/4) = h²/(2 √D)`, so
`δ = 4 arcsin (h²/(2 √D([3]_q)))` with no remainder.

Archimedean step: T3 deficit_eq_four_arcsin
-/

namespace QOU.Nuclear.QTetFccDeficitClosedForm

open Real

/-- `δ = 4 arcsin ((q - q⁻¹)² / (2 √D([3]_q)))` for every real `q ≠ 0`, where
`δ = 2 · halfDeficit [3]_q`. -/
theorem deficit_eq_four_arcsin (q : ℝ) (hq : q ≠ 0) :
    2 * halfDeficit (qInt3 q) = 4 * arcsin ((q - q⁻¹) ^ 2 / (2 * √(D (qInt3 q)))) := by
  have h3 := qInt3_sub_three q hq.isUnit
  rw [Ring.inverse_eq_inv'] at h3
  have hx : 3 ≤ qInt3 q := by nlinarith [sq_nonneg (q - q⁻¹)]
  have hid := one_sub_cos_half_deficit (qInt3 q) (by linarith)
  have hD := D_pos (qInt3 q) (by linarith)
  rw [← h3]
  set x := qInt3 q
  have hx0 : 0 < x := by linarith
  have h1 : 0 ≤ halfDeficit x := by
    refine sub_nonneg.2 (arccos_le_arccos ?_)
    rw [div_le_div_iff₀ hx0 (by linarith)]; nlinarith
  have h2 : halfDeficit x ≤ π := by
    have := arccos_le_pi (1 / x)
    have := arccos_nonneg ((x - 1) / (2 * x))
    unfold halfDeficit; linarith
  have hs : sin (halfDeficit x / 2) = (x - 3) / (2 * √(D x)) := by
    refine (sq_eq_sq₀ (sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith))
      (div_nonneg (by linarith) (by positivity))).1 ?_
    have hc := cos_sq (halfDeficit x / 2)
    rw [mul_div_cancel₀ _ (two_ne_zero' ℝ)] at hc
    have e : ((x - 3) / (2 * √(D x))) ^ 2 = (x - 3) ^ 2 / (2 * D x) / 2 := by
      rw [div_pow, mul_pow, sq_sqrt hD.le]; field_simp
    rw [e, ← hid, sin_sq, hc]; ring
  rw [← hs, arcsin_sin (by linarith [pi_pos]) (by linarith)]
  ring

end QOU.Nuclear.QTetFccDeficitClosedForm
