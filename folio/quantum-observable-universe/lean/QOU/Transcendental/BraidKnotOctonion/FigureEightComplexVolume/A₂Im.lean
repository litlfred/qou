import QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume.A₂Re
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import BraidKnotOctonion.NeumannZagierParity
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# `FigureEightComplexVolume`, step 3 of 4: `a₂_im`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightComplexVolume` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 a₂_im
-/


namespace QOU.Knot.FigureEightComplexVolume

open QOU.Knot.FigureEightVolume
open scoped Real


@[simp] theorem a₂_im : a₂.im = cuspModulus := rfl

/-- **The figure-eight deformed complex volume, leading Neumann–Zagier form.**
    `𝔙₄₁(u) = Vol(4₁) + i·(√3/4)·u²`, `Vol(4₁) = 2·Cl₂(π/3)`. This concrete
    `ℂ → ℂ` realizes the abstract `SDeformedVolumeChannel.V` field. -/
noncomputable def V₄₁ (u : ℂ) : ℂ := (VOL_4_1 : ℂ) + a₂ * u ^ 2

/-- The classical (Vol-axis) potential of the leading form as a polynomial,
    `Φ₄₁ = Vol(4₁)·1 + κ·X²` — even, and hence with NO cubic (u³) rung by the
    proved `NeumannZagierParity.no_cubic_rung`. This ties the concrete `V₄₁` to
    the corpus parity prune. -/
noncomputable def nzPoly₄₁ : Polynomial ℝ :=
  Polynomial.C VOL_4_1 + Polynomial.C cuspModulus * Polynomial.X ^ 2


end QOU.Knot.FigureEightComplexVolume
