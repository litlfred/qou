import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.VolBall

/-!
# The volume of hyperbolic space is not zero

Archimedean step: T3 vol_ne_zero
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open MeasureTheory QOU.FluidDynamics

/-- **Hyperbolic space has positive volume.** -/
theorem vol_ne_zero : H3.vol ≠ 0 := fun e => by
  have h3 := H3.vol_ball basePt one_pos
  rw [e, Measure.coe_zero, Pi.zero_apply, eq_comm, ENNReal.ofReal_eq_zero] at h3
  have h4 := Real.self_lt_sinh_iff.2 one_pos
  have h5 := Real.one_lt_cosh.2 one_ne_zero
  have h6 : 0 < Real.sinh 1 * Real.cosh 1 - 1 := by nlinarith
  exact h3.not_gt (mul_pos (mul_pos two_pos Real.pi_pos) h6)

end QOU.HyperbolicVolume
