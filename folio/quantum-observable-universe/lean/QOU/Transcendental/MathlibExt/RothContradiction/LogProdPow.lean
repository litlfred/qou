import QOU.Transcendental.MathlibExt.RothContradiction

/-!
# `RothContradiction`, step 2 of 6: `log_prod_pow`

Split from `QOU.Transcendental.MathlibExt.RothContradiction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_prod_pow
-/

namespace MvPolynomial

open Finset

variable {m : ℕ}

/-- `log ∏_h q_h^{r_h} = ∑_h r_h·log q_h` — the denominators' contribution, in the currency the
normalisation `r_h·log q_h ≈ L` is stated in. -/
theorem log_prod_pow (qd : Fin m → ℕ) (hq : ∀ h, qd h ≠ 0) (r : Fin m → ℕ) :
    Real.log (∏ h, (qd h : ℝ) ^ (r h)) = ∑ h, (r h : ℝ) * Real.log (qd h) := by
  rw [Real.log_prod]
  · exact Finset.sum_congr rfl (fun h _ => Real.log_pow _ _)
  · intro h _
    exact pow_ne_zero _ (Nat.cast_ne_zero.mpr (hq h))

end MvPolynomial
