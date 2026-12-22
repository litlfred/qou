import QOU.Transcendental.BraidsAndKnots.FuchsianParam

/-!
# `FuchsianParam`, step 1 of 18: `hpar_zero`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 hpar_zero
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Defs
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R)

omit [CompleteSpace R] in
theorem hpar_zero (s : ℂ) : hpar E hE M s 0 = 1 := by
  unfold hpar; rw [KZHalfMonodromy.cseries_zero, coeff_zero]

end Defs
end QOU.KZ.FuchsianParam
