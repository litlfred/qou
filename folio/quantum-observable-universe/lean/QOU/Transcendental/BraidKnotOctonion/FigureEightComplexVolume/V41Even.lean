import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.V41ZeroIm

/-!
# `FigureEightComplexVolume`, step 4 of 13: `V₄₁_even`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module
carries one archimedean statement (strangler lane, per-theorem audit). The overview is in the
root file, which holds the definitions. Names and namespaces are unchanged.
-/

namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real

/-- **Neumann–Zagier evenness.** `𝔙₄₁(−u) = 𝔙₄₁(u)` — the deformed complex
    volume is even in the meridian deformation (NZ: the longitude `v(u)` is odd,
    so the potential is even; `QOU.Knot.NeumannZagierParity`). -/
theorem V₄₁_even (u : ℂ) : V₄₁ (-u) = V₄₁ u := by
  simp [V₄₁, pow_two]

end QOU.Knot.FigureEightComplexVolume
