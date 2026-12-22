/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.TendstoPoch

/-!
# `HahnExtonConnection`, step 3 of 21: `pochInf_ne_zero`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `pochInf_ne_zero`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem pochInf_ne_zero (hp1 : ‖p‖ < 1) {x : ℂ} (h : ∀ n : ℕ, IsUnit (1 - x * p ^ n)) :
    qPochInf x p ≠ 0 := by
  have hs : Summable fun n : ℕ => ‖-(x * p ^ n)‖ := by
    simp only [norm_neg, norm_mul, norm_pow]
    exact (summable_geometric_of_lt_one (norm_nonneg p) hp1).mul_left _
  have := tprod_one_add_ne_zero_of_summable
    (fun n => by rw [← sub_eq_add_neg]; exact (h n).ne_zero) hs
  simpa only [qPochInf, sub_eq_add_neg] using this

end QOU.HahnExtonConnection
