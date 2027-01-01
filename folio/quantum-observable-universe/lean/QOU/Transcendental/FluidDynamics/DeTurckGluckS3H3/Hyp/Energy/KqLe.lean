import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `kq_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `kq_le`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

section bounds

variable (y x : H3) (v : T3)

/-- For `c ≥ 2`: `c/(c² - 1)^{3/2} ≤ 4/c²`. -/
lemma kq_le {c : ℝ} (hc : 2 ≤ c) : c ^ 3 * kq c ≤ 1 + 4 / c ^ 2 ∧ 1 ≤ c ^ 3 * kq c := by
  have h0 : 0 < c ^ 2 - 1 := by nlinarith
  have hs := sqrt_pos.2 h0
  have e := sq_sqrt h0.le
  have hp : (0 : ℝ) < c := by linarith
  have hsc : √(c ^ 2 - 1) ≤ c := by rw [sqrt_le_left hp.le]; linarith
  have h1 : c ^ 3 * kq c = (c / √(c ^ 2 - 1)) ^ 3 := by rw [kq, div_pow, div_eq_mul_inv]
  have h2 : 1 ≤ c / √(c ^ 2 - 1) := (one_le_div hs).2 hsc
  refine ⟨?_, by rw [h1]; exact one_le_pow₀ h2⟩
  rw [h1]
  set r := c / √(c ^ 2 - 1) with hr
  have h3 : r ^ 2 * (c ^ 2 - 1) = c ^ 2 := by rw [hr, div_pow, e]; field_simp
  -- `r² = 1 + 1/(c² - 1)`, and `r³ ≤ r⁴`
  have h4 : r ^ 3 ≤ r ^ 4 := pow_le_pow_right₀ h2 (by norm_num)
  have h5 : r ^ 2 = c ^ 2 / (c ^ 2 - 1) := (eq_div_iff h0.ne').2 h3
  refine h4.trans ?_
  have h6 : r ^ 4 = (c ^ 2 / (c ^ 2 - 1)) ^ 2 := by rw [← h5]; ring
  rw [h6, div_pow, div_le_iff₀ (by positivity)]
  have h7 : (1 + 4 / c ^ 2) * (c ^ 2 - 1) ^ 2 - (c ^ 2) ^ 2 = (2 * c ^ 4 - 7 * c ^ 2 + 4) / c ^ 2 := by field_simp; ring
  have h8 : 0 ≤ (2 * c ^ 4 - 7 * c ^ 2 + 4) / c ^ 2 := div_nonneg (by nlinarith [sq_nonneg (c ^ 2 - 4)]) (by positivity)
  linarith

end bounds

end QOU.FluidDynamics.H3
