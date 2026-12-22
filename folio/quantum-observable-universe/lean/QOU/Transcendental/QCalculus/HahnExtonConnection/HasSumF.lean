/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.ClosedForm

/-!
# `HahnExtonConnection`, step 18 of 21: `hasSum_f`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `hasSum_f`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- The normalised solution at infinity without its theta factor, in `t = 1/x`. -/
noncomputable def f (p c t : ℂ) : ℂ := ∑' n : ℕ, a p c n * t ^ n

/-- **The connection formula for `f`**, with the convergence of its series. -/
theorem hasSum_f (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) {t : ℂ}
    (ht : t ≠ 0) :
    HasSum (fun n : ℕ => a p c n * t ^ n)
      (K p c * (theta p (-(p ^ 2 * (c * t))) * phi11 (p * c) p t⁻¹) +
        K p c⁻¹ * (theta p (-(p ^ 2 * t)) * phi11 (p * c⁻¹) p (c⁻¹ / t))) := by
  have hci : Generic p p⁻¹ c⁻¹ c⁻¹⁻¹ := by rw [inv_inv]; exact hcp.symm
  have h1 := (hasSum_family hp hp1 hc hcp (mul_ne_zero hc ht)).mul_left (K p c)
  have h2 := (hasSum_family hp hp1 (inv_ne_zero hc) hci ht).mul_left (K p c⁻¹)
  have e : c / (c * t) = t⁻¹ := by field_simp
  rw [e] at h1
  have e' : ∀ n : ℤ, K p c * (thetaTerm p (-(p ^ 2 * (c * t))) n * U p c (p ^ n)) +
      K p c⁻¹ * (thetaTerm p (-(p ^ 2 * t)) n * U p c⁻¹ (p ^ n)) =
      thetaTerm p (-p ^ 2) n * coeff p c n * t ^ n := fun n => by
    rw [thetaTerm, thetaTerm, thetaTerm, coeff, show -(p ^ 2 * (c * t)) = -p ^ 2 * c * t by ring,
      show -(p ^ 2 * t) = -p ^ 2 * t by ring, mul_zpow, mul_zpow, mul_zpow]
    ring
  have h := (h1.add h2).congr_fun fun n => (e' n).symm
  rw [← Nat.cast_injective.hasSum_iff (f := fun n : ℤ =>
    thetaTerm p (-p ^ 2) n * coeff p c n * t ^ n)] at h
  · refine h.congr_fun fun n => ?_
    rw [Function.comp_apply, a_eq hp hp1 hc hcp, zpow_natCast]
  · intro n hn
    have : ∃ m : ℕ, n = -(m : ℤ) - 1 := ⟨(-n - 1).toNat, by
      have : n < 0 := by
        by_contra h; exact hn ⟨n.toNat, by simp; omega⟩
      omega⟩
    obtain ⟨m, rfl⟩ := this
    rw [(coeff_neg hp hp1 hc hcp m).1, mul_zero, zero_mul]

end QOU.HahnExtonConnection
