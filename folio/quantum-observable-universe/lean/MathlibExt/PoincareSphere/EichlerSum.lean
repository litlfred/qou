/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.PoincareSphere.SurgerySum
import Mathlib.Tactic.IntervalCases

/-!
# The surgery sum of the Poincaré sphere and the odd character modulo `60`

`chi` is the odd function modulo `60` with the value `-1` at `1, 11, 19, 29`, the value `1` at
`31, 41, 49, 59` and the value `0` elsewhere. It comes from the expansion

`(z⁶ - z⁻⁶)(z¹⁰ - z⁻¹⁰)(z¹⁵ - z⁻¹⁵) / (z³⁰ - z⁻³⁰) = z + z⁻¹ + (∑_{n < 60} chi n zⁿ) / (1 - z⁶⁰)`.

`surgerySum_eq` states that the Reshetikhin-Turaev sum `S` of the surgery on the Poincaré sphere is

`120 N S · G₂ G₃ G₅ = (2N)³ G (120 N - E (-1) V)`, `V = ∑_{n < 60N} n · chi n · E (n²)`,

over every commutative ring with a root of unity as in `IsRoot`. Here `G₂, G₃, G₅, G` are Gauss sums. In
`ℂ` the sum `-V / (60N)` is the Abel sum of the series `∑ chi n E (n²)`.

In the proof the expansion is used at `z = E (2k)` for `N ∤ k`. The remaining `k = N j` contribute `0`:
`∑_{j < 60} E (-N² j² + 2 N n j)` has the same value for every `n` with `chi n ≠ 0`, because
`n² ≡ 1` modulo `120` for these `n`; and `∑_{n < 60} n · chi n = 120`.
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Finset MathlibExt.PeriodicSum

variable {R : Type*} [CommRing R]

/-- The odd function modulo `60` with values `-1` at `1, 11, 19, 29` and `1` at `31, 41, 49, 59`. -/
def chi (n : ℤ) : ℤ :=
  if n % 60 = 1 ∨ n % 60 = 11 ∨ n % 60 = 19 ∨ n % 60 = 29 then -1
  else if n % 60 = 31 ∨ n % 60 = 41 ∨ n % 60 = 49 ∨ n % 60 = 59 then 1 else 0

theorem chi_add (m s : ℤ) : chi (60 * m + s) = chi s := by
  have h : (60 * m + s) % 60 = s % 60 := by omega
  simp only [chi, h]

/-- `n² ≡ 1` modulo `120` where `chi n ≠ 0`. -/
theorem dvd_sq_sub_one {n : ℤ} (hn : chi n ≠ 0) : (120 : ℤ) ∣ n * n - 1 := by
  have key : ∀ r : ℤ, n % 60 = r → (120 : ℤ) ∣ r * r - 1 → (120 : ℤ) ∣ n * n - 1 := by
    rintro r hr ⟨c, hc⟩
    have h1 : n = 60 * (n / 60) + r := by omega
    exact ⟨30 * (n / 60) ^ 2 + n / 60 * r + c, by
      linear_combination (n + 60 * (n / 60) + r) * h1 + hc⟩
  rw [chi] at hn
  split_ifs at hn with h1 h2
  · rcases h1 with h | h | h | h <;> exact key _ h (by norm_num)
  · rcases h2 with h | h | h | h <;> exact key _ h (by norm_num)
  · exact absurd rfl hn

theorem sum_chi_mul (f : ℕ → R) :
    ∑ s ∈ range 60, (chi s : R) * f s
      = f 31 + f 41 + f 49 + f 59 - f 1 - f 11 - f 19 - f 29 := by
  have h : ∀ s ∈ range 60, (chi s : R) * f s =
      (if s = 31 then f 31 else 0) + (if s = 41 then f 41 else 0) + (if s = 49 then f 49 else 0)
      + (if s = 59 then f 59 else 0) - (if s = 1 then f 1 else 0) - (if s = 11 then f 11 else 0)
      - (if s = 19 then f 19 else 0) - (if s = 29 then f 29 else 0) := fun s hs => by
    have hs' := mem_range.mp hs
    interval_cases s <;> simp [chi]
  rw [sum_congr rfl h]
  simp only [sum_add_distrib, sum_sub_distrib, sum_ite_eq', mem_range]
  norm_num

theorem mul_sum_mul_pow (y : R) (n : ℕ) :
    (y - 1) * ∑ m ∈ range n, (m : R) * y ^ m = n * y ^ n - y * ∑ m ∈ range n, y ^ m := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, sum_range_succ, mul_add, ih]
    push_cast; ring

theorem sum_nat_mul_chi (N : ℕ) :
    ∑ n ∈ range (N * 60), (n : R) * (chi n : R) = 120 * N := by
  have h := sum_range_mul (fun n : ℤ => (n : R) * (chi n : R)) N 60
  simp only [Int.cast_natCast] at h
  rw [h]
  have h1 : ∀ t ∈ range N, ∑ i ∈ range 60,
      ((((60 : ℕ) : ℤ) * t + i : ℤ) : R) * (chi (((60 : ℕ) : ℤ) * t + i) : R) = 120 := fun t _ => by
    have h2 : ∀ i ∈ range 60, ((((60 : ℕ) : ℤ) * t + i : ℤ) : R) * (chi (((60 : ℕ) : ℤ) * t + i) : R)
        = (chi i : R) * (60 * t + i) := fun i _ => by
      rw [show (((60 : ℕ) : ℤ) * t + i : ℤ) = 60 * t + i from rfl, chi_add]
      push_cast; ring
    rw [sum_congr rfl h2, sum_chi_mul fun i => (60 * t + i : R)]
    push_cast; ring
  rw [sum_congr rfl h1, sum_const, card_range, nsmul_eq_mul, mul_comm]

/-- `V = ∑_{n < 60N} n · chi n · E (n²)`. -/
def eichlerSum (N : ℕ) (ω : Rˣ) : R := ∑ n ∈ range (N * 60), (n : R) * (chi n : R) * E ω (n ^ 2)

namespace IsRoot

variable {N : ℕ} {ω : Rˣ} (h : IsRoot N ω)

include h

/-- The expansion of the product at `z = E (2k)`, for `N ∤ k`. -/
theorem numer_mul_invSin {k : ℤ} (hk : ¬ (N : ℤ) ∣ k) :
    60 * N * (numer ω k * invSin N ω k) = 60 * N * (E ω (2 * k) + E ω (-(2 * k)))
      - ∑ n ∈ range (N * 60), (n : R) * (chi n : R) * E ω (2 * k * n) := by
  have hpow : ∀ m : ℕ, E ω (120 * k * m) = E ω (120 * k) ^ m := fun m => by
    rw [E, E, ← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul]
  have hyN : E ω (120 * k) ^ N = 1 := by
    rw [← hpow, h.E_eq (y := 0) ⟨k, by ring⟩, E_zero]
  have hgeom : ∑ m ∈ range N, E ω (120 * k) ^ m = 0 := by
    refine (h.unit k hk).mul_right_eq_zero.mp ?_
    rw [mul_geom_sum, hyN, sub_self]
  have hT : ∑ n ∈ range (N * 60), (n : R) * (chi n : R) * E ω (2 * k * n)
      = 60 * (∑ m ∈ range N, (m : R) * E ω (120 * k) ^ m) *
        ∑ s ∈ range 60, (chi s : R) * E ω (2 * k * s) := by
    have h1 := sum_range_mul (fun n : ℤ => (n : R) * (chi n : R) * E ω (2 * k * n)) N 60
    simp only [Int.cast_natCast] at h1
    have h2 : ∀ t ∈ range N, ∑ i ∈ range 60, ((((60 : ℕ) : ℤ) * t + i : ℤ) : R) *
        (chi (((60 : ℕ) : ℤ) * t + i) : R) * E ω (2 * k * (((60 : ℕ) : ℤ) * t + i))
        = 60 * ((t : R) * E ω (120 * k) ^ t) * (∑ s ∈ range 60, (chi s : R) * E ω (2 * k * s))
          + E ω (120 * k) ^ t * ∑ s ∈ range 60, (s : R) * (chi s : R) * E ω (2 * k * s) := by
      intro t _
      rw [mul_sum, mul_sum, ← sum_add_distrib]
      refine sum_congr rfl fun i _ => ?_
      rw [show (((60 : ℕ) : ℤ) * t + i : ℤ) = 60 * t + i from rfl, chi_add,
        show (2 * k * (60 * t + i) : ℤ) = 120 * k * t + 2 * k * i by ring, E_add, hpow]
      push_cast; ring
    rw [h1, sum_congr rfl h2, sum_add_distrib, ← sum_mul, ← sum_mul, hgeom, zero_mul, add_zero,
      ← mul_sum]
  have hy := mul_sum_mul_pow (E ω (120 * k)) N
  rw [hyN, hgeom, mul_zero, sub_zero, mul_one] at hy
  have hP : numer ω k = (E ω (60 * k) - E ω (-(60 * k))) * (E ω (2 * k) + E ω (-(2 * k)))
      - E ω (-(60 * k)) * ∑ s ∈ range 60, (chi s : R) * E ω (2 * k * s) := by
    rw [sum_chi_mul fun s => E ω (2 * k * s), numer]
    simp only [mul_sub, sub_mul, mul_add, ← E_add]
    push_cast
    ring_nf
  have he : E ω (60 * k) = E ω (-(60 * k)) * E ω (120 * k) := by rw [← E_add]; congr 1; ring
  have h1 : E ω (-(60 * k)) * invSin N ω k * (E ω (120 * k) - 1) = 1 := by
    linear_combination h.mul_invSin hk - invSin N ω k * he
  rw [hT, hP]
  linear_combination 60 * N * (E ω (2 * k) + E ω (-(2 * k))) * h.mul_invSin hk
    + 60 * E ω (-(60 * k)) * invSin N ω k * (∑ s ∈ range 60, (chi s : R) * E ω (2 * k * s)) * hy
    - 60 * (∑ m ∈ range N, (m : R) * E ω (120 * k) ^ m) *
      (∑ s ∈ range 60, (chi s : R) * E ω (2 * k * s)) * h1

/-- The value of the partial Gauss sum at `n` depends only on `n²`, when `n² ≡ 1` modulo `120`. -/
theorem sum_sixty {n : ℤ} (hn : (120 : ℤ) ∣ n * n - 1) :
    ∑ j ∈ range 60, E ω (-(N * j) ^ 2 + 2 * (N * j) * n)
      = ∑ j ∈ range 60, E ω (-(N * j) ^ 2 + 2 * (N * j) * 1) := by
  have hper : Function.Periodic (fun j : ℤ => E ω (-(N * j) ^ 2 + 2 * (N * j) * 1)) (60 : ℕ) :=
    fun j => h.E_eq ⟨-N * j - 30 * N + 1, by push_cast; ring⟩
  rw [← sum_mul_unit (by norm_num) hper (n := n) (n' := n)
    ((show ((60 : ℕ) : ℤ) ∣ 120 from ⟨2, by norm_num⟩).trans hn)]
  obtain ⟨c, hc⟩ := hn
  refine sum_congr rfl fun j _ => h.E_eq ⟨N * j ^ 2 * c, ?_⟩
  linear_combination (N ^ 2 * j ^ 2 : ℤ) * hc

/-- The quadratic sum over `k` in terms of `V`. -/
theorem sum_numer_mul :
    60 * N * ∑ k ∈ range (30 * (2 * N)), E ω (-(k : ℤ) ^ 2) * numer ω k * invSin N ω k
      = gauss N ω 1 30 * (120 * N * E ω 1 - eichlerSum N ω) := by
  let W : ℤ → R := fun k => E ω (-k ^ 2) * (60 * N * (E ω (2 * k) + E ω (-(2 * k)))
      - ∑ n ∈ range (N * 60), (n : R) * (chi n : R) * E ω (2 * k * n))
  have hW : ∀ k, W k = 60 * N * (E ω (-k ^ 2 + 2 * k * 1) + E ω (-k ^ 2 + 2 * k * (-1)))
      - ∑ n ∈ range (N * 60), (n : R) * (chi n : R) * E ω (-k ^ 2 + 2 * k * n) := fun k => by
    simp only [W, mul_sub, mul_sum, E_add, mul_one, mul_neg]
    congr 1
    · ring
    · exact sum_congr rfl fun n _ => by ring
  have hL : 30 * (2 * N) = 60 * N := by ring
  -- the full Gauss sum
  have hG : ∀ n : ℤ, ∑ k ∈ range (30 * (2 * N)), E ω (-(k : ℤ) ^ 2 + 2 * k * n)
      = E ω (n ^ 2) * gauss N ω 1 30 := fun n => by
    have hN := h.pos
    have hper : Function.Periodic (fun x : ℤ => E ω (-1 * x ^ 2)) ((30 * (2 * N) : ℕ) : ℤ) :=
      fun x => h.E_eq ⟨-x - 30 * N, by push_cast; ring⟩
    rw [gauss, ← sum_shift (by positivity) hper (-n), mul_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [← E_add]
    congr 1
    ring
  have hall : ∑ k ∈ range (30 * (2 * N)), W k
      = gauss N ω 1 30 * (120 * N * E ω 1 - eichlerSum N ω) := by
    simp only [hW]
    rw [sum_sub_distrib, ← mul_sum, sum_add_distrib, hG, hG, sum_comm]
    simp only [← mul_sum, hG]
    rw [eichlerSum, mul_sub, mul_sum]
    norm_num
    refine congrArg₂ _ (by ring) (sum_congr rfl fun n _ => by ring)
  -- the multiples of `N`
  have hmul : ∑ j ∈ range 60, W (N * j) = 0 := by
    have hc : ∀ n : ℕ, (n : R) * (chi n : R) *
        ∑ j ∈ range 60, E ω (-(N * j) ^ 2 + 2 * (N * j) * (n : ℤ))
        = (n : R) * (chi n : R) * ∑ j ∈ range 60, E ω (-(N * j) ^ 2 + 2 * (N * j) * 1) := fun n => by
      by_cases hn : chi n = 0
      · rw [hn, Int.cast_zero, mul_zero, zero_mul, zero_mul]
      · rw [h.sum_sixty (dvd_sq_sub_one hn)]
    simp only [hW]
    rw [sum_sub_distrib, ← mul_sum, sum_add_distrib, h.sum_sixty (n := -1) (by norm_num), sum_comm]
    simp only [← mul_sum, hc]
    rw [← sum_mul, sum_nat_mul_chi]
    ring
  rw [← hall, hL, mul_comm 60 N, mul_sum, mul_comm N 60, sum_range_mul W 60 N]
  have hsplit := sum_range_mul (fun k : ℤ => 60 * N * (E ω (-k ^ 2) * numer ω k * invSin N ω k)) 60 N
  rw [hsplit, ← sub_eq_zero, ← sum_sub_distrib, ← neg_eq_zero, ← sum_neg_distrib, ← hmul]
  refine sum_congr rfl fun j _ => ?_
  rw [neg_sub, ← sum_sub_distrib, sum_eq_single 0]
  · rw [invSin, if_pos ⟨j, by push_cast; ring⟩]
    push_cast
    rw [add_zero]; ring
  · intro i hi h0
    have hnd : ¬ (N : ℤ) ∣ N * j + i := fun hd => by
      have h1 : N ∣ i := by exact_mod_cast (dvd_add_right (Dvd.intro (j : ℤ) rfl)).mp hd
      exact absurd (Nat.le_of_dvd (Nat.pos_of_ne_zero h0) h1) (not_le.mpr (mem_range.mp hi))
    simp only [W]
    rw [← h.numer_mul_invSin hnd]
    ring
  · intro h0
    exact absurd (mem_range.mpr h.pos) h0

/-- **The surgery sum of the Poincaré sphere**, over a commutative ring with a root of unity:
`120 N S · G₂ G₃ G₅ = (2N)³ G (120 N - E (-1) V)`. -/
theorem surgerySum_eq :
    120 * N * surgerySum N ω * (gauss N ω (-15) 2 * gauss N ω 10 3 * gauss N ω 6 5)
      = (2 * N) ^ 3 * gauss N ω 1 30 * (120 * N - E ω (-1) * eichlerSum N ω) := by
  have h1 : E ω (-1) * E ω 1 = 1 := by rw [← E_add]; simp
  linear_combination 60 * N * h.surgerySum_mul + (2 * N) ^ 3 * E ω (-1) * h.sum_numer_mul
    + (2 * N) ^ 3 * gauss N ω 1 30 * (120 * N) * h1

end IsRoot

end MathlibExt.PoincareSphere
