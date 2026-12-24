import QOU.Transcendental.HyperbolicVolume.Straightening.LiftHRayPt

set_option autoImplicit false

/-!
# Straightening of singular simplices: `rayPt_hyp`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `rayPt_hyp`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem rayPt_hyp (p : H3) : rayPt (hypVec p) (causal_hyp p) (by rw [Q_hyp]; exact one_pos) = p := by
  have h := liftH_rayPt (hypVec p) (causal_hyp p) (by rw [Q_hyp]; exact one_pos)
  have h2 : liftH (rayPt (hypVec p) (causal_hyp p) (by rw [Q_hyp]; exact one_pos))
      = ((hypVec p).2.2⁻¹ * p.t⁻¹) • liftH p := by rw [h, ← smul_smul]; rfl
  exact eq_of_liftH_ray h2 (one_smul ℝ _).symm

end QOU.HyperbolicVolume
