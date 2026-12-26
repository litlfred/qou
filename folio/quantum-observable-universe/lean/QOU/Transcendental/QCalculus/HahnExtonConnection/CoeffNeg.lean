/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.CoeffRec

/-!
# `HahnExtonConnection`, step 12 of 21: `coeff_neg`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `coeff_neg`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

theorem coeff_neg (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) (m : ℕ) :
    coeff p c (-(m : ℤ) - 1) = 0 ∧ coeff p c (-(m : ℤ) - 2) = 0 := by
  induction m with
  | zero =>
    have h := coeff_rec hp hp1 hc hcp 0
    have h1 := coeff_neg_one hp hp1 hc hcp
    norm_num [h1] at h ⊢
    exact h.resolve_left hc
  | succ m ih =>
    have e1 : -((m + 1 : ℕ) : ℤ) - 1 = -(m : ℤ) - 2 := by push_cast; ring
    have h := coeff_rec hp hp1 hc hcp (-(m : ℤ) - 1)
    have e2 : -(m : ℤ) - 1 - 1 = -(m : ℤ) - 2 := by ring
    have e3 : -(m : ℤ) - 1 - 2 = -((m + 1 : ℕ) : ℤ) - 2 := by push_cast; ring
    rw [e2, e3, ih.1, ih.2, mul_zero, mul_zero, zero_sub, eq_comm, neg_eq_zero] at h
    exact ⟨e1 ▸ ih.2, (mul_eq_zero.mp h).resolve_left hc⟩

end QOU.HahnExtonConnection
