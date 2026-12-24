/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.TendstoFamily

/-!
# `HahnExtonConnection`, step 9 of 21: `coeff_zero`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `coeff_zero`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- The coefficient of `τ^n` in `1 / ((c τ; p)_∞ (τ; p)_∞)`, as a sum over the poles. -/
noncomputable def coeff (p c : ℂ) (n : ℤ) : ℂ :=
  c ^ n * (K p c * U p c (p ^ n)) + K p c⁻¹ * U p c⁻¹ (p ^ n)

theorem coeff_zero (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) :
    coeff p c 0 = 1 := by
  have hci : Generic p p⁻¹ c⁻¹ c⁻¹⁻¹ := by rw [inv_inv]; exact hcp.symm
  have h := (tendsto_family hp hp1 hc hcp one_ne_zero).add
    (tendsto_family hp hp1 (inv_ne_zero hc) hci one_ne_zero)
  have h' : Tendsto (fun N => ∑ k ∈ range N, 1 ^ k * WN p c c⁻¹ N k +
      ∑ k ∈ range N, 1 ^ k * WN p c⁻¹ c⁻¹⁻¹ N k) atTop (𝓝 1) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    simpa only [one_pow, one_mul, inv_inv] using (sum_weights hcp hN).symm
  rw [coeff, zpow_zero, zpow_zero, one_mul]
  exact tendsto_nhds_unique h h'

end QOU.HahnExtonConnection
