import QOU.Transcendental.HyperbolicVolume.Moebius.ImageSmulHGeodSimplex

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `cosh_dist_eq_Bf`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `cosh_dist_eq_Bf`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### `SL₂(ℂ)` acts by isometries -/

/-- `cosh d(p, q) = ⟨p, q⟩ / (t_p t_q)`, the Lorentz pairing of the lifts. -/
theorem cosh_dist_eq_Bf (p q : H3) :
    Real.cosh (dist p q) = Bf (liftH p) (liftH q) / (p.t * q.t) := by
  rw [H3.cosh_dist]
  have hp := p.pos; have hq := q.pos
  simp only [Bf, liftH, mul_one, sq_norm_eq, sub_re, sub_im]
  field_simp; ring

end QOU.HyperbolicVolume
