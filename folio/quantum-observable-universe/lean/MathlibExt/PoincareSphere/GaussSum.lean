/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.PoincareSphere.PeriodicSum
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.GeomSum

/-!
# Quadratic Gauss sums over a commutative ring

Let `R` be a commutative ring and `ω` a unit of `R` with `ω^{60N} = -1` such that `ω^{120k} - 1` is a
unit of `R` for every `k` that `N` does not divide. The model is `ω = e^{πi/(60N)}` in `ℂ`. Write
`E x = ω^x` for `x ∈ ℤ`. Then `x ↦ E (c x²)` has period `L` when `2cL` and `cL²` are multiples of
`120N`.

* `sum_character`: `∑_{k < 2N} E (60 k y)` is `2N` if `2N ∣ y` and `0` if not.
* `leg_mul_gauss`: the reciprocity between a sum of `2N` terms and a sum of `|q|` terms,
  `(∑_{k < 2N} E (30 q k² - 60 m k)) · G = 2N ∑_{n < |q|} E (-c (2N n + m)²)`, where `c q = 30` and
  `G = ∑_{x < 2|q|N} E (-c x²)`. Complete the square in the double sum.
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Finset MathlibExt.PeriodicSum

variable {R : Type*} [CommRing R]

/-- `ω^x` as an element of `R`. -/
def E (ω : Rˣ) (x : ℤ) : R := ((ω ^ x : Rˣ) : R)

theorem E_add (ω : Rˣ) (x y : ℤ) : E ω (x + y) = E ω x * E ω y := by
  rw [E, zpow_add, Units.val_mul]; rfl

@[simp] theorem E_zero (ω : Rˣ) : E ω 0 = 1 := by simp [E]

/-- The root of unity `ω`, of the kind of `e^{πi/(60N)}`. -/
structure IsRoot (N : ℕ) (ω : Rˣ) : Prop where
  pos : 0 < N
  half : E ω (60 * N) = -1
  unit : ∀ k : ℤ, ¬ (N : ℤ) ∣ k → IsUnit (E ω (120 * k) - 1)

namespace IsRoot

variable {N : ℕ} {ω : Rˣ} (h : IsRoot N ω)

include h

theorem full : E ω (120 * N) = 1 := by
  rw [show (120 * N : ℤ) = 60 * N + 60 * N by ring, E_add, h.half]; ring

theorem periodic : Function.Periodic (E ω) (120 * N) := fun x => by rw [E_add, h.full, mul_one]

theorem E_eq {x y : ℤ} (hxy : (120 * N : ℤ) ∣ x - y) : E ω x = E ω y := eq_of_dvd h.periodic hxy

/-- The character sum. -/
theorem sum_character (y : ℤ) :
    ∑ k ∈ range (2 * N), E ω (60 * k * y) = if (2 * N : ℤ) ∣ y then (2 * N : R) else 0 := by
  have hpow : ∀ k : ℕ, E ω (60 * k * y) = E ω (60 * y) ^ k := fun k => by
    rw [E, E, ← Units.val_pow_eq_pow_val, ← zpow_natCast, ← zpow_mul]; congr 2; ring
  split_ifs with hy
  · obtain ⟨c, rfl⟩ := hy
    have h1 : ∀ k ∈ range (2 * N), E ω (60 * k * (2 * N * c)) = 1 := fun k _ =>
      (h.E_eq (y := 0) ⟨k * c, by ring⟩).trans (E_zero ω)
    rw [sum_congr rfl h1]
    simp
  · simp only [hpow]
    have hgeom : (E ω (60 * y) - 1) * ∑ k ∈ range (2 * N), E ω (60 * y) ^ k = 0 := by
      rw [mul_geom_sum, ← hpow, h.E_eq (y := 0) ⟨y, by push_cast; ring⟩, E_zero, sub_self]
    by_cases hN : (N : ℤ) ∣ y
    · obtain ⟨c, rfl⟩ := hN
      have hodd : c % 2 = 1 := by
        by_contra h2
        exact hy ⟨c / 2, by
          have : c = 2 * (c / 2) := by omega
          linear_combination (N : ℤ) * this⟩
      have hm : E ω (60 * (N * c)) = -1 := by
        rw [← h.half]
        exact h.E_eq ⟨c / 2, by
          have : c = 2 * (c / 2) + 1 := by omega
          linear_combination (60 * N : ℤ) * this⟩
      rw [hm, neg_one_geom_sum, if_pos (even_two_mul N)]
    · have hu := h.unit y hN
      rw [show (120 * y : ℤ) = 60 * y + 60 * y by ring, E_add,
        show E ω (60 * y) * E ω (60 * y) - 1 = (E ω (60 * y) - 1) * (E ω (60 * y) + 1) by ring] at hu
      exact (isUnit_of_mul_isUnit_left hu).mul_right_eq_zero.mp hgeom

/-- `E (a x² + b x)` has period `L` when `120N` divides `2aL`, `aL²` and `bL`. -/
theorem quad_periodic {a b L : ℤ} (h1 : (120 * N : ℤ) ∣ 2 * a * L) (h2 : (120 * N : ℤ) ∣ a * L ^ 2)
    (h3 : (120 * N : ℤ) ∣ b * L) : Function.Periodic (fun x => E ω (a * x ^ 2 + b * x)) L :=
  fun x => h.E_eq (by
    convert ((h1.mul_right x).add h2).add h3 using 1
    ring)

/-- **Reciprocity** between a sum of `2N` terms and a sum of `p` terms, for `c q = 30`, `q = ± p`. -/
theorem leg_mul_gauss {c q s : ℤ} {p : ℕ} (hcq : c * q = 30) (hq : (p : ℤ) = s * q)
    (hp : 0 < p) (m : ℤ) :
    (∑ k ∈ range (2 * N), E ω (30 * q * k ^ 2 - 60 * m * k)) *
        ∑ x ∈ range (p * (2 * N)), E ω (-c * x ^ 2)
      = 2 * N * ∑ n ∈ range p, E ω (-c * (2 * N * n + m) ^ 2) := by
  have hN := h.pos
  have hL : 0 < p * (2 * N) := by positivity
  have hcp : c * p = 30 * s := by rw [hq]; linear_combination s * hcq
  have hper : ∀ b : ℤ, Function.Periodic (fun x => E ω (-c * x ^ 2 + 2 * c * b * x))
      ((p * (2 * N) : ℕ) : ℤ) := fun b => h.quad_periodic
    ⟨-s, by push_cast; linear_combination (-4 * N : ℤ) * hcp⟩
    ⟨-s * p * N, by push_cast; linear_combination (-4 * N ^ 2 * p : ℤ) * hcp⟩
    ⟨s * b, by push_cast; linear_combination (4 * b * N : ℤ) * hcp⟩
  have hper0 : Function.Periodic (fun x : ℤ => E ω (-c * x ^ 2)) ((p * (2 * N) : ℕ) : ℤ) := by
    simpa using hper 0
  calc _ = ∑ k ∈ range (2 * N), ∑ x ∈ range (p * (2 * N)),
        E ω (30 * q * k ^ 2 - 60 * m * k) * E ω (-c * (x + -(q * k)) ^ 2) := by
        rw [sum_mul]
        refine sum_congr rfl fun k _ => ?_
        rw [← mul_sum, sum_shift hL hper0]
    _ = ∑ x ∈ range (p * (2 * N)), ∑ k ∈ range (2 * N),
        E ω (-c * x ^ 2) * E ω (60 * k * (x + -m)) := by
        rw [sum_comm]
        refine sum_congr rfl fun x _ => sum_congr rfl fun k _ => ?_
        rw [← E_add, ← E_add]
        congr 1
        linear_combination (2 * x * k - q * k ^ 2 : ℤ) * hcq
    _ = ∑ x ∈ range (p * (2 * N)),
        E ω (-c * (x + -m + m) ^ 2) * if (2 * N : ℤ) ∣ x + -m then (2 * N : R) else 0 := by
        refine sum_congr rfl fun x _ => ?_
        rw [← mul_sum, h.sum_character, neg_add_cancel_right]
    _ = ∑ x ∈ range (p * (2 * N)),
        E ω (-c * ((x : ℤ) + m) ^ 2) * if (2 * N : ℤ) ∣ (x : ℤ) then (2 * N : R) else 0 := by
        refine sum_shift (f := fun x : ℤ => E ω (-c * (x + m) ^ 2) *
          if (2 * N : ℤ) ∣ x then (2 * N : R) else 0) hL (fun x => ?_) (-m)
        have h1 := hper0 (x + m)
        have h2 : (2 * N : ℤ) ∣ x + ((p * (2 * N) : ℕ) : ℤ) ↔ (2 * N : ℤ) ∣ x :=
          dvd_add_left ⟨p, by push_cast; ring⟩
        simp only [h2]
        rw [add_right_comm]
        exact congrArg (· * _) h1
    _ = _ := by
        rw [sum_range_mul (fun x : ℤ => E ω (-c * (x + m) ^ 2) *
          if (2 * N : ℤ) ∣ x then (2 * N : R) else 0), mul_sum]
        refine sum_congr rfl fun n _ => ?_
        rw [sum_eq_single 0]
        · rw [if_pos ⟨n, by push_cast; ring⟩]
          push_cast
          rw [add_zero, mul_comm]
        · intro i hi h0
          rw [if_neg, mul_zero]
          intro hd
          have hd2 : (2 * N : ℤ) ∣ i := by
            have := (dvd_add_right (a := (2 * N : ℤ)) (b := ((2 * N : ℕ) : ℤ) * n)
              ⟨n, by push_cast; ring⟩).mp hd
            exact this
          have := Nat.le_of_dvd (Nat.pos_of_ne_zero h0) (by exact_mod_cast hd2)
          exact absurd (mem_range.mp hi) (not_lt.mpr this)
        · intro h0
          exact absurd (mem_range.mpr (by positivity)) h0

end IsRoot

end MathlibExt.PoincareSphere
