/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.QCalculus.HahnExtonConnection.HasSumF

/-!
# `HahnExtonConnection`, step 19 of 21: `f_equation`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `f_equation`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- The equation of `f`: `c p⁵ t² f(p² t) + (p² (c + 1) t - 1) f(p t) + f(t) = 0`. -/
theorem f_equation (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) {t : ℂ}
    (ht : t ≠ 0) :
    c * p ^ 5 * t ^ 2 * f p c (p ^ 2 * t) + (p ^ 2 * (c + 1) * t - 1) * f p c (p * t) +
      f p c t = 0 := by
  have hne : ∀ n : ℕ, 1 - p ^ (n + 1) ≠ 0 := fun n => by
    rw [pow_succ']; exact (hcp.pow n).ne_zero
  have s0 := (hasSum_f hp hp1 hc hcp ht).summable
  have s1 := (hasSum_f hp hp1 hc hcp (mul_ne_zero hp ht)).summable
  have s2 := (hasSum_f hp hp1 hc hcp (mul_ne_zero (pow_ne_zero 2 hp) ht)).summable
  have d := s0.sub s1
  have h01 : f p c t - f p c (p * t) = a p c 1 * (1 - p) * t +
      ∑' n, (a p c (n + 2) * t ^ (n + 2) - a p c (n + 2) * (p * t) ^ (n + 2)) := by
    rw [f, f, ← s0.tsum_sub s1, ← d.sum_add_tsum_nat_add 2, sum_range_succ, sum_range_one]
    ring
  have h1 : f p c (p * t) = 1 + ∑' n, a p c (n + 1) * (p * t) ^ (n + 1) := by
    rw [f, s1.tsum_eq_zero_add, a, pow_zero, mul_one]
  have r1 : a p c 1 * (1 - p) = -(p ^ 2 * (c + 1)) := by
    have : 1 - p ≠ 0 := by simpa using hne 0
    rw [a, div_mul_cancel₀ _ this]
  have r : ∀ n, a p c (n + 2) * t ^ (n + 2) - a p c (n + 2) * (p * t) ^ (n + 2) =
      -(p ^ 2 * (c + 1) * t) * (a p c (n + 1) * (p * t) ^ (n + 1)) -
        c * p ^ 5 * t ^ 2 * (a p c n * (p ^ 2 * t) ^ n) := fun n => by
    have h : a p c (n + 2) * (1 - p ^ (n + 2)) = -(p ^ 2 * (c + 1) * p ^ (n + 1) * a p c (n + 1) +
        c * p ^ 5 * (p ^ n) ^ 2 * a p c n) := by
      rw [a, div_mul_cancel₀ _ (hne (n + 1))]
    rw [mul_pow, mul_pow, mul_pow, ← pow_mul p 2 n, mul_comm 2 n, pow_mul]
    linear_combination t ^ (n + 2) * h
  have s1' := (summable_nat_add_iff 1).mpr s1
  have h2 : ∑' n, (a p c (n + 2) * t ^ (n + 2) - a p c (n + 2) * (p * t) ^ (n + 2)) =
      -(p ^ 2 * (c + 1) * t) * (∑' n, a p c (n + 1) * (p * t) ^ (n + 1)) -
        c * p ^ 5 * t ^ 2 * f p c (p ^ 2 * t) := by
    rw [f, ← tsum_mul_left, ← tsum_mul_left, ← (s1'.mul_left _).tsum_sub (s2.mul_left _)]
    exact tsum_congr r
  linear_combination h01 + h2 + t * r1 + (p ^ 2 * (c + 1) * t) * h1

end QOU.HahnExtonConnection
