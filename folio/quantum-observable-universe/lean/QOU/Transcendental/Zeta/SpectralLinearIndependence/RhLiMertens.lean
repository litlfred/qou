import QOU.Transcendental.Zeta.SpectralLinearIndependence.NotMertensEpsZeroBound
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
# `SpectralLinearIndependence`, step 4 of 5: `rh_li_mertens`

Split from `QOU.Transcendental.Zeta.SpectralLinearIndependence` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `SpectralLinearIndependence.lean`, which holds step 1.

Archimedean step: T2 rh_li_mertens
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- **Consistency of the two Mertens forms with LI.** Under Littlewood's and Ingham's cited
theorems, RH and LI together give the `ε`-form of the Mertens bound and the failure of the
`ε = 0` form. Neither hypothesis is claimed. -/
theorem rh_li_mertens [LittlewoodMertens] [InghamLI] (hRH : RiemannHypothesis)
    (hLI : ZetaZerosLI) : MertensSqrtBound ∧ ¬ MertensEpsZeroBound :=
  ⟨LittlewoodMertens.equiv.mp hRH, InghamLI.not_epsZero hLI⟩

end QOU.Transcendental.Zeta.SpectralLinearIndependence
