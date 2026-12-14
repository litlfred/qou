import QOU.Transcendental.QCalculus.PhiBProd.NumFactorShiftDown

/-!
# `PhiBProd`, step 3 of 22: `numFactor_shift_up`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 numFactor_shift_up
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

lemma numFactor_shift_up (b z : ℂ) (k : ℕ) :
    numFactor b (z + I * (b / 2)) k = numEven b z (k + 1) := by
  unfold numFactor numEven
  refine congrArg (fun E => 1 + Complex.exp E) ?_
  push_cast
  ring

end QOU.MathlibExt.PhiBProd
