import QOU.Transcendental.HyperbolicVolume.Cone.LiftHTransH

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `liftB_map`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `liftB_map`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem liftB_map (b : ℂ) (v : Option ℂ) : liftB (v.map (· + b)) = transL b (liftB v) := by
  rcases v with _ | w
  · simp [liftB, transL]
  · simp only [liftB, Option.map_some, transL, LinearMap.coe_mk, AddHom.coe_mk, one_smul, mul_one]
    refine Prod.ext ?_ rfl
    show ‖w + b‖ ^ 2 = _
    simp only [sq_norm_eq, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.conj_re,
      Complex.conj_im]
    ring

end QOU.HyperbolicVolume
