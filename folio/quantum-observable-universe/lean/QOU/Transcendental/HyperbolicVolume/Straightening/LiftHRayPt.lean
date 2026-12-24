import QOU.Transcendental.HyperbolicVolume.Straightening.HypSmulH

set_option autoImplicit false

/-!
# Straightening of singular simplices: `liftH_rayPt`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `liftH_rayPt`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

/-- The point on the ray of a future timelike vector (`Q > 0`, `c > 0`), as a total map. -/
noncomputable def rayPt (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) : H3 :=
  ptOf Y hQ (pos_of_Q_pos hY hQ).2

theorem liftH_rayPt (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) :
    liftH (rayPt Y hY hQ) = (Y.2.2)⁻¹ • Y := liftH_ptOf _ _ _

end QOU.HyperbolicVolume
