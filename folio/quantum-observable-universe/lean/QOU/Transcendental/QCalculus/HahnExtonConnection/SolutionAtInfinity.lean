/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.FEquation

/-!
# `HahnExtonConnection`, step 20 of 21: `zInf_equation`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `zInf_equation`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p : ℂ}

/-- **The solution at infinity** `θ_p(-p² s/x)⁻¹ ∑ a_n x⁻ⁿ`, with `s = p^ν`. -/
noncomputable def zInf (p s x : ℂ) : ℂ := f p (s ^ 2) x⁻¹ / theta p (-(p ^ 2 * s) / x)

/-- `zInf` solves the Hahn–Exton equation. -/
theorem zInf_equation (hp : p ≠ 0) (hp1 : ‖p‖ < 1) {s x : ℂ} (hs : s ≠ 0)
    (hsp : NotPow p (s ^ 2)) (hx : x ≠ 0) :
    zInf p s (p ^ 2 * x) - ((s + s⁻¹) - x / s) * zInf p s (p * x) + zInf p s x = 0 := by
  have hp2 := pow_ne_zero 2 hp
  have h := f_equation hp hp1 (pow_ne_zero 2 hs)
    (generic_of_norm_lt_one hp hp1 (pow_ne_zero 2 hs) hsp) (inv_ne_zero (mul_ne_zero hp2 hx))
  have hw : -s / x ≠ 0 := div_ne_zero (neg_ne_zero.mpr hs) hx
  have t1 := theta_mul hp hw
  have t2 := theta_mul hp (mul_ne_zero hp hw)
  rw [show p ^ 2 * (p ^ 2 * x)⁻¹ = x⁻¹ by field_simp,
    show p * (p ^ 2 * x)⁻¹ = (p * x)⁻¹ by field_simp] at h
  rw [zInf, zInf, zInf, show -(p ^ 2 * s) / (p ^ 2 * x) = -s / x by field_simp,
    show -(p ^ 2 * s) / (p * x) = p * (-s / x) by field_simp,
    show -(p ^ 2 * s) / x = p * (p * (-s / x)) by ring, t2, t1]
  have e : ∀ A B C T : ℂ, A / T - ((s + s⁻¹) - x / s) * (B / ((-s / x)⁻¹ * T)) +
      C / ((p * (-s / x))⁻¹ * ((-s / x)⁻¹ * T)) =
      (s ^ 2 * p ^ 5 * (p ^ 2 * x)⁻¹ ^ 2 * C + (p ^ 2 * (s ^ 2 + 1) * (p ^ 2 * x)⁻¹ - 1) * B +
        A) / T := fun A B C T => by
    simp only [div_eq_mul_inv, mul_inv, inv_inv]
    field_simp
    ring
  rw [e, h, zero_div]

end QOU.HahnExtonConnection
