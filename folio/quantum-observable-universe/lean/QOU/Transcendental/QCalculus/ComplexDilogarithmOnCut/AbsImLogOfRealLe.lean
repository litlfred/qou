import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ReLogOfReal

/-!
# `ComplexDilogarithmOnCut`, step 3 of 26: `abs_im_log_ofReal_le`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 abs_im_log_ofReal_le
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- And the imaginary part is bounded by `π`, uniformly — the half that is
integrable for trivial reasons. -/
theorem abs_im_log_ofReal_le (r : ℝ) :
    |(Complex.log ((r : ℝ) : ℂ)).im| ≤ Real.pi := by
  rw [Complex.log_im]
  exact Complex.abs_arg_le_pi _

/-! ## The crux: `log (1 − x·t)` is integrable across its own singularity -/

end QOU.MathlibExt
