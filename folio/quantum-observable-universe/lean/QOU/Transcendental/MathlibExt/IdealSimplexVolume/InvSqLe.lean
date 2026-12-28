import QOU.Transcendental.MathlibExt.IdealSimplexVolume.IntegrableOnVolBound

/-!
# The volume integral of a simplex in three dimensions, step 3 of 7: `inv_sq_le`

The overview is in `QOU.Transcendental.MathlibExt.IdealSimplexVolume`.

Archimedean step: T3 `MathlibExt.IdealSimplex.inv_sq_le`
-/

set_option autoImplicit false

namespace MathlibExt.IdealSimplex

open MeasureTheory Set

/-- The elementary estimate behind the bound: split `D⁻²` into powers of the four factors. -/
theorem inv_sq_le {D E t s r : ℝ} (ht : t < 1) (hs : 0 < s) (hs' : s < 1) (hr : 0 < r) (hr' : r < 1)
    (h₁ : 1 - t ≤ D) (h₂ : s * E ≤ D) (h₃ : 1 - s ≤ E) (h₄ : r * (1 - r) ≤ E) :
    s / D ^ 2 ≤ volBound (r, s, t) := by
  have ht' := sub_pos.2 ht
  have hs1 := sub_pos.2 hs'
  have hr1 := sub_pos.2 hr'
  have hE : 0 < E := hs1.trans_le h₃
  have hD : 0 < D := ht'.trans_le h₁
  have hsE : 0 < s * E := mul_pos hs hE
  have k₁ : (1 - t) ^ (1 / 2 : ℝ) * ((s ^ (3 / 2 : ℝ)) * ((1 - s) ^ (3 / 4 : ℝ) * (r ^ (3 / 4 : ℝ) * (1 - r) ^ (3 / 4 : ℝ)))) ≤ D ^ 2 := by
    have a₁ : (1 - t) ^ (1 / 2 : ℝ) ≤ D ^ (1 / 2 : ℝ) := Real.rpow_le_rpow ht'.le h₁ (by norm_num)
    have a₂ : (s * E) ^ (3 / 2 : ℝ) ≤ D ^ (3 / 2 : ℝ) := Real.rpow_le_rpow hsE.le h₂ (by norm_num)
    have a₃ : (1 - s) ^ (3 / 4 : ℝ) ≤ E ^ (3 / 4 : ℝ) := Real.rpow_le_rpow hs1.le h₃ (by norm_num)
    have a₄ : (r * (1 - r)) ^ (3 / 4 : ℝ) ≤ E ^ (3 / 4 : ℝ) :=
      Real.rpow_le_rpow (mul_pos hr hr1).le h₄ (by norm_num)
    have e₁ : D ^ 2 = D ^ (1 / 2 : ℝ) * D ^ (3 / 2 : ℝ) := by
      rw [← Real.rpow_add hD, ← Real.rpow_natCast]; norm_num
    have e₂ : E ^ (3 / 2 : ℝ) = E ^ (3 / 4 : ℝ) * E ^ (3 / 4 : ℝ) := by
      rw [← Real.rpow_add hE]; norm_num
    rw [Real.mul_rpow hs.le hE.le, e₂] at a₂
    rw [Real.mul_rpow hr.le hr1.le] at a₄
    rw [e₁]
    refine mul_le_mul a₁ (le_trans ?_ a₂) (by positivity) (by positivity)
    exact mul_le_mul_of_nonneg_left (mul_le_mul a₃ a₄ (by positivity) (by positivity)) (by positivity)
  have e : volBound (r, s, t) = s / ((1 - t) ^ (1 / 2 : ℝ) * ((s ^ (3 / 2 : ℝ)) * ((1 - s) ^ (3 / 4 : ℝ) *
      (r ^ (3 / 4 : ℝ) * (1 - r) ^ (3 / 4 : ℝ))))) := by
    have e₃ : s ^ (-(1 / 2) : ℝ) = s / s ^ (3 / 2 : ℝ) := by
      rw [eq_div_iff (by positivity), ← Real.rpow_add hs]; norm_num
    simp only [volBound, Real.rpow_eq_pow]
    rw [e₃, Real.rpow_neg hr.le, Real.rpow_neg hr1.le, Real.rpow_neg hs1.le, Real.rpow_neg ht'.le]
    field_simp
  rw [e]
  exact div_le_div_of_nonneg_left hs.le (by positivity) k₁

end MathlibExt.IdealSimplex
