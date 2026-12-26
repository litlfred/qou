import QOU.Transcendental.MassTheory.ReebLinkingCWFReal.EllDirectSqAddEllSq
import QOU.Transcendental.MassTheory.ReebLinkingCWFReal.SqSqrtOneAddSq

/-!
# `ReebLinkingCWFReal`, step 3 of 5: `ell_sq_normalization`

Split from `QOU.Transcendental.MassTheory.ReebLinkingCWFReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ReebLinkingCWFReal.lean`.

Archimedean step: T1 ell_sq_normalization
-/

namespace QOU.MassTheory.ReebLinkingCWF

theorem ell_sq_normalization (z : ℝ) : ell z ^ 2 * (1 + z ^ 2) = z ^ 2 :=
  ellOf_sq_normalization (isUnit_of_sq_eq (add_pos_of_pos_of_nonneg one_pos (sq_nonneg z)).ne'.isUnit (sq_sqrt_one_add_sq z)) (sq_sqrt_one_add_sq z)

end QOU.MassTheory.ReebLinkingCWF
