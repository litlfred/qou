import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsTail
import QOU.Transcendental.QCalculus.FiveTwoConnection.WeightVal

/-!
# The values of the three weights

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_weight
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries Complex.Faddeev
open QCalculus.FiveTwoStokesQSeries (E1 E2 weight two_mul_weight_two)

/-- **The weights**, with a bound that is quadratic in `n` if `ν ≤ 2n + s`. -/
theorem evals_weight {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (h1 : ρ < 1) (hκ : ‖κ‖ ≤ ρ) (s : ℕ) : ∃ W : ℝ, 0 ≤ W ∧
    ∀ k n ν : ℕ, k < 3 → ν ≤ 2 * n + s → Evals ρ κ (weight ℂ k n ν) (W * ((n : ℝ) + 1) ^ 2) (weightVal κ k n ν) := by
  obtain ⟨N, N0, hN⟩ := evals_tail hρ h1 hκ
  have mono : ∀ {p M M' v}, Evals ρ κ p M v → M ≤ M' → Evals ρ κ p M' v := fun h l => by
    obtain ⟨⟨S, a, b⟩, c⟩ := h
    exact ⟨⟨S, a.trans l, b⟩, c⟩
  obtain ⟨P, hP⟩ : ∃ P : ℝ, P = s + 2 + 3 * N := ⟨_, rfl⟩
  have P2 : 2 ≤ P := by rw [hP]; have : (0 : ℝ) ≤ s := Nat.cast_nonneg s; linarith
  have w1 : ∀ n ν : ℕ, ν ≤ 2 * n + s → Evals ρ κ (weight ℂ 1 n ν) (P * ((n : ℝ) + 1)) (weightVal κ 1 n ν) := by
    intro n ν hν
    have m := evals_smul hρ hκ (evals_monomial ρ κ ν 0) (hN n).1 1 (-3)
    have e : (PowerSeries.C (1 : ℂ) * (PowerSeries.C (ν : ℂ) * PowerSeries.X ^ 0) + PowerSeries.C (-3) * E1 ℂ n) =
        weight ℂ 1 n ν := by
      rw [show PowerSeries.C (-3 : ℂ) = -3 by rw [map_neg, map_ofNat], show PowerSeries.C (ν : ℂ) = (ν : PowerSeries ℂ) from map_natCast _ _,
        map_one, pow_zero]
      simp only [weight]; ring
    rw [e] at m
    have h : (ν : ℝ) ≤ 2 * n + s := by exact_mod_cast hν
    have n0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have s0 : (0 : ℝ) ≤ s := Nat.cast_nonneg s
    convert mono m (?_ : _ ≤ P * ((n : ℝ) + 1)) using 1
    · simp only [weightVal]; ring
    · rw [norm_one, Complex.norm_natCast, norm_neg, Complex.norm_ofNat, hP]
      nlinarith [mul_nonneg s0 n0]
  refine ⟨P ^ 2 + P + 3 * N + 1, by positivity, fun k n ν hk hν => ?_⟩
  have n0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have l1 : (n : ℝ) + 1 ≤ ((n : ℝ) + 1) ^ 2 := by nlinarith
  have l0 : 1 ≤ ((n : ℝ) + 1) ^ 2 := by nlinarith
  obtain ⟨Y, hY⟩ : ∃ Y, Y = ((n : ℝ) + 1) ^ 2 := ⟨_, rfl⟩
  interval_cases k
  · have m := evals_monomial ρ κ 1 0
    simp only [map_one, one_mul, pow_zero, mul_one, norm_one] at m
    refine mono m ?_
    rw [← hY] at l0 ⊢
    nlinarith [mul_nonneg N0 (zero_le_one.trans l0), sq_nonneg P]
  · refine mono (w1 n ν hν) ?_
    have := mul_le_mul_of_nonneg_left l1 (by linarith : (0 : ℝ) ≤ P)
    rw [← hY] at l0 this ⊢
    nlinarith [mul_nonneg N0 (zero_le_one.trans l0), mul_nonneg (sq_nonneg P) (zero_le_one.trans l0)]
  · have a := w1 n ν hν
    have m := evals_smul hρ hκ (evals_smul hρ hκ (evals_mul hρ hκ a a) a 1 (-1)) (hN n).2 (1 / 2) (-3 / 2)
    have e : PowerSeries.C (1 / 2 : ℂ) * (PowerSeries.C 1 * (weight ℂ 1 n ν * weight ℂ 1 n ν) +
        PowerSeries.C (-1) * weight ℂ 1 n ν) + PowerSeries.C (-3 / 2) * E2 ℂ n = weight ℂ 2 n ν := by
      have h2 : PowerSeries.C (1 / 2 : ℂ) * 2 = 1 := by
        rw [show (2 : PowerSeries ℂ) = PowerSeries.C 2 from (map_ofNat _ 2).symm, ← map_mul]; norm_num
      rw [show (-3 / 2 : ℂ) = 1 / 2 * -3 by norm_num, map_mul, map_neg, map_neg, map_one, map_ofNat]
      linear_combination (-PowerSeries.C (1 / 2 : ℂ)) * two_mul_weight_two ℂ n ν + weight ℂ 2 n ν * h2
    rw [e] at m
    convert mono m (?_ : _ ≤ (P ^ 2 + P + 3 * N + 1) * ((n : ℝ) + 1) ^ 2) using 1
    · simp only [weightVal]; ring
    · have x1 : ‖(1 / 2 : ℂ)‖ = 1 / 2 := by norm_num
      have x2 : ‖(-3 / 2 : ℂ)‖ = 3 / 2 := by norm_num
      rw [x1, x2, norm_neg, norm_one]
      nlinarith [mul_le_mul_of_nonneg_left l1 (by linarith : (0 : ℝ) ≤ P), mul_le_mul_of_nonneg_left l1 N0,
        mul_nonneg (sq_nonneg P) (sq_nonneg ((n : ℝ) + 1))]

end QOU.QCalculus.FiveTwoConnection
