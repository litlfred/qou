/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Sums of a periodic function over one period

For `f : ℤ → M` with period `L` the sum `∑_{j < L} f j` does not change when `j` is replaced by
`j + c`, by `-j`, or by `n j` with `n` invertible modulo `L`. A sum over `a b` consecutive integers
splits into the classes modulo `b`.
-/

set_option autoImplicit false

namespace MathlibExt.PeriodicSum

open Finset

variable {M : Type*} [AddCommMonoid M]

/-- A function with period `L` depends only on the class modulo `L`. -/
theorem eq_of_dvd {β : Type*} {f : ℤ → β} {L : ℤ} (hf : Function.Periodic f L) {x y : ℤ}
    (h : L ∣ x - y) : f x = f y := by
  obtain ⟨c, hc⟩ := h
  rw [show x = y + c * L by linear_combination hc]
  exact hf.int_mul c y

/-- Replacing `j` by `σ j`, where `σ` is invertible modulo `L`, does not change the sum. -/
theorem sum_comp {f : ℤ → M} {L : ℕ} (hL : 0 < L) (hf : Function.Periodic f L) (σ τ : ℤ → ℤ)
    (h1 : ∀ x y : ℤ, (L : ℤ) ∣ x - y → (L : ℤ) ∣ σ x - σ y)
    (h2 : ∀ x y : ℤ, (L : ℤ) ∣ x - y → (L : ℤ) ∣ τ x - τ y)
    (h3 : ∀ x, (L : ℤ) ∣ τ (σ x) - x) (h4 : ∀ x, (L : ℤ) ∣ σ (τ x) - x) :
    ∑ j ∈ range L, f (σ j) = ∑ j ∈ range L, f j := by
  have hL' : (0 : ℤ) < L := by exact_mod_cast hL
  have hr : ∀ x : ℤ, (((x % L).toNat : ℕ) : ℤ) = x % L := fun x =>
    Int.toNat_of_nonneg (Int.emod_nonneg _ hL'.ne')
  have hd : ∀ x : ℤ, (L : ℤ) ∣ x % L - x := fun x =>
    ⟨-(x / L), by linear_combination Int.emod_add_mul_ediv x L⟩
  have hlt : ∀ x : ℤ, (x % L).toNat < L := fun x => by
    have := Int.emod_lt_of_pos x hL'
    have := hr x
    omega
  have huniq : ∀ a b : ℕ, a < L → b < L → (L : ℤ) ∣ (a : ℤ) - b → a = b := fun a b ha hb h => by
    obtain ⟨c, hc⟩ := h
    have h5 : c = 0 := by
      by_contra h0
      rcases lt_or_gt_of_ne h0 with h | h <;> nlinarith
    rw [h5] at hc
    omega
  refine sum_nbij' (fun j => (σ j % L).toNat) (fun j => (τ j % L).toNat)
    (fun j _ => mem_range.mpr (hlt _)) (fun j _ => mem_range.mpr (hlt _)) ?_ ?_ ?_
  · intro j hj
    refine huniq _ _ (hlt _) (mem_range.mp hj) ?_
    rw [hr, hr]
    have := (dvd_add (hd (τ (σ j % L))) (h2 _ _ (hd (σ j)))).add (h3 j)
    convert this using 1
    ring
  · intro j hj
    refine huniq _ _ (hlt _) (mem_range.mp hj) ?_
    rw [hr, hr]
    have := (dvd_add (hd (σ (τ j % L))) (h1 _ _ (hd (τ j)))).add (h4 j)
    convert this using 1
    ring
  · intro j _
    rw [hr]
    exact (eq_of_dvd hf (hd (σ j))).symm

theorem sum_shift {f : ℤ → M} {L : ℕ} (hL : 0 < L) (hf : Function.Periodic f L) (c : ℤ) :
    ∑ j ∈ range L, f (j + c) = ∑ j ∈ range L, f j :=
  sum_comp hL hf (· + c) (· - c) (fun x y h => by simpa using h) (fun x y h => by simpa using h)
    (fun x => by simp) fun x => by simp

theorem sum_neg {f : ℤ → M} {L : ℕ} (hL : 0 < L) (hf : Function.Periodic f L) :
    ∑ j ∈ range L, f (-j) = ∑ j ∈ range L, f j :=
  sum_comp hL hf (- ·) (- ·) (fun x y h => by rw [← dvd_neg]; convert h using 1; ring)
    (fun x y h => by rw [← dvd_neg]; convert h using 1; ring) (fun x => by simp) fun x => by simp

theorem sum_mul_unit {f : ℤ → M} {L : ℕ} (hL : 0 < L) (hf : Function.Periodic f L) {n n' : ℤ}
    (h : (L : ℤ) ∣ n * n' - 1) : ∑ j ∈ range L, f (n * j) = ∑ j ∈ range L, f j :=
  sum_comp hL hf (n * ·) (n' * ·)
    (fun x y hxy => by simpa [mul_sub] using hxy.mul_left n)
    (fun x y hxy => by simpa [mul_sub] using hxy.mul_left n')
    (fun x => by convert h.mul_right x using 1; ring) fun x => by convert h.mul_right x using 1; ring

/-- The integers below `a b`, sorted by their class modulo `b`. -/
theorem sum_range_mul (f : ℤ → M) (a b : ℕ) :
    ∑ j ∈ range (a * b), f j = ∑ t ∈ range a, ∑ i ∈ range b, f (b * t + i) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [sum_range_succ, ← ih, Nat.succ_mul, sum_range_add]
    refine congrArg _ (sum_congr rfl fun i _ => congrArg f ?_)
    push_cast; ring

/-- One period `2N`, folded at `0` and at `N`. -/
theorem sum_fold {f : ℤ → M} {N : ℕ} (hN : 0 < N) (hf : Function.Periodic f ((2 * N : ℕ) : ℤ)) :
    ∑ j ∈ range (2 * N), f j = f 0 + f N + ∑ k ∈ Ico 1 N, (f k + f (-k)) := by
  have h1 : ∀ g : ℕ → M, ∑ j ∈ range N, g j = g 0 + ∑ k ∈ Ico 1 N, g k := fun g => by
    rw [range_eq_Ico, sum_eq_sum_Ico_succ_bot hN]
  have h2 : ∑ k ∈ Ico 1 N, f (N + k) = ∑ k ∈ Ico 1 N, f (-k) := by
    refine sum_nbij' (fun k => N - k) (fun k => N - k) ?_ ?_ ?_ ?_ ?_ <;> intro k hk <;>
      simp only [mem_Ico] at hk ⊢ <;> try omega
    refine eq_of_dvd hf ⟨1, ?_⟩
    push_cast [Nat.cast_sub hk.2.le]
    ring
  rw [two_mul, sum_range_add, h1, h1, sum_add_distrib, ← h2]
  push_cast
  rw [add_zero]
  exact add_add_add_comm _ _ _ _

/-- **The Chinese remainder theorem for sums**, with moduli `2`, `3` and `5`. -/
theorem sum_range_thirty {R : Type*} [CommSemiring R] {u v w : ℤ → R} (hu : Function.Periodic u 2)
    (hv : Function.Periodic v 3) (hw : Function.Periodic w 5) :
    ∑ t ∈ range 30, u t * v t * w t
      = (∑ t ∈ range 2, u t) * (∑ t ∈ range 3, v t) * ∑ t ∈ range 5, w t := by
  have h : ∀ t ∈ range 30, u t * v t * w t
      = u ((t % 2 : ℕ) : ℤ) * v ((t % 3 : ℕ) : ℤ) * w ((t % 5 : ℕ) : ℤ) := fun t _ => by
    rw [eq_of_dvd hu (x := t) (y := ((t % 2 : ℕ) : ℤ)) (by omega),
      eq_of_dvd hv (x := t) (y := ((t % 3 : ℕ) : ℤ)) (by omega),
      eq_of_dvd hw (x := t) (y := ((t % 5 : ℕ) : ℤ)) (by omega)]
  rw [sum_congr rfl h]
  simp only [sum_range_succ, sum_range_zero, Nat.reduceMod]
  ring

end MathlibExt.PeriodicSum
