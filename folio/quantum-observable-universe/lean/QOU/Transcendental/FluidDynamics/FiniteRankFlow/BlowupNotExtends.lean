import QOU.Transcendental.FluidDynamics.FiniteRankFlow.BlowupSolves
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.SolvesContinuousOn

/-!
# A finite-rank flow that blows up: no extension past `t = 1`
-/

open Set

namespace QOU.FluidDynamics.FiniteRankFlow

/-- It does not extend past `1`. -/
theorem blowup_not_extends :
    ¬ ∃ T' > (1 : ℝ), ∃ w : ℝ → ℝ, Solves scalarModel w (Icc 0 T') ∧
      EqOn (fun t => (1 - t)⁻¹) w (Ico 0 1) := by
  rintro ⟨T', hT', w, hw, heq⟩
  obtain ⟨R, hR⟩ := isCompact_Icc.exists_bound_of_continuousOn hw.continuousOn
  have hR1 : 0 < |R| + 2 := by positivity
  set t := 1 - (|R| + 2)⁻¹
  have hi : (|R| + 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [abs_nonneg R])
  have ht : t ∈ Ico (0 : ℝ) 1 := ⟨by simp only [t]; linarith, by simp only [t]; linarith [inv_pos.mpr hR1]⟩
  have h := hR t ⟨ht.1, by linarith [ht.2]⟩
  rw [← heq ht] at h
  simp only [t, sub_sub_cancel, inv_inv, Real.norm_eq_abs, abs_of_pos hR1] at h
  linarith [le_abs_self R]

end QOU.FluidDynamics.FiniteRankFlow
