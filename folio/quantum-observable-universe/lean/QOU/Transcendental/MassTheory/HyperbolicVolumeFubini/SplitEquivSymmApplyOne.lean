import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.SplitEquivSymmApplyZero

/-!
# `HyperbolicVolumeFubini`, step 2 of 9: `splitEquiv_symm_apply_one`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T1 splitEquiv_symm_apply_one
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

@[simp] theorem splitEquiv_symm_apply_one (z : ℝ) (w : ℝ × ℝ) :
    splitEquiv.symm (z, w) 1 = w.2 := rfl

end QOU.Archimedean.HyperbolicVolume
