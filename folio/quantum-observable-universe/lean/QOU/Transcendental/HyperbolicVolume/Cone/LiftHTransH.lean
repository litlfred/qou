import QOU.Transcendental.HyperbolicVolume.Cone.VolImageTransH

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `liftH_transH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `liftH_transH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The linear action of the translation by `b` on the vectors `(a, w, c)`. -/
noncomputable def transL (b : ℂ) : (ℝ × ℂ × ℝ) →ₗ[ℝ] (ℝ × ℂ × ℝ) where
  toFun x := (x.1 + 2 * ((starRingEnd ℂ) b * x.2.1).re + ‖b‖ ^ 2 * x.2.2, x.2.1 + x.2.2 • b, x.2.2)
  map_add' x y := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [mul_add, add_smul] <;> ring
  map_smul' r x := by
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [smul_add, mul_smul] <;> ring

theorem liftH_transH (b : ℂ) (p : H3) : liftH (transH b p) = transL b (liftH p) := by
  simp only [liftH, transH, transL, LinearMap.coe_mk, AddHom.coe_mk, one_smul, mul_one]
  refine Prod.ext ?_ rfl
  show ‖p.z + b‖ ^ 2 + p.t ^ 2 = _
  simp only [sq_norm_eq, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.conj_re,
    Complex.conj_im]
  ring

end QOU.HyperbolicVolume
