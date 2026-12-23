/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.SummableTheta

/-!
# `HahnExtonConnection`, step 14 of 21: `theta_mul`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `theta_mul`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p : ℂ}

/-- `θ_p(p x) = x⁻¹ θ_p(x)`. -/
theorem theta_mul (hp : p ≠ 0) {x : ℂ} (hx : x ≠ 0) : theta p (p * x) = x⁻¹ * theta p x := by
  rw [theta, theta, ← tsum_mul_left, ← (Equiv.addRight (1 : ℤ)).tsum_eq fun n =>
    x⁻¹ * thetaTerm p x n]
  refine tsum_congr fun n => ?_
  rw [Equiv.coe_addRight, thetaTerm, thetaTerm, half_succ, zpow_add₀ hp, mul_zpow, zpow_add_one₀ hx]
  field_simp

end QOU.HahnExtonConnection
