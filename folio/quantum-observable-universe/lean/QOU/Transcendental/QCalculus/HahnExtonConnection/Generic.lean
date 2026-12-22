/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.QPochhammerPartialFractions
import QOU.Core.HahnExtonExponents
import QOU.Transcendental.MathlibExt.QPochhammerTheta
import Mathlib.Tactic.FieldSimp

/-!
# `HahnExtonConnection`, step 1 of 21: `generic_of_norm_lt_one`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `generic_of_norm_lt_one`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

/-- `c` is not an integral power of `p`. -/
def NotPow (p c : ℂ) : Prop := ∀ n : ℤ, c ≠ p ^ n

/-- For `0 < |p| < 1` and `c` not a power of `p`, the differences of the nodes are units. -/
theorem generic_of_norm_lt_one {p c : ℂ} (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0)
    (hcp : NotPow p c) : Generic p p⁻¹ c c⁻¹ where
  p_mul := mul_inv_cancel₀ hp
  c_mul := mul_inv_cancel₀ hc
  pow n := (sub_ne_zero.mpr fun h => by
    have h' := congrArg norm h
    rw [← pow_succ', norm_pow, norm_one] at h'
    exact (pow_lt_one₀ (norm_nonneg p) hp1 n.succ_ne_zero).ne h'.symm).isUnit
  left n := (sub_ne_zero.mpr fun h => hcp (-(n : ℤ)) (by
    rw [zpow_neg, zpow_natCast]; exact eq_inv_of_mul_eq_one_left h.symm)).isUnit
  right n := (sub_ne_zero.mpr fun h => hcp n (by
    rw [zpow_natCast]; exact (inv_mul_eq_one₀ hc).mp h.symm)).isUnit

end QOU.HahnExtonConnection
