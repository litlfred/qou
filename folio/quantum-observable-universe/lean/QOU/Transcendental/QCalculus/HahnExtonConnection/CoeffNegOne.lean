/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.CoeffZero

/-!
# `HahnExtonConnection`, step 10 of 21: `coeff_neg_one`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `coeff_neg_one`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem coeff_neg_one (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) :
    coeff p c (-1) = 0 := by
  have hci : Generic p p⁻¹ c⁻¹ c⁻¹⁻¹ := by rw [inv_inv]; exact hcp.symm
  have hy : p⁻¹ ≠ 0 := inv_ne_zero hp
  have h := ((tendsto_family hp hp1 hc hcp hy).const_mul c⁻¹).add
    (tendsto_family hp hp1 (inv_ne_zero hc) hci hy)
  have h' : Tendsto (fun N => c⁻¹ * ∑ k ∈ range N, p⁻¹ ^ k * WN p c c⁻¹ N k +
      ∑ k ∈ range N, p⁻¹ ^ k * WN p c⁻¹ c⁻¹⁻¹ N k) atTop (𝓝 0) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    rw [inv_inv]
    exact (sum_weights_div hcp hN).symm
  rw [coeff, zpow_neg_one, zpow_neg_one]
  exact tendsto_nhds_unique h h'

end QOU.HahnExtonConnection
