import QOU.Transcendental.QCalculus.PhiBProd.NumFactorShiftBinvInvariant

/-!
# `PhiBProd`, step 7 of 22: `denFactor_shift_down`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 denFactor_shift_down
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

lemma denFactor_shift_down (hb0 : b ≠ 0) (z : ℂ) (k : ℕ) :
    denFactor b (z - I / (2 * b)) k = denEven b z (k + 1) := by
  unfold denFactor denEven
  refine congrArg (fun E => 1 + Complex.exp E) ?_
  push_cast
  field_simp
  ring

end QOU.MathlibExt.PhiBProd
