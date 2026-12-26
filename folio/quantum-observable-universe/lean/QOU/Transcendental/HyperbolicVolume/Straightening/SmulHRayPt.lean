import QOU.Transcendental.HyperbolicVolume.Straightening.RayPtHyp

set_option autoImplicit false

/-!
# Straightening of singular simplices: `smulH_rayPt`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Straightening`.

Archimedean step: T3 `smulH_rayPt`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped NNReal

namespace QOU.HyperbolicVolume

theorem smulH_rayPt (g : SL2) (Y : ℝ × ℂ × ℝ) (hY : Causal Y) (hQ : 0 < Q Y) :
    smulH g (rayPt Y hY hQ) = rayPt (hermAct (ent g) Y) (causal_hermAct g hY)
      (by rw [Q_hermAct_SL]; exact hQ) := by
  obtain ⟨r, -, h⟩ := liftH_smulH g (rayPt Y hY hQ)
  rw [liftH_rayPt, hermAct_smul, smul_smul] at h
  exact eq_of_liftH_ray h (liftH_rayPt _ _ _)

end QOU.HyperbolicVolume
