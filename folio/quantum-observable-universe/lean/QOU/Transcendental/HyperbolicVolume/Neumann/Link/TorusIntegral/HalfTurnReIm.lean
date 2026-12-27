import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Winding
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusResidue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TorusIntegral.ContinuousHalfTurn

/-!
# `halfTurn_re_im`

Archimedean step: T1 halfTurn_re_im
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Function
open QOU.Core.SlTwoForm QOU.Core.SphereForm

theorem halfTurn_re_im (θ : ℝ) : (halfTurn θ).re = Real.cos (θ / 2) ∧ (halfTurn θ).im = Real.sin (θ / 2) :=
  ⟨Complex.exp_ofReal_mul_I_re _, Complex.exp_ofReal_mul_I_im _⟩

end QOU.HyperbolicVolume.Neumann
