/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Confinement.FigureEightVolumeBridge
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

/-!
# Explicit Clausen Spelling of `FigureEightVolumeBridge` (`ℝ` Companion)

Spells out `vol_eq_VOL_4_1_of_realises` explicitly in terms of `2 * Cl₂(π / 3)` behind
`QOU/Transcendental/` (`epic qou-dk7p`).

Archimedean step: T3 vol_eq_two_clausen_of_realises (the cited volume of the two regular
ideal tetrahedra, `Vol = Σ D(zᵢ)` with `D(e^{iπ/3}) = Cl₂(π/3)`; bean `qou-tnz6`).

-- Ref: [thurston1978] Ch. 4
-- Ref: [milnor1982]
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.Encounter.FigureEightVolumeBridge

open Real QOU.MathlibExt QOU.Knot.FigureEightTri

variable {M : Type*} [HyperbolicVolumeBridge M]

/-- Two regular ideal tetrahedra, each contributing `Cl₂(π/3)`. -/
theorem vol_eq_two_clausen_of_realises (m : M)
    (h : HyperbolicVolumeBridge.Realises figureEightTriangulation m) :
    HyperbolicVolumeBridge.vol m = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) :=
  vol_eq_VOL_4_1_of_realises m h

end QOU.Encounter.FigureEightVolumeBridge
