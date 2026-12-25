/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.HasSumFamily

/-!
# `HahnExtonConnection`, step 17 of 21: `a_eq`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `a_eq`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- The coefficients of the normalised formal solution at infinity: `a 0 = 1` and
`(1 - p^n) a_n + p² (c + 1) p^{n-1} a_{n-1} + c p⁵ p^{2(n-2)} a_{n-2} = 0`. -/
noncomputable def a (p c : ℂ) : ℕ → ℂ
  | 0 => 1
  | 1 => -(p ^ 2 * (c + 1)) / (1 - p)
  | n + 2 => -(p ^ 2 * (c + 1) * p ^ (n + 1) * a p c (n + 1) +
      c * p ^ 5 * (p ^ n) ^ 2 * a p c n) / (1 - p ^ (n + 2))

/-- The coefficients in closed form. -/
theorem a_eq (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) (n : ℕ) :
    a p c n = thetaTerm p (-p ^ 2) n * coeff p c n := by
  have hne : ∀ n : ℕ, 1 - p ^ (n + 1) ≠ 0 := fun n => by
    rw [pow_succ']; exact (hcp.pow n).ne_zero
  have hv : -p ^ 2 ≠ 0 := neg_ne_zero.mpr (pow_ne_zero 2 hp)
  have T : ∀ m : ℤ, thetaTerm p (-p ^ 2) (m + 1) = -p ^ 2 * p ^ m * thetaTerm p (-p ^ 2) m := by
    intro m
    rw [thetaTerm, thetaTerm, half_succ, zpow_add₀ hp, zpow_add_one₀ hv]
    ring
  have T0 : thetaTerm p (-p ^ 2) 0 = 1 := by simp [thetaTerm]
  induction n using Nat.twoStepInduction with
  | zero => rw [Nat.cast_zero, coeff_zero hp hp1 hc hcp, T0, a, one_mul]
  | one =>
    have h := coeff_rec hp hp1 hc hcp 1
    rw [show (1 : ℤ) - 1 = 0 by norm_num, show (1 : ℤ) - 2 = -1 by norm_num,
      coeff_zero hp hp1 hc hcp, coeff_neg_one hp hp1 hc hcp, zpow_one] at h
    have t := T 0
    rw [zero_add, T0, zpow_zero] at t
    have h1 : 1 - p ≠ 0 := by simpa using hne 0
    rw [Nat.cast_one, t, a, div_eq_iff h1]
    linear_combination p ^ 2 * h
  | more n h0 h1 =>
    have h := coeff_rec hp hp1 hc hcp (n + 2)
    rw [show (n : ℤ) + 2 - 1 = n + 1 by ring, show (n : ℤ) + 2 - 2 = n by ring] at h
    have t0 := T n
    have t1 := T (n + 1)
    rw [show (n : ℤ) + 1 + 1 = n + 2 by ring] at t1
    have p1 : p ^ ((n : ℤ) + 1) = p ^ (n + 1) := by exact_mod_cast zpow_natCast p (n + 1)
    have p2 : p ^ ((n : ℤ) + 2) = p ^ (n + 2) := by exact_mod_cast zpow_natCast p (n + 2)
    rw [p2] at h
    rw [p1] at t1
    rw [zpow_natCast] at t0
    rw [a, div_eq_iff (hne (n + 1)), h0, h1]
    push_cast
    rw [t1, t0]
    linear_combination
      (-(p ^ 2 * p ^ (n + 1) * (p ^ 2 * p ^ n * thetaTerm p (-p ^ 2) n))) * h

end QOU.HahnExtonConnection
