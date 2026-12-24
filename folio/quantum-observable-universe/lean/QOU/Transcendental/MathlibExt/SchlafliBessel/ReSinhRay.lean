/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh

/-!
# `re_sinh_ray`

Part of the proof of Johansson's Lemma 3.9: sinh on the ray of angle π/3. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `re_sinh_ray`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry



theorem re_sinh_ray (x u : ℝ) : (Complex.sinh (x + u * rayDir)).re =
    Real.sinh x * (Real.cosh (u / 2) * Real.cos (√3 * (u / 2))) +
      Real.cosh x * (Real.sinh (u / 2) * Real.cos (√3 * (u / 2))) := by
  have e : (x + u * rayDir : ℂ) = ((x + u / 2 : ℝ) : ℂ) + ((√3 * (u / 2) : ℝ) : ℂ) * Complex.I := by
    apply Complex.ext <;> simp [rayDir] <;> ring
  rw [e, Complex.sinh_add, Complex.sinh_mul_I, Complex.cosh_mul_I, ← Complex.ofReal_cos,
    ← Complex.ofReal_sin, ← Complex.ofReal_sinh, ← Complex.ofReal_cosh]
  simp only [Complex.add_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re,
    Complex.I_im, Complex.mul_im]
  rw [Real.sinh_add]
  ring

end MathlibExt.BesselAiry
