import QOU.Transcendental.QCalculus.ComplexRogersDilog.ClogCubeMul

/-!
# `ComplexRogersDilog`, step 13 of 18: `arg_ne_pi_of_im_ne_zero`

Split from `QOU.Transcendental.QCalculus.ComplexRogersDilog` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexRogersDilog.lean`.

Archimedean step: T1 arg_ne_pi_of_im_ne_zero
-/

namespace QOU.MathlibExt
open Complex

/-! ## Infrastructure: off-the-real-axis logarithms, and argument bounds

Every remaining evaluation in the 5₂ chain has the same two needs — move `log(−z)`
to `log z`, and bound an argument crudely enough to pin a branch integer. Both
are Mathlib-gap-shaped, so they live here rather than in the 5₂ modules. -/

/-- `arg z ≠ π` as soon as `z` is off the real axis. -/
theorem arg_ne_pi_of_im_ne_zero {z : ℂ} (h : z.im ≠ 0) : z.arg ≠ Real.pi := by
  intro hc
  exact h (Complex.arg_eq_pi_iff.mp hc).2

end QOU.MathlibExt
