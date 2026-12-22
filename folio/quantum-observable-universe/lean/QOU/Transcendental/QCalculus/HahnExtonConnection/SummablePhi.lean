/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.ThetaMul

/-!
# `HahnExtonConnection`, step 15 of 21: `summable_phi`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `summable_phi`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- The summand of the series `₁φ₁(0; b; p, z)`. -/
noncomputable def phiTerm (b p z : ℂ) (k : ℕ) : ℂ :=
  (-1) ^ k * p ^ (k * (k - 1) / 2) * z ^ k / (qPochFinRing b p k * qPochFinRing p p k)

/-- **The basic hypergeometric series** `₁φ₁(0; b; p, z)`. -/
noncomputable def phi11 (b p z : ℂ) : ℂ := ∑' k : ℕ, phiTerm b p z k

theorem summable_phi (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hcp : Generic p p⁻¹ c c⁻¹) {z : ℂ} (hz : z ≠ 0) :
    Summable fun k => ‖phiTerm (p * c) p z k‖ := by
  obtain ⟨C₁, h₁, H₁⟩ := exists_inv_bound hp1 (hcp.left_succ)
  obtain ⟨C₂, h₂, H₂⟩ := exists_inv_bound hp1 (hcp.pow)
  have h := (summable_theta hp hp1 hz).norm.comp_injective Nat.cast_injective
  refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun k => ?_) (h.mul_left (C₁ * C₂))
  rw [phiTerm, div_eq_mul_inv, mul_inv, Function.comp_apply, thetaTerm, ← natCast_half, zpow_natCast,
    zpow_natCast, mul_assoc ((-1 : ℂ) ^ k), norm_mul, norm_mul ((-1 : ℂ) ^ k), norm_pow (-1 : ℂ),
    norm_neg, norm_one, one_pow, one_mul, mul_comm, norm_mul (qPochFinRing (p * c) p k)⁻¹]
  exact mul_le_mul_of_nonneg_right (mul_le_mul (H₁ k) (H₂ k) (norm_nonneg _) h₁) (norm_nonneg _)

end QOU.HahnExtonConnection
