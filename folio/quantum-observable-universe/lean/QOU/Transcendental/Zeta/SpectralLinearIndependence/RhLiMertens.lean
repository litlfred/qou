import QOU.Core.SpectralLISimple
import QOU.Core.SpectralLIGeneric
import MathlibExt.PrimePowerIndependence
import MathlibExt.MertensEpsZero
import QOU.Transcendental.Zeta.MertensForm
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Localization.Module
import QOU.Transcendental.Zeta.SpectralLinearIndependence.LogPrimeLinearIndependent
import QOU.Transcendental.Zeta.SpectralLinearIndependence.ZetaZerosLIOrdinates
import QOU.Transcendental.Zeta.SpectralLinearIndependence.NotMertensEpsZeroBound

/-!
# `rh_li_mertens`

One link of `QOU.Transcendental.Zeta.SpectralLinearIndependence`:
Linear independence on both sides of the explicit formula.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
