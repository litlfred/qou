import QOU.Transcendental.Zeta.SpectralLinearIndependence
import QOU.Core.SpectralLISimple
import QOU.Core.SpectralLIGeneric
import MathlibExt.PrimePowerIndependence
import MathlibExt.MertensEpsZero
import QOU.Transcendental.Zeta.MertensForm
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Localization.Module

/-!
# `SpectralLinearIndependence`, step 2 of 5: `GrandSimplicity.zetaZerosLI_ordinates`

Split from `QOU.Transcendental.Zeta.SpectralLinearIndependence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SpectralLinearIndependence.lean`, which holds step 1.

Archimedean step: T2 GrandSimplicity.zetaZerosLI_ordinates
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- Grand simplicity contains the linear part of LI for `ζ`. -/
theorem GrandSimplicity.zetaZerosLI_ordinates (h : GrandSimplicity) :
    LinearIndependent ℚ (fun γ : zetaOrdinates => (γ : ℝ)) := by
  have := h.comp zetaOrdinateEmbed (fun a b hab => by
    have := congrArg PrimitiveOrdinate.γ hab
    exact Subtype.ext this)
  exact this

end QOU.Transcendental.Zeta.SpectralLinearIndependence
