import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.InvComboEq

/-!
# `ComplexDilogarithmInversion`, step 6 of 11: `log_neg_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_neg_ofReal
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-! ## The value on the cut itself, from `re_inversion_identity` -/

/-- `Complex.log` of a negative real, in the form the real part needs. -/
theorem log_neg_ofReal {x : ℝ} (hx : 0 < x) :
    Complex.log (-((x : ℝ) : ℂ)) = ((Real.log x : ℝ) : ℂ) + Real.pi * Complex.I := by
  have hneg : (-((x : ℝ) : ℂ)) = ((-x : ℝ) : ℂ) := by push_cast; ring
  have hnorm : ‖((-x : ℝ) : ℂ)‖ = x := by
    rw [Complex.norm_real, Real.norm_eq_abs,
      abs_of_neg (by linarith : (-x : ℝ) < 0), neg_neg]
  rw [Complex.log, hneg, Complex.arg_ofReal_of_neg (by linarith), hnorm]

end QOU.MathlibExt
