/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.CoeffNegOne

/-!
# `HahnExtonConnection`, step 11 of 21: `coeff_rec`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `coeff_rec`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem coeff_rec (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) (n : ℤ) :
    (1 - p ^ n) * coeff p c n = (c + 1) * coeff p c (n - 1) - c * coeff p c (n - 2) := by
  have hci : Generic p p⁻¹ c⁻¹ c⁻¹⁻¹ := by rw [inv_inv]; exact hcp.symm
  have hz : p ^ (n - 2) ≠ 0 := zpow_ne_zero _ hp
  have h1 := U_rec hp hp1 hc hcp hz
  have h2 := U_rec hp hp1 (inv_ne_zero hc) hci hz
  have e2 : p ^ (n - 2) * p ^ 2 = p ^ n := by rw [← zpow_natCast, ← zpow_add₀ hp]; congr 1; simp
  have e1 : p ^ (n - 2) * p = p ^ (n - 1) := by
    rw [← zpow_add_one₀ hp]; congr 1; ring
  have c1 : c ^ n = c ^ (n - 2) * c ^ 2 := by
    rw [← zpow_natCast, ← zpow_add₀ hc]; congr 1; simp
  have c2 : c ^ (n - 1) = c ^ (n - 2) * c := by rw [← zpow_add_one₀ hc]; congr 1; ring
  have hcc : c * c⁻¹ = 1 := mul_inv_cancel₀ hc
  rw [e2, e1] at h1 h2
  rw [coeff, coeff, coeff, c1, c2]
  linear_combination c ^ (n - 2) * c * K p c * h1 + c * K p c⁻¹ * h2 +
    ((1 - p ^ n) * K p c⁻¹ * U p c⁻¹ (p ^ n) * (-1) +
      K p c⁻¹ * U p c⁻¹ (p ^ (n - 1))) * hcc

end QOU.HahnExtonConnection
