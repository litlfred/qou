import QOU.Transcendental.MassTheory.HyperbolicVolumeFubini.SplitEquivSymmApplyOne

/-!
# `HyperbolicVolumeFubini`, step 3 of 9: `splitEquiv_symm_apply_two`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeFubini` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicVolumeFubini.lean`.

Archimedean step: T1 splitEquiv_symm_apply_two
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

@[simp] theorem splitEquiv_symm_apply_two (z : ℝ) (w : ℝ × ℝ) :
    splitEquiv.symm (z, w) 2 = z := rfl

end QOU.Archimedean.HyperbolicVolume
