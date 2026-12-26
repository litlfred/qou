/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.CosRayLe
import QOU.Transcendental.MathlibExt.SchlafliBessel.CoshMulLeOne
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `sinh_mul_cos_le`

Part of the proof of Johansson's Lemma 3.9: sinh on the ray of angle π/3. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `sinh_mul_cos_le`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry



theorem sinh_mul_cos_le {a : ℝ} (ha : 0 ≤ a) (ha' : √3 * a ≤ Real.pi) :
    Real.sinh a * Real.cos (√3 * a) ≤ a - a ^ 3 / 10 := by
  have hc := cos_ray_le ha ha'
  have h0 : 0 ≤ Real.sinh a := Real.sinh_nonneg_iff.2 ha
  have h1 := mul_le_mul_of_nonneg_left hc h0
  have ha3 : 0 ≤ a ^ 3 := by positivity
  rcases le_total (1 - 3 / 5 * a ^ 2) 0 with h | h
  · have h2 := Real.self_le_sinh_iff.2 ha
    nlinarith [mul_le_mul_of_nonpos_right h2 h]
  · have h2 : a ^ 2 ≤ 2 := by linarith
    have h3 := cosh_mul_le_one ha
    have h4 : 1 ≤ Real.cosh a := Real.one_le_cosh a
    have h5 := mul_le_mul_of_nonneg_right (sinh_le_mul_cosh ha) h
    -- `cosh a (1 - 3a²/5) = cosh a (1 - a²/2) - cosh a a²/10 ≤ 1 - a²/10`
    have h6 : Real.cosh a * (1 - 3 / 5 * a ^ 2) ≤ 1 - a ^ 2 / 10 := by nlinarith [sq_nonneg a]
    nlinarith [mul_le_mul_of_nonneg_left h6 ha]

end MathlibExt.BesselAiry
