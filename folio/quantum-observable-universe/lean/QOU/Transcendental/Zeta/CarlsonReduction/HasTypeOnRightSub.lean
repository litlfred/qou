import QOU.Transcendental.Zeta.CarlsonReduction.CarlsonTheorem

/-!
# `CarlsonReduction`, step 2 of 11: `hasTypeOnRight_sub`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T1 hasTypeOnRight_sub
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

theorem hasTypeOnRight_sub {F G : ℂ → ℂ} {τ σ : ℝ} (hF : HasTypeOnRight F τ)
    (hG : HasTypeOnRight G σ) : HasTypeOnRight (F - G) (max τ σ) := by
  obtain ⟨C, hC⟩ := hF
  obtain ⟨D, hD⟩ := hG
  refine ⟨|C| + |D|, fun z hz => ?_⟩
  have e1 : Real.exp (τ * ‖z‖) ≤ Real.exp (max τ σ * ‖z‖) :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _))
  have e2 : Real.exp (σ * ‖z‖) ≤ Real.exp (max τ σ * ‖z‖) :=
    Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _))
  have h1 : ‖F z‖ ≤ |C| * Real.exp (max τ σ * ‖z‖) :=
    (hC z hz).trans (mul_le_mul (le_abs_self _) e1 (Real.exp_pos _).le (abs_nonneg _))
  have h2 : ‖G z‖ ≤ |D| * Real.exp (max τ σ * ‖z‖) :=
    (hD z hz).trans (mul_le_mul (le_abs_self _) e2 (Real.exp_pos _).le (abs_nonneg _))
  calc ‖(F - G) z‖ = ‖F z - G z‖ := rfl
    _ ≤ ‖F z‖ + ‖G z‖ := norm_sub_le _ _
    _ ≤ _ := by linarith

end QOU.Transcendental.Zeta.CarlsonReduction
