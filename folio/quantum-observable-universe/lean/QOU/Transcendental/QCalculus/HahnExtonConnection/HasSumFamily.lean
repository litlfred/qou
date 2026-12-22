/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import QOU.Transcendental.QCalculus.HahnExtonConnection.SummablePhi

/-!
# `HahnExtonConnection`, step 16 of 21: `hasSum_family`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `hasSum_family`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- `(n, k) ↦ (n + k, k)`. -/
def shear : ℤ × ℕ ≃ ℤ × ℕ where
  toFun x := (x.1 + x.2, x.2)
  invFun x := (x.1 - x.2, x.2)
  left_inv _ := Prod.ext (add_sub_cancel_right _ _) rfl
  right_inv _ := Prod.ext (sub_add_cancel _ _) rfl

/-- **The Laurent expansion of one term of the connection formula.** -/
theorem hasSum_family (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) {u : ℂ}
    (hu : u ≠ 0) :
    HasSum (fun n : ℤ => thetaTerm p (-(p ^ 2 * u)) n * U p c (p ^ n))
      (theta p (-(p ^ 2 * u)) * phi11 (p * c) p (c / u)) := by
  have hv : -(p ^ 2 * u) ≠ 0 := neg_ne_zero.mpr (mul_ne_zero (pow_ne_zero 2 hp) hu)
  have st := (summable_theta hp hp1 hv).norm
  have sp := summable_phi hp hp1 hcp (div_ne_zero hc hu)
  have h : HasSum (fun x : ℤ × ℕ => thetaTerm p (-(p ^ 2 * u)) x.1 * phiTerm (p * c) p (c / u) x.2)
      (theta p (-(p ^ 2 * u)) * phi11 (p * c) p (c / u)) := by
    rw [theta, phi11, tsum_mul_tsum_of_summable_norm st sp]
    exact (summable_mul_of_summable_norm st sp).hasSum
  have h' : HasSum (fun x : ℤ × ℕ =>
      thetaTerm p (-(p ^ 2 * u)) x.1 * (W p c x.2 * (p ^ x.1) ^ x.2))
      (theta p (-(p ^ 2 * u)) * phi11 (p * c) p (c / u)) := by
    rw [← shear.hasSum_iff] at h
    refine h.congr_fun fun x => ?_
    obtain ⟨n, k⟩ := x
    -- the terms agree as monomials
    have hE := congrArg (fun m : ℤ => p ^ m) (half_add n k)
    simp only [zpow_add₀ hp, zpow_natCast, zpow_mul] at hE
    have hs : (-(p ^ 2 * u)) ^ k * (-1) ^ k * (c / u) ^ k = p ^ (2 * k) * c ^ k := by
      rw [← mul_pow, ← mul_pow, pow_mul, ← mul_pow]
      congr 1
      field_simp
    change thetaTerm p (-(p ^ 2 * u)) n * (W p c k * (p ^ n) ^ k) =
      thetaTerm p (-(p ^ 2 * u)) (n + k) * phiTerm (p * c) p (c / u) k
    rw [thetaTerm, thetaTerm, phiTerm, W, Ring.inverse_eq_inv, zpow_add₀ hv, zpow_natCast,
      div_eq_mul_inv]
    linear_combination (-(p ^ ((n + k) * (n + k - 1) / 2) * p ^ (k * (k - 1) / 2) *
      (-(p ^ 2 * u)) ^ n * (qPochFinRing (p * c) p k * qPochFinRing p p k)⁻¹)) * hs -
      ((-(p ^ 2 * u)) ^ n * c ^ k * (qPochFinRing (p * c) p k * qPochFinRing p p k)⁻¹) * hE
  have hU : ∀ n : ℤ, HasSum (fun k => W p c k * (p ^ n) ^ k) (U p c (p ^ n)) := fun n => by
    rw [U]; exact (summable_W hp hp1 hc hcp (zpow_ne_zero n hp)).of_norm.hasSum
  exact HasSum.prod_fiberwise h' fun n => (hU n).mul_left (thetaTerm p (-(p ^ 2 * u)) n)

end QOU.HahnExtonConnection
