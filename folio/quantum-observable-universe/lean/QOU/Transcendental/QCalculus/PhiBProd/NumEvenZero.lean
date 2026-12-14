import QOU.Transcendental.QCalculus.PhiBProd.NumFactorShiftUp

/-!
# `PhiBProd`, step 4 of 22: `numEven_zero`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 numEven_zero
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

lemma numEven_zero (b z : ℂ) :
    numEven b z 0 = 1 + Complex.exp (2 * (Real.pi : ℂ) * b * z) := by
  unfold numEven
  refine congrArg (fun E => 1 + Complex.exp E) ?_
  push_cast
  ring

end QOU.MathlibExt.PhiBProd
