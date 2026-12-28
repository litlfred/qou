import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.CountDegree
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.GnomonDet
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegrableSupport
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialPrimitive

/-!
# `radialFactor_quat`

The radial factor is even.

Archimedean step: T1 radialFactor_quat
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The radial factor is even. -/
theorem radialFactor_quat {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) {g g' : SL2C} (h : SameFrame g g') :
    radialFactor ψ (quat g 0) = radialFactor ψ (quat g' 0) := by
  have hPe : ∀ t, radialFactor ψ (-t) = radialFactor ψ t := fun t => by
    have h1 : deriv ψ (-t) = deriv ψ t := by
      have h2 := deriv_comp_neg ψ t
      rw [show (fun x => ψ (-x)) = fun x => -ψ x from funext hodd, deriv.fun_neg] at h2
      linarith
    rw [radialFactor, radialFactor, h1, hodd]; ring
  rcases h.quat with e | e
  · rw [e]
  · rw [e]; exact hPe _

end QOU.HyperbolicVolume.Neumann
