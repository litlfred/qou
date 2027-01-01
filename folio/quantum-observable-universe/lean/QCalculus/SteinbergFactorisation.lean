/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic.Ring
import QOU.QuantumGroup.QuantumIntegers
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination

/-!
# The Steinberg factorisation of quantum integers: every item in one statement

`QOU.QuantumGroup.u t n` satisfies `u₀ = 0`, `u₁ = 1`, `u_{n+2} = t u_{n+1} - u_n`. At `t = q + q⁻¹` it is the quantum integer
`[n]_q = ∑_{k < n} q^{n-1-k} q⁻ᵏ` (`u_eq_sum`), and the coefficient `y = u_{l+1} - u_{l-1}` is `q^l + q⁻ˡ` (`frob_eq`). No `sorry`.
-/

set_option autoImplicit false

namespace QCalculus.SteinbergFactorisation

open Finset QOU.QuantumGroup

variable {R : Type*} [CommRing R]

/-- At `t = q + q⁻¹` the sequence is the quantum integer `[n]_q = ∑_{k < n} q^{n-1-k} q⁻ᵏ`. -/
theorem u_eq_sum {q q' : R} (h : q * q' = 1) (n : ℕ) : u (q + q') n = ∑ k ∈ range n, q ^ (n - 1 - k) * q' ^ k := by
  have step : ∀ n : ℕ, ∑ k ∈ range (n + 1), q ^ (n + 1 - 1 - k) * q' ^ k
      = q * ∑ k ∈ range n, q ^ (n - 1 - k) * q' ^ k + q' ^ n := fun n => by
    rw [sum_range_succ, mul_sum]
    refine congrArg₂ (· + ·) (sum_congr rfl fun k hk => ?_) (by simp)
    have hk := mem_range.1 hk
    rw [show n + 1 - 1 - k = (n - 1 - k) + 1 by omega, pow_succ]; ring
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one => simp
  | more n h0 h1 =>
    rw [u_succ_succ, h1, h0, step (n + 1), step n, pow_succ]
    linear_combination (∑ k ∈ range n, q ^ (n - 1 - k) * q' ^ k) * h

/-- `(q - q⁻¹) [n]_q = q^n - q⁻ⁿ`. -/
theorem sub_mul_u {q q' : R} (h : q * q' = 1) (n : ℕ) : (q - q') * u (q + q') n = q ^ n - q' ^ n := by
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one => simp
  | more n h0 h1 =>
    rw [u_succ_succ]
    linear_combination (q + q') * h1 - h0 + (q ^ n - q' ^ n) * h

/-- At `t = q + q⁻¹` the coefficient `y = u_{l+1} - u_{l-1}` is `q^l + q⁻ˡ`. -/
theorem frob_eq {q q' : R} (h : q * q' = 1) (k : ℕ) :
    u (q + q') (k + 2) - u (q + q') k = q ^ (k + 1) + q' ^ (k + 1) := by
  induction k using Nat.twoStepInduction with
  | zero => simp [u_succ_succ]
  | one =>
    have a : u (q + q') 3 = (q + q') * ((q + q') * 1 - 0) - 1 := rfl
    have b : u (q + q') 1 = 1 := rfl
    linear_combination a - b + (2 : R) * h
  | more n h0 h1 =>
    have a := u_succ_succ (q + q') (n + 2)
    have b := u_succ_succ (q + q') n
    linear_combination a - b + (q + q') * h1 - h0 + (q ^ (n + 1) + q' ^ (n + 1)) * h

/-- **Every item of `prop:quantum-integer-steinberg-factorisation`.** Let `R` be a commutative ring and `t ∈ R`. (1) `u t` is the only
sequence with `u₀ = 0`, `u₁ = 1` and `u_{n+2} = t u_{n+1} - u_n`. (2) For `l ≥ 1` and `y = u_{l+1}(t) - u_{l-1}(t)`,
`u_{l(m+1)}(t) = u_l(t) u_{m+1}(y)`; so `u_l(t)` divides `u_{l(m+1)}(t)`. (3) If `q q' = 1`, then `u_n(q + q')` is the quantum integer
`[n]_q`, and there `y = q^l + q'^l`, so `[l(m+1)]_q = [l]_q [m+1]_{q^l}`. -/
theorem steinberg_factorisation_every_item :
    (∀ (t : R) (x : ℕ → R), (x 0 = 0 ∧ x 1 = 1 ∧ ∀ n, x (n + 2) = t * x (n + 1) - x n) ↔ x = u t) ∧
    (∀ (t : R) (l m : ℕ), 1 ≤ l → u t (l * (m + 1)) = u t l * u (u t (l + 1) - u t (l - 1)) (m + 1) ∧ u t l ∣ u t (l * (m + 1))) ∧
    ∀ q q' : R, q * q' = 1 →
      (∀ n, u (q + q') n = ∑ k ∈ range n, q ^ (n - 1 - k) * q' ^ k ∧ (q - q') * u (q + q') n = q ^ n - q' ^ n) ∧
      ∀ l m : ℕ, 1 ≤ l → u (q + q') (l + 1) - u (q + q') (l - 1) = q ^ l + q' ^ l ∧
        ∑ k ∈ range (l * (m + 1)), q ^ (l * (m + 1) - 1 - k) * q' ^ k
          = (∑ k ∈ range l, q ^ (l - 1 - k) * q' ^ k) * ∑ k ∈ range (m + 1), (q ^ l) ^ (m + 1 - 1 - k) * (q' ^ l) ^ k := by
  have main : ∀ (t : R) (l m : ℕ), 1 ≤ l → u t (l * (m + 1)) = u t l * u (u t (l + 1) - u t (l - 1)) (m + 1) := fun t l m hl => by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hl
    exact u_steinberg t k m
  refine ⟨fun t x => ⟨fun ⟨h0, h1, h2⟩ => funext fun n => ?_, ?_⟩, fun t l m hl => ⟨main t l m hl, main t l m hl ▸ dvd_mul_right _ _⟩,
    fun q q' h => ⟨fun n => ⟨u_eq_sum h n, sub_mul_u h n⟩, fun l m hl => ?_⟩⟩
  · induction n using Nat.twoStepInduction with
    | zero => exact h0
    | one => exact h1
    | more n i0 i1 => rw [h2, i0, i1]; rfl
  · rintro rfl
    exact ⟨rfl, rfl, fun n => rfl⟩
  · have hy : u (q + q') (l + 1) - u (q + q') (l - 1) = q ^ l + q' ^ l := by
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hl
      exact frob_eq h k
    refine ⟨hy, ?_⟩
    rw [← u_eq_sum h, ← u_eq_sum h, ← u_eq_sum (by rw [← mul_pow, h, one_pow]), ← hy]
    exact main _ l m hl

end QCalculus.SteinbergFactorisation
