import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `cv_eventually`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `cv_eventually`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

lemma cv_eventually (c : ℝ) : ∀ᶠ n : ℕ in atTop, cv n c = 1 ∧ cv' n c = 0 := by
  filter_upwards [tendsto_natCast_atTop_atTop.eventually_gt_atTop c] with n hn
  have h : 1 < 2 - c / ((n : ℝ) + 1) := by
    have : c / ((n : ℝ) + 1) < 1 := (div_lt_one (by positivity)).2 (by linarith)
    linarith
  exact ⟨smoothTransition.one_of_one_le h.le, by rw [cv', S3.deriv_st_one h, zero_div, neg_zero]⟩

end QOU.FluidDynamics.H3
