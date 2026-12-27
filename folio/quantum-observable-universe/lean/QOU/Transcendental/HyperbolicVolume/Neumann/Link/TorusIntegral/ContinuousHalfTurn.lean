import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Winding
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusResidue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# `continuous_halfTurn`

Archimedean step: T1 continuous_halfTurn
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Function
open QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The point `e^{iθ/2}`. -/
noncomputable def halfTurn (θ : ℝ) : ℂ := Complex.exp ((θ / 2 : ℝ) * Complex.I)

theorem continuous_halfTurn : Continuous halfTurn := by unfold halfTurn; fun_prop

end QOU.HyperbolicVolume.Neumann
