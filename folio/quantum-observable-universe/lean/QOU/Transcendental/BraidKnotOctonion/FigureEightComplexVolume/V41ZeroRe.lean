import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.V41Zero

/-!
# `FigureEightComplexVolume`, step 2 of 13: `V₄₁_zero_re`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **Complete-structure value on the Vol axis (EXACT).** `Re 𝔙₄₁(0) = 2·Cl₂(π/3)`
    — the figure-eight hyperbolic volume, with `Im 𝔙₄₁(0) = 0` (CS = 0,
    amphichiral). No residual: `a₂` purely imaginary makes the u=0 real part
    exactly the complete-structure volume. -/
theorem V₄₁_zero_re : (V₄₁ 0).re = 2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := by
  rw [V₄₁_zero]
  simp only [Complex.ofReal_re]
  rfl

end QOU.Knot.FigureEightComplexVolume
