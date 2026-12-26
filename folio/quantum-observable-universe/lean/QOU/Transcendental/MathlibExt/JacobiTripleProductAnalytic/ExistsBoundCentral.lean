import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic.QBinomEq

/-!
# `JacobiTripleProductAnalytic`, step 3 of 6: `exists_bound_central`

One archimedean step per module; the overview is in `JacobiTripleProductAnalytic.lean`.

Archimedean step: T2 exists_bound_central
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProductAnalytic

open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

theorem exists_bound_central (hq : ‖q‖ < 1) : ∃ C : ℝ, ∀ N k, ‖central q N k‖ ≤ C := by
  have h1 := tendsto_qPochDiag hq
  have h2 := h1.inv₀ (pochInf_ne_zero hq hq)
  obtain ⟨A, hA⟩ := h1.norm.bddAbove_range
  obtain ⟨B, hB⟩ := h2.norm.bddAbove_range
  have hA' : ∀ n, ‖qPochDiag q n‖ ≤ A := fun n => hA ⟨n, rfl⟩
  have hB' : ∀ n, ‖(qPochDiag q n)⁻¹‖ ≤ B := fun n => hB ⟨n, rfl⟩
  have hA0 : 0 ≤ A := (norm_nonneg _).trans (hA' 0)
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hB' 0)
  refine ⟨A * B * B, fun N k => ?_⟩
  unfold central
  split_ifs with h
  · rw [qBinom_eq hq (by omega), norm_mul, norm_mul]
    exact mul_le_mul (mul_le_mul (hA' _) (hB' _) (norm_nonneg _) hA0) (hB' _) (norm_nonneg _)
      (mul_nonneg hA0 hB0)
  · simpa using mul_nonneg (mul_nonneg hA0 hB0) hB0

end MathlibExt.JacobiTripleProductAnalytic
