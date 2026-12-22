import QOU.Transcendental.BraidsAndKnots.KZEdge.DifferentiableOnMt

/-!
# `KZEdge`, step 3 of 13: `norm_Mt_le`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 norm_Mt_le
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem norm_Mt_le (A B : R) (j : ℕ) {s : ℂ} (hs : s ∈ U) :
    ‖Mt A B j s‖ ≤ (‖A‖ + ‖B‖) * (11 / 10) ^ j := by
  have h1 : (1 : ℝ) ≤ (11 / 10) ^ j := one_le_pow₀ (by norm_num)
  have h2 : ‖(1 - s) ^ j‖ ≤ (11 / 10) ^ j := by
    rw [norm_pow]; exact pow_le_pow_left₀ (norm_nonneg _) (norm_one_sub_le hs) j
  calc ‖Mt A B j s‖ ≤ ‖A‖ + ‖(1 - s) ^ j‖ * ‖B‖ := by
        unfold Mt; refine (norm_add_le _ _).trans ?_
        rw [norm_neg]; gcongr; exact norm_smul_le _ _
    _ ≤ ‖A‖ * (11 / 10) ^ j + (11 / 10) ^ j * ‖B‖ := by
        gcongr
        · nlinarith [norm_nonneg A]
    _ = (‖A‖ + ‖B‖) * (11 / 10) ^ j := by ring

end QOU.KZ.KZEdge
