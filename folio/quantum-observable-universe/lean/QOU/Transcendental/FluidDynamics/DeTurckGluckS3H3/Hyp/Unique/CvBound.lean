import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `cv_bound`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `cv_bound`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

lemma cv_bound : ∃ K, ∀ (n : ℕ) (c : ℝ), 0 ≤ c → |cv' n c| * c ≤ K := by
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) ((smoothTransition.contDiff (n := 1)).continuous_deriv le_rfl).continuousOn
  have hK0 : 0 ≤ K := (norm_nonneg _).trans (hK 0 (by simp))
  refine ⟨2 * K, fun n c hc => ?_⟩
  have hn : (0 : ℝ) < n + 1 := by positivity
  by_cases h : 2 - c / ((n : ℝ) + 1) ∈ Icc (0 : ℝ) 1
  · have h1 := hK _ h
    have h2 : c / ((n : ℝ) + 1) ≤ 2 := by linarith [h.1]
    rw [cv', abs_neg, abs_div, abs_of_pos hn, div_mul_eq_mul_div, mul_div_assoc, ← Real.norm_eq_abs]
    calc _ ≤ K * 2 := mul_le_mul h1 h2 (by positivity) hK0
      _ = _ := mul_comm _ _
  · have : deriv smoothTransition (2 - c / ((n : ℝ) + 1)) = 0 := by
      rw [mem_Icc, not_and_or, not_le, not_le] at h
      exact h.elim S3.deriv_st_neg S3.deriv_st_one
    rw [cv', this]; simp; exact hK0

end QOU.FluidDynamics.H3
