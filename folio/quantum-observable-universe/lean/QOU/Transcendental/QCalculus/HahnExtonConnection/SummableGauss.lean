/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.InverseBound

/-!
# `HahnExtonConnection`, step 5 of 21: `summable_gauss`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `summable_gauss`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem summable_gauss (hp : p ≠ 0) (hp1 : ‖p‖ < 1) {y : ℂ} (hy : y ≠ 0) :
    Summable fun k : ℕ => ‖y‖ ^ k * ‖p‖ ^ (k * (k + 1)) := by
  have hq : ‖p ^ 2‖ < 1 := by rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg p) hp1 two_ne_zero
  have h := (jacobiThetaTerm_summable hy (pow_ne_zero 2 hp) hq).norm.comp_injective
    Nat.cast_injective
  refine h.congr fun k => ?_
  rw [Function.comp_apply, norm_jacobiThetaTerm, tri_natCast, zpow_natCast, zpow_natCast,
    norm_pow, ← pow_mul, Nat.mul_div_cancel' (Nat.even_mul_succ_self k).two_dvd, mul_comm]

end QOU.HahnExtonConnection
