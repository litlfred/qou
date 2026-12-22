/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.SummableW

/-!
# `HahnExtonConnection`, step 7 of 21: `U_rec`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `U_rec`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- `∑_k W p c k · y^k`. -/
noncomputable def U (p c y : ℂ) : ℂ := ∑' k : ℕ, W p c k * y ^ k

theorem U_rec (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) {z : ℂ}
    (hz : z ≠ 0) :
    c * (1 - z * p ^ 2) * U p c (z * p ^ 2) = (c + 1) * U p c (z * p) - U p c z := by
  have s0 := (summable_W hp hp1 hc hcp hz).of_norm
  have s1 := (summable_W hp hp1 hc hcp (mul_ne_zero hz hp)).of_norm
  have s2 := (summable_W hp hp1 hc hcp (mul_ne_zero hz (pow_ne_zero 2 hp))).of_norm
  have e : ∀ k, W p c k * z ^ k - (c + 1) * (W p c k * (z * p) ^ k) +
      c * (W p c k * (z * p ^ 2) ^ k) =
      W p c k * ((1 - p ^ k) * (1 - c * p ^ k)) * z ^ k := fun k => by
    rw [mul_pow, mul_pow, ← pow_mul, mul_comm 2 k, pow_mul]; ring
  have hsum := (s0.sub (s1.mul_left (c + 1))).add (s2.mul_left c)
  have h1 : U p c z - (c + 1) * U p c (z * p) + c * U p c (z * p ^ 2) =
      ∑' k, W p c k * ((1 - p ^ k) * (1 - c * p ^ k)) * z ^ k := by
    rw [U, U, U, ← tsum_mul_left, ← tsum_mul_left, ← s0.tsum_sub (s1.mul_left _),
      ← (s0.sub (s1.mul_left _)).tsum_add (s2.mul_left c)]
    exact tsum_congr e
  have h2 : ∑' k, W p c k * ((1 - p ^ k) * (1 - c * p ^ k)) * z ^ k =
      c * z * p ^ 2 * U p c (z * p ^ 2) := by
    rw [(hsum.congr e).tsum_eq_zero_add, U, ← tsum_mul_left]
    simp only [pow_zero, sub_self, zero_mul, mul_zero, zero_add]
    refine tsum_congr fun k => ?_
    rw [W_succ hcp, mul_pow]
    ring
  linear_combination h1.trans h2

end QOU.HahnExtonConnection
