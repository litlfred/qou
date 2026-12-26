import QOU.Core.HyperbolicVolume.HoroForm
import QOU.Core.HyperbolicVolume.Coordinates
import QOU.Transcendental.HyperbolicVolume.Isometry.VolImageIsometry
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric
import QOU.Transcendental.HyperbolicVolume.Moebius.CoshDistEqBf

/-!
# Linear maps that preserve the Lorentz form act on `H³` and preserve volume: `Bf_liftH_pos`

A step of `Lorentz.lean`.

Archimedean step: T3 Bf_liftH_pos
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The form of two lifted points is positive. -/
theorem Bf_liftH_pos (p q : H3) : 0 < Bf (liftH p) (liftH q) := by
  have hp := p.pos
  have hq := q.pos
  simp only [Bf, liftH, Complex.sq_norm, Complex.normSq_apply]
  nlinarith [sq_nonneg (p.z.re - q.z.re), sq_nonneg (p.z.im - q.z.im), sq_nonneg p.t,
    sq_nonneg q.t, mul_pos hp hp, mul_pos hq hq]

end QOU.HyperbolicVolume
