import QOU.Transcendental.QCalculus.PhiBProd.TprodEqZeroMulSucc

/-!
# `PhiBProd`, step 2 of 22: `numFactor_shift_down`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 numFactor_shift_down
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm

/-! ## Factor shift identities (pure exponent algebra) -/

variable {b z : ℂ}

lemma numFactor_shift_down (b z : ℂ) (k : ℕ) :
    numFactor b (z - I * (b / 2)) k = numEven b z k := by
  unfold numFactor numEven
  exact congrArg (fun E => 1 + Complex.exp E) (by ring)

end QOU.MathlibExt.PhiBProd
