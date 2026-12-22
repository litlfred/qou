/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.CoshMulCosLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.ReSinhRay
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhMulCosLe

/-!
# `re_sinh_ray_le`

Part of the proof of Johansson's Lemma 3.9: sinh on the ray of angle π/3. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `re_sinh_ray_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry



/-- The cubic descent of `Re sinh` along the ray of angle `π/3`. -/
theorem re_sinh_ray_le {x u : ℝ} (hx : 0 ≤ x) (hu : 0 ≤ u) (hu' : √3 * (u / 2) ≤ Real.pi) :
    (Complex.sinh (x + u * rayDir)).re ≤ Real.sinh x + Real.cosh x * (u / 2) - u ^ 3 / 80 := by
  have h2 : 0 ≤ u / 2 := by linarith
  have h3 := mul_le_mul_of_nonneg_left (cosh_mul_cos_le h2 hu') (Real.sinh_nonneg_iff.2 hx)
  have h4 := mul_le_mul_of_nonneg_left (sinh_mul_cos_le h2 hu') (Real.cosh_pos x).le
  have h5 : 0 ≤ (Real.cosh x - 1) * u ^ 3 :=
    mul_nonneg (by linarith [Real.one_le_cosh x]) (by positivity)
  rw [re_sinh_ray]
  nlinarith

end MathlibExt.BesselAiry
