/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousSchlafli
import QOU.Transcendental.MathlibExt.SchlafliBessel.RayLenPos
import QOU.Transcendental.MathlibExt.SchlafliBessel.ReSinhRayLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh
import QOU.Transcendental.MathlibExt.SchlafliBessel.SqrtThreeMulRayLen

/-!
# `norm_schlafli_ray_le`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral on the bent contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_schlafli_ray_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

/-- The norm of the integrand on the ray. -/
theorem norm_schlafli_ray_le {r ν x u : ℝ} (hr : 0 ≤ r) (hx : 0 ≤ x) (hu : 0 ≤ u)
    (hu' : u ≤ rayLen) :
    ‖schlafli r ν (x + u * rayDir)‖ ≤ Real.exp (-(ν * x - r * Real.sinh x)) *
      Real.exp ((r * Real.cosh x - ν) * (u / 2) - r * u ^ 3 / 80) := by
  have h1 : √3 * (u / 2) ≤ Real.pi := by
    rw [← sqrt_three_mul_rayLen]
    exact mul_le_mul_of_nonneg_left (by linarith) (Real.sqrt_nonneg 3)
  have h2 := mul_le_mul_of_nonneg_left (re_sinh_ray_le hx hu h1) hr
  rw [schlafli, Complex.norm_exp, ← Real.exp_add, Real.exp_le_exp, Complex.sub_re,
    Complex.re_ofReal_mul, Complex.re_ofReal_mul]
  have h3 : (x + u * rayDir : ℂ).re = x + u / 2 := by simp [rayDir]; ring
  rw [h3]
  linarith

end MathlibExt.BesselAiry
