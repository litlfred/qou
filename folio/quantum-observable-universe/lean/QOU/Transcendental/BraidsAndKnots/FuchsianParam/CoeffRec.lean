import QOU.Transcendental.BraidsAndKnots.FuchsianParam.IndInvIndicial

/-!
# `FuchsianParam`, step 3 of 18: `coeff_rec`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 coeff_rec
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Inverse
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R)

/-- The recursion for the coefficients through the continuous inverse. -/
theorem coeff_rec (k : ℕ) (hk : 0 < k) (s : ℂ) :
    coeff E hE M k s = indInv E hE k hk (∑ j ∈ range k, M (k - j) s * coeff E hE M j s) := by
  have h := indicial_formalSol (Mx E M s) (by simpa [Mx] using hE) k hk
  simp only [Mx_zero] at h
  have hs : ∑ j ∈ range k, Mx E M s (k - j) * formalSol (Mx E M s) (by simpa [Mx] using hE) j
      = ∑ j ∈ range k, M (k - j) s * coeff E hE M j s := by
    refine sum_congr rfl fun j hj => ?_
    rw [Mx_of_pos E M s (by have := mem_range.1 hj; omega)]; rfl
  rw [hs] at h
  rw [← h]
  exact (indInv_indicial E hE k hk _).symm

end Inverse
end QOU.KZ.FuchsianParam
