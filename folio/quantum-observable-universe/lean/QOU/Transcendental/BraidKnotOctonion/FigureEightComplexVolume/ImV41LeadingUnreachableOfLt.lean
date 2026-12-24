import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.ImV41LeCuspModulusReSq

/-!
# `FigureEightComplexVolume`, step 13 of 13: `imV₄₁_leading_unreachable_of_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **Leading-order unreachability.** If a target `S` exceeds the `Re`-capped
    leading bound `κ·r²`, then NO `u` with real part `r` realizes it at leading
    order: `(V₄₁ u).im = S` is impossible. Instantiated at `r = ln q₀`,
    `S = S_μ`: the muon leak (`= 2.054 × κ(ln q₀)²`) is unreachable for any real
    spin — the magnitude sub-obstruction, orthogonal to the (spin-driven) sign
    flip. -/
theorem imV₄₁_leading_unreachable_of_lt {r S : ℝ} (hlt : cuspModulus * r ^ 2 < S)
    (u : ℂ) (hu : u.re = r) : (V₄₁ u).im ≠ S := by
  intro heq
  have hbound := imV₄₁_le_cuspModulus_reSq u
  rw [heq, hu] at hbound
  exact absurd hbound (not_le.mpr hlt)

end QOU.Knot.FigureEightComplexVolume
