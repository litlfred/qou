/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.CoeffNeg

/-!
# `HahnExtonConnection`, step 13 of 21: `summable_theta`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `summable_theta`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p : ℂ}

/-- The summand `p^{n(n-1)/2} x^n`. -/
noncomputable def thetaTerm (p x : ℂ) (n : ℤ) : ℂ := p ^ (n * (n - 1) / 2) * x ^ n

/-- **Jacobi's theta function** `θ_p(x) = ∑_{n ∈ ℤ} p^{n(n-1)/2} x^n`. -/
noncomputable def theta (p x : ℂ) : ℂ := ∑' n : ℤ, thetaTerm p x n

theorem summable_theta (hp : p ≠ 0) (hp1 : ‖p‖ < 1) {x : ℂ} (hx : x ≠ 0) :
    Summable (thetaTerm p x) := by
  refine (jacobiThetaTerm_summable (neg_ne_zero.mpr (div_ne_zero hx hp)) hp hp1).congr
    fun n => ?_
  have h : ((-1 : ℂ) ^ n) * (-1) ^ n = 1 := by rw [← mul_zpow]; norm_num
  rw [thetaTerm, jacobiThetaTerm, half_eq_tri_sub, zpow_sub₀ hp, neg_eq_neg_one_mul (x / p),
    mul_zpow, div_zpow]
  linear_combination (p ^ tri n / p ^ n * x ^ n) * h

end QOU.HahnExtonConnection
