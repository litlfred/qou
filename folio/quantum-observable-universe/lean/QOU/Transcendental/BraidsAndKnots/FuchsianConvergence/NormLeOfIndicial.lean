import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence

/-!
# `FuchsianConvergence`, step 2 of 6: `norm_le_of_indicial`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_le_of_indicial
-/

namespace QOU.KZ.FuchsianConvergence

open Finset QOU.KZ.FuchsianFormal

variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R]

/-- **Uniform injectivity of the indicial operator for large `k`.** -/
theorem norm_le_of_indicial (A X : R) (k : ℕ) (hk : 4 * ‖A‖ ≤ k) :
    (k : ℝ) * ‖X‖ ≤ 2 * ‖indicial A k X‖ := by
  have h1 : ‖(k : R) * X‖ = k * ‖X‖ := by
    rw [natCast_mul_eq_smul, norm_smul, Real.norm_natCast]
  have h2 : ‖(k : R) * X‖ ≤ ‖indicial A k X‖ + ‖ad A X‖ := by
    unfold indicial
    calc ‖(k : R) * X‖ = ‖((k : R) * X - ad A X) + ad A X‖ := by rw [sub_add_cancel]
      _ ≤ _ := norm_add_le _ _
  have h3 := norm_ad_le A X
  have hX := norm_nonneg X
  nlinarith

end QOU.KZ.FuchsianConvergence
