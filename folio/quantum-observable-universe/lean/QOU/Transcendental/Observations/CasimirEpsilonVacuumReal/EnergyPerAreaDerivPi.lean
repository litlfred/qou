import QOU.Transcendental.Observations.CasimirEpsilonVacuumReal
import QOU.Observations.CasimirModeCountFunctor
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# `CasimirEpsilonVacuumReal`, step 2 of 3: `energyPerArea_deriv_pi`

Split from `QOU.Transcendental.Observations.CasimirEpsilonVacuumReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energyPerArea_deriv_pi
-/

set_option autoImplicit false


namespace QOU.AppendixSurreals


/-- Archimedean specialization of `energyPerArea_deriv` at `p = Real.pi`. -/
theorem energyPerArea_deriv_pi
    [VacuumEpsilon] [CasimirEpsilonVacuum Real.pi]
    (d : ℝ) (hd : 0 < d) :
    deriv (CasimirEpsilonVacuum.energyPerArea (p := Real.pi)) d =
      Real.pi ^ 2 / (240 * d ^ 4) :=
  energyPerArea_deriv Real.pi d hd


end QOU.AppendixSurreals
