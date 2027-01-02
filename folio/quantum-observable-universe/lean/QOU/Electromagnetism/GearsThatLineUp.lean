/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Algebra.GCDMonoid.Nat
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Gears that line up, and the strength of the meeting of two charges

Strands `i` of degrees `d i`, charged by a line with the whole numbers `c i`. All phases lie in a commutative group.

* `tick_trivial`: one tick of all gears, with the line turned back, is trivial on every state.
* `tick_order`: without the line the gears stand as before exactly after multiples of the least common multiple of the degrees.
* `aligned_period`: two strengths of the line for which the same aligned object is trivial differ by a root of unity of order
  `n * gcd 2 n`, and every such root is allowed.
* `no_aligned_real`: if `u` is positive, and not `1`, no power of a charged line is trivial to a charged strand.
* `strength_adds`: two forms in the two parts of a charge: the whole charge has the strength `k₁ k₂ / (k₁ + k₂)`, and the
  rest is a second, neutral charge.
* `loop_reads_casimir`: a closed strand of two states around a body of label `n` gives `[2] + h² [n][n+1]`.
* `teeth_sum`, `common_ticks`: summed over the teeth only common ticks survive, and they add up to a geometric sum.
-/

open Finset

namespace QOU.Electromagnetism.GearsThatLineUp

section Ticks

variable {G ι : Type*} [CommGroup G]

theorem prod_zpow_sum (s : Finset ι) (f : ι → ℤ) (ζ : G) : ∏ i ∈ s, ζ ^ f i = ζ ^ ∑ i ∈ s, f i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => rw [prod_insert ha, sum_insert ha, zpow_add, ih]

/-- **One tick is trivial on every state.** `ω i` is the phase of one tooth of gear `i`, and the line turned by `ζ` makes up for it on one
strand of each kind. Then it does so on every state with `m i` strands (or antistrands) of each kind. -/
theorem tick_trivial (s : Finset ι) (ω : ι → G) (ζ : G) (c m : ι → ℤ) (h : ∀ i ∈ s, ω i * ζ ^ c i = 1) :
    (∏ i ∈ s, ω i ^ m i) * ζ ^ (∑ i ∈ s, m i * c i) = 1 := by
  rw [← prod_zpow_sum, ← prod_mul_distrib]
  refine prod_eq_one fun i hi => ?_
  rw [mul_comm (m i), zpow_mul, ← mul_zpow, h i hi, one_zpow]

/-- **When all gears stand as before.** -/
theorem tick_order (s : Finset ι) (ω : ι → G) (d : ι → ℕ) (h : ∀ i ∈ s, orderOf (ω i) = d i) (n : ℕ) :
    (∀ i ∈ s, ω i ^ n = 1) ↔ s.lcm d ∣ n := by
  rw [Finset.lcm_dvd_iff]
  exact forall₂_congr fun i hi => by rw [← h i hi, orderOf_dvd_iff_pow_eq_one]

/-- **The line is fixed only up to a period.** `w` is the ratio of two values of `u`. The aligned object holds `n` copies of the line, which
go around the strands of charges `c`, `c'` by `u ^ (2 n c)`, `u ^ (2 n c')` and have the twist `u ^ (n ^ 2)`. None of these changes exactly
if `w` has order dividing `n * gcd 2 n`. -/
theorem aligned_period (w : G) (n : ℕ) (c c' : ℤ) (h : IsCoprime c c') :
    ((w ^ (2 * n)) ^ c = 1 ∧ (w ^ (2 * n)) ^ c' = 1 ∧ w ^ (n * n) = 1) ↔ w ^ (n * Nat.gcd 2 n) = 1 := by
  have e : n * Nat.gcd 2 n = Nat.gcd (2 * n) (n * n) := by rw [mul_comm 2 n, Nat.gcd_mul_left]
  constructor
  · rintro ⟨h1, h2, h3⟩
    obtain ⟨a, b, hab⟩ := h
    have h4 : w ^ (2 * n) = 1 := by
      rw [← zpow_one (w ^ (2 * n)), ← hab, zpow_add, mul_comm a, mul_comm b, zpow_mul, zpow_mul, h1, h2, one_zpow, one_zpow, one_mul]
    rw [e]
    exact pow_gcd_eq_one.2 ⟨h4, h3⟩
  · intro h1
    rw [e] at h1
    have h2 : w ^ (2 * n) = 1 := orderOf_dvd_iff_pow_eq_one.1 ((orderOf_dvd_of_pow_eq_one h1).trans (Nat.gcd_dvd_left _ _))
    have h3 : w ^ (n * n) = 1 := orderOf_dvd_iff_pow_eq_one.1 ((orderOf_dvd_of_pow_eq_one h1).trans (Nat.gcd_dvd_right _ _))
    exact ⟨by rw [h2, one_zpow], by rw [h2, one_zpow], h3⟩

end Ticks

/-- **No aligned object for a positive crossing.** `n` copies of the line go around a strand of charge `c ≠ 0` by `1` only if `n = 0`. -/
theorem no_aligned_real {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (u : K) (h1 : 1 < u) (n c : ℕ) (hc : c ≠ 0)
    (h : u ^ (2 * n * c) = 1) : n = 0 := by
  by_contra hn
  exact (one_lt_pow₀ h1 (by positivity : 2 * n * c ≠ 0)).ne' h

section Strength

variable {R : Type*} [CommRing R]

/-- **Strengths of two parts of one charge.** The charge is `x₁ + x₂`, and the parts meet with strengths `k₁`, `k₂`. Cleared of the fraction, the
meeting is `k₁ k₂ / (k₁ + k₂)` times the product of the charges, plus the product of the two values of a second, neutral charge `k₁ x₁ - k₂ x₂`. -/
theorem strength_adds (k₁ k₂ x₁ x₂ y₁ y₂ : R) :
    (k₁ + k₂) * (k₁ * x₁ * y₁ + k₂ * x₂ * y₂) =
        k₁ * k₂ * ((x₁ + x₂) * (y₁ + y₂)) + (k₁ * x₁ - k₂ * x₂) * (k₁ * y₁ - k₂ * y₂) := by
  ring

/-- **What a closed strand reads.** Here `v` stands for the inverse of `q`, and `b` is the inverse of `a = q ^ n`. A closed strand of two states goes around a body of label `n`
by `q ^ (2n+1) + q ^ (-2n-1)`. The excess over the free loop is `(a - b) (a q - b v)`, which is `h ^ 2 [n] [n+1]`. -/
theorem loop_reads_casimir (q v a b : R) (ha : a * b = 1) :
    (a ^ 2 * q + b ^ 2 * v) - (q + v) = (a - b) * (a * q - b * v) := by
  linear_combination (q + v) * ha

end Strength

section Waves

variable {R : Type*} [CommRing R]

/-- **Summed over the teeth, only full turns survive.** -/
theorem teeth_sum [IsDomain R] {ω : R} {d : ℕ} (h : IsPrimitiveRoot ω d) (n : ℕ) :
    ∑ j ∈ range d, (ω ^ n) ^ j = if d ∣ n then (d : R) else 0 := by
  split_ifs with hd
  · rw [(h.pow_eq_one_iff_dvd n).2 hd]; simp
  · have h1 : ω ^ n - 1 ≠ 0 := sub_ne_zero.2 fun e => hd ((h.pow_eq_one_iff_dvd n).1 e)
    have h2 := geom_sum_mul (ω ^ n) d
    rw [← pow_mul, mul_comm n d, pow_mul, h.pow_eq_one, one_pow, sub_self] at h2
    exact (mul_eq_zero.1 h2).resolve_right h1

/-- **The common ticks.** With the radius factor `ρ` for one tick, the ticks `0, N, 2N, …` among the first `K N` add up to
`(1 - ρ ^ (K N)) / (1 - ρ ^ N)`. -/
theorem common_ticks (ρ : R) {N : ℕ} (hN : 0 < N) (K : ℕ) :
    (∑ n ∈ range (K * N), if N ∣ n then ρ ^ n else 0) * (1 - ρ ^ N) = 1 - ρ ^ (K * N) := by
  have e : ∑ n ∈ range (K * N), (if N ∣ n then ρ ^ n else 0) = ∑ k ∈ range K, (ρ ^ N) ^ k := by
    induction K with
    | zero => simp
    | succ K ih =>
      rw [Nat.succ_mul, sum_range_add, ih, sum_range_succ]
      congr 1
      rw [sum_eq_single 0]
      · simp [pow_mul, mul_comm K N]
      · intro b hb hb0
        have : ¬ N ∣ K * N + b := fun h =>
          hb0 (Nat.eq_zero_of_dvd_of_lt ((Nat.dvd_add_right (Dvd.intro_left K rfl)).1 h) (mem_range.1 hb))
        rw [ite_eq_right this]
      · intro h; exact absurd (mem_range.2 hN) h
  rw [e, mul_comm K N, pow_mul]
  linear_combination -(geom_sum_mul (ρ ^ N) K)

end Waves

end QOU.Electromagnetism.GearsThatLineUp
