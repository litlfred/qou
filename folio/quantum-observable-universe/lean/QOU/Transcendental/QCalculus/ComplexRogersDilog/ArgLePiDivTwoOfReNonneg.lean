import QOU.Transcendental.QCalculus.ComplexRogersDilog.ArgNonnegOfImNonneg

/-!
# `ComplexRogersDilog`, step 17 of 18: `arg_le_pi_div_two_of_re_nonneg`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T3 arg_le_pi_div_two_of_re_nonneg
-/

namespace QOU.MathlibExt
open Complex

/-- `arg z ≤ π/2` from `0 ≤ Re z`. -/
theorem arg_le_pi_div_two_of_re_nonneg {z : ℂ} (h : 0 ≤ z.re) : z.arg ≤ Real.pi / 2 :=
  Complex.arg_le_pi_div_two_iff.mpr (Or.inl h)

end QOU.MathlibExt
