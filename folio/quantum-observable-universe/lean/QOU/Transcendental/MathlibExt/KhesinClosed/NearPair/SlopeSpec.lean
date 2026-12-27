import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.AbsGaussLeDet

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `slope_spec`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 slope_spec
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct

/-- The constant for the lower bound of the distance. -/
noncomputable def slope (c K : ℝ) : ℝ := 3 * K / c

/-- The largest time for which the estimates are used. -/
noncomputable def shortTime (c K : ℝ) : ℝ := c / (18 * K ^ 2)

lemma slope_spec {c K : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) : 1 ≤ slope c K ∧
    8 * K ^ 2 ≤ c ^ 2 * slope c K ^ 2 ∧ 2 * (shortTime c K * (3 * K) * slope c K) ≤ 1 ∧
      0 < shortTime c K ∧ shortTime c K ≤ 1 / 18 ∧ 4 * K * shortTime c K ≤ 1 := by
  have hK0 : 0 < K := by linarith
  have h5 : c / (18 * K ^ 2) ≤ 1 / 18 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  refine ⟨?_, ?_, ?_, ?_, h5, ?_⟩
  · rw [slope, le_div_iff₀ hc]; linarith
  · have : c ^ 2 * slope c K ^ 2 = 9 * K ^ 2 := by rw [slope]; field_simp; norm_num
    rw [this]; nlinarith [sq_nonneg K]
  · have : 2 * (shortTime c K * (3 * K) * slope c K) = 1 := by
      rw [slope, shortTime]; field_simp; norm_num
    exact this.le
  · rw [shortTime]; positivity
  · rw [shortTime, mul_div_assoc', div_le_one (by positivity)]
    nlinarith [mul_pos hK0 hK0]

end MathlibExt.KhesinClosed
