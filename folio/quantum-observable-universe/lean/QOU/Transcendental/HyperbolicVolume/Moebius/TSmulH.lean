import QOU.Transcendental.HyperbolicVolume.Moebius.CoshDistEqBf

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `t_smulH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `t_smulH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem t_smulH (g : SL2) (p : H3) {r : ℝ} (hr : 0 < r)
    (h : liftH (smulH g p) = r • hermAct (ent g) (liftH p)) : (smulH g p).t = r * p.t := by
  have := congrArg Q h
  rw [Q_liftH, Q_smul, Q_hermAct_SL, Q_liftH, ← mul_pow] at this
  have h1 := (smulH g p).pos; have h2 := p.pos
  exact (sq_eq_sq₀ h1.le (by positivity)).1 this

end QOU.HyperbolicVolume
