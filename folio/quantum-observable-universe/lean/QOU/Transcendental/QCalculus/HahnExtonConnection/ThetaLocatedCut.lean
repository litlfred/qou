/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.SummableTheta
import QOU.Transcendental.QCalculus.HahnExtonConnection.LocatedOfTwoPow

/-!
# `HahnExtonConnection`: `theta_convergesTo`

The symmetric partial sums of `θ_p(x)` give a pair of located cuts: the terms with index `k` are those
of `θ_p(2x)` divided by `2^k`, and the terms with index `-(k+1)` are those of `θ_p(x/2)` divided by
`2^(k+1)`.

Archimedean step: T2 `theta_convergesTo`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset QOU.Core.CutLimit QOU.Core.QPochhammerPartialFractions

theorem theta_convergesTo {p x : ℂ} (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hx : x ≠ 0) :
    ConvergesTo (fun n => (∑ k ∈ range n,
        (thetaTerm p x (k : ℤ) + thetaTerm p x (-((k : ℤ) + 1)))).re) (theta p x).re ∧
      ConvergesTo (fun n => (∑ k ∈ range n,
        (thetaTerm p x (k : ℤ) + thetaTerm p x (-((k : ℤ) + 1)))).im) (theta p x).im := by
  have hneg : Function.Injective fun k : ℕ => -((k : ℤ) + 1) := fun i j h => by
    simp only at h; omega
  have s := summable_theta hp hp1 hx
  have h0 : theta p x = ∑' k : ℕ, (thetaTerm p x (k : ℤ) + thetaTerm p x (-((k : ℤ) + 1))) := by
    rw [theta, tsum_of_nat_of_neg_add_one (s.comp_injective Nat.cast_injective)
      (s.comp_injective hneg)]
    exact ((s.comp_injective Nat.cast_injective).tsum_add (s.comp_injective hneg)).symm
  rw [h0]
  refine convergesTo_of_summable_two_pow ?_
  have s1 := (summable_theta hp hp1 (mul_ne_zero two_ne_zero hx)).comp_injective
    (Nat.cast_injective (R := ℤ))
  have s2 := ((summable_theta hp hp1 (div_ne_zero hx two_ne_zero)).comp_injective hneg).mul_left
    (2⁻¹ : ℂ)
  refine (s1.add s2).congr fun k => ?_
  have e1 : thetaTerm p (2 * x) (k : ℤ) = 2 ^ k * thetaTerm p x k := by
    rw [thetaTerm, thetaTerm, mul_zpow, zpow_natCast 2 k]; ring
  have e2 : 2⁻¹ * thetaTerm p (x / 2) (-((k : ℤ) + 1)) =
      2 ^ k * thetaTerm p x (-((k : ℤ) + 1)) := by
    rw [thetaTerm, thetaTerm, div_zpow, zpow_neg (2 : ℂ), div_inv_eq_mul,
      zpow_add_one₀ two_ne_zero, zpow_natCast]
    linear_combination (p ^ (-((k : ℤ) + 1) * (-((k : ℤ) + 1) - 1) / 2) *
      x ^ (-((k : ℤ) + 1)) * 2 ^ k) * (inv_mul_cancel₀ (two_ne_zero (α := ℂ)))
  simp only [Function.comp_apply]
  rw [e1, e2, mul_add]

end QOU.HahnExtonConnection
