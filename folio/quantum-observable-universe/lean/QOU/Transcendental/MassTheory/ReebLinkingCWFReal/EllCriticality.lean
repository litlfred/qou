import QOU.Transcendental.MassTheory.ReebLinkingCWFReal.EllSqNormalization
import QOU.Transcendental.MassTheory.ReebLinkingCWFReal.SqSqrtOneAddSq

/-!
# `ReebLinkingCWFReal`, step 4 of 5: `ell_criticality`

Split from `QOU.Transcendental.MassTheory.ReebLinkingCWFReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ReebLinkingCWFReal.lean`.

Archimedean step: T1 ell_criticality
-/

namespace QOU.MassTheory.ReebLinkingCWF

theorem ell_criticality (w : ℝ) (hw : w ≠ 0) :
    ell (1 / w) ^ 2 * (1 + w ^ 2) = 1 :=
  ellOf_criticality (isUnit_of_sq_eq (add_pos_of_pos_of_nonneg one_pos (sq_nonneg (1 / w))).ne'.isUnit (sq_sqrt_one_add_sq (1 / w))) (one_div_mul_cancel hw)
    (sq_sqrt_one_add_sq (1 / w))

end QOU.MassTheory.ReebLinkingCWF
