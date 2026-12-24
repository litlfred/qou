import QOU.Transcendental.MassTheory.ReebLinkingCWFReal.SqSqrtOneAddSq

/-!
# `ReebLinkingCWFReal`, step 2 of 5: `ellDirect_sq_add_ell_sq`

Split from `QOU.Transcendental.MassTheory.ReebLinkingCWFReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ReebLinkingCWFReal.lean`.

Archimedean step: T1 ellDirect_sq_add_ell_sq
-/

namespace QOU.MassTheory.ReebLinkingCWF

theorem ellDirect_sq_add_ell_sq (z : ℝ) : ellDirect z ^ 2 + ell z ^ 2 = 1 :=
  ellDirectOf_sq_add_ellOf_sq (isUnit_of_sq_eq (add_pos_of_pos_of_nonneg one_pos (sq_nonneg z)).ne'.isUnit (sq_sqrt_one_add_sq z)) (sq_sqrt_one_add_sq z)

end QOU.MassTheory.ReebLinkingCWF
