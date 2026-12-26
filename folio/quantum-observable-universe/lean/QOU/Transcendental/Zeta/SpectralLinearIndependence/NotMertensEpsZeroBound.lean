import QOU.Transcendental.Zeta.SpectralLinearIndependence.ZetaZerosLIOrdinates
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
# `SpectralLinearIndependence`, step 3 of 5: `not_mertensEpsZeroBound`

Split from `QOU.Transcendental.Zeta.SpectralLinearIndependence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SpectralLinearIndependence.lean`, which holds step 1.

Archimedean step: T2 not_mertensEpsZeroBound
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

theorem not_mertensEpsZeroBound [InghamLI] (h : ZetaZerosLI) : ¬ MertensEpsZeroBound :=
  InghamLI.not_epsZero h

end QOU.Transcendental.Zeta.SpectralLinearIndependence
