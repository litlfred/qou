import QOU.Transcendental.QCalculus.PhiBProd.DenFactorShiftUp

/-!
# `PhiBProd`, step 9 of 22: `denEven_zero`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 denEven_zero
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

lemma denEven_zero (b z : ℂ) :
    denEven b z 0 = 1 + Complex.exp (2 * (Real.pi : ℂ) * z / b) := by
  unfold denEven
  refine congrArg (fun E => 1 + Complex.exp E) ?_
  push_cast
  ring

end QOU.MathlibExt.PhiBProd
