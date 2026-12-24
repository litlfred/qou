/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.EqOfVec

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `definite`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

/-- the form is definite on the vectors orthogonal to a point -/
theorem definite {W : Fin 4 → ℝ} {p : H3} (h1 : bil (1 / 2) W (coneVec p) = 0) (h2 : bil (1 / 2) W W = 0) : W = 0 := by
  have ht := p.pos
  have e1 : W 1 = 2 * (W 2 * p.z.re + W 3 * p.z.im) - W 0 * (p.z.re ^ 2 + p.z.im ^ 2 + p.t ^ 2) := by
    simp [bil, coneVec, halfRay, H3.coords, Complex.sq_norm, Complex.normSq_apply] at h1
    field_simp at h1
    linarith
  have e2 : (W 2 - W 0 * p.z.re) ^ 2 + (W 3 - W 0 * p.z.im) ^ 2 + (W 0 * p.t) ^ 2 = 0 := by
    rw [bil_self (by norm_num), form, e1] at h2; linear_combination -h2
  have a0 : W 0 * p.t = 0 := by nlinarith [sq_nonneg (W 2 - W 0 * p.z.re), sq_nonneg (W 3 - W 0 * p.z.im), sq_nonneg (W 0 * p.t)]
  have w0 : W 0 = 0 := (mul_eq_zero.1 a0).resolve_right ht.ne'
  rw [w0] at e1 e2
  have w2 : W 2 = 0 := by nlinarith [sq_nonneg (W 2), sq_nonneg (W 3)]
  have w3 : W 3 = 0 := by nlinarith [sq_nonneg (W 2), sq_nonneg (W 3)]
  rw [w2, w3] at e1
  funext i
  fin_cases i
  · exact w0
  · simpa using e1
  · exact w2
  · exact w3

end

end QOU.TaylorWoodward
