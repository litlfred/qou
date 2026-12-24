import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion

/-!
# `ComplexDilogarithmInversion`, step 2 of 11: `arg_nonpos_of_mem_slitPlane`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmInversion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 arg_nonpos_of_mem_slitPlane
-/

namespace QOU.MathlibExt

open Complex Filter Topology

/-! ## The one non-formal step: `log (1 − 1/w) + log (−w) = log (1 − w)` -/

/-- On the slit plane, `arg ≤ 0` is equivalent to `Im ≤ 0` — the `Im = 0` case
being carried by `Re > 0`. **Off** the slit plane it is false (`arg = π` at a
negative real, whose imaginary part is `0`), which is exactly why `invDomain`
cannot be widened. -/
theorem arg_nonpos_of_mem_slitPlane {z : ℂ} (hz : z ∈ Complex.slitPlane)
    (him : z.im ≤ 0) : z.arg ≤ 0 := by
  rcases lt_or_eq_of_le him with h | h
  · exact (Complex.arg_neg_iff.2 h).le
  · have hre : 0 < z.re := hz.resolve_right (by simp [h])
    exact le_of_eq (Complex.arg_eq_zero_iff.2 ⟨hre.le, h⟩)

end QOU.MathlibExt
