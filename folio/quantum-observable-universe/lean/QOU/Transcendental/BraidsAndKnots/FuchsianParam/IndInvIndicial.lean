import QOU.Transcendental.BraidsAndKnots.FuchsianParam.HparZero

/-!
# `FuchsianParam`, step 2 of 18: `indInv_indicial`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 indInv_indicial
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Inverse

theorem indInv_indicial (E : R) (hE : NonResonant E) (k : ℕ) (hk : 0 < k) (X : R) :
    indInv E hE k hk (indicial E k X) = X := by
  rw [← indicialCLM_apply]
  exact (ContinuousLinearEquiv.ofBijective (indicialCLM E k) _ _).symm_apply_apply X

end Inverse
end QOU.KZ.FuchsianParam
