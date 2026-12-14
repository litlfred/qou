import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogNegOfImNeg

/-!
# `ComplexRogersDilog`, step 16 of 18: `arg_nonneg_of_im_nonneg`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 arg_nonneg_of_im_nonneg
-/

namespace QOU.MathlibExt
open Complex

/-- `0 ≤ arg z` from `0 ≤ Im z`. Named for readability at the use sites, where
the whole point is that the bound needed is a crude sign condition. -/
theorem arg_nonneg_of_im_nonneg {z : ℂ} (h : 0 ≤ z.im) : 0 ≤ z.arg :=
  Complex.arg_nonneg_iff.mpr h

end QOU.MathlibExt
