/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberPotential

/-!
# The periods of the coordinate forms over the eight curves

The changes of the primitives across the third sides are `α cA / 3 + β cB / 15`, with two numbers
`α, β` and two integral vectors `cA, cB`, moved by the permutations of the chambers. This file adds up
these changes along the eight curves (`sum_jump`): the curve `loop o false k` has the period
`β (a k - a 4)`, and the curve `loop o true k` has the period `± α (5 a k - Σ a)`, for the
form with the coefficients `a`, where the sign is the orientation.
-/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open QOU.Core.AngledGluing Finset Equiv

/-- Three times the coefficients of `α`. -/
def cA : Fin 5 → ℤ := ![-3, 2, 2, 1, -2]

/-- Fifteen times the coefficients of `β`. -/
def cB : Fin 5 → ℤ := ![6, -4, -4, 1, 1]

/-- The sign of the permutation of a chamber, from the table. -/
def sc (i : Fin 240) : ℤ :=
  ∏ x : Fin 5, ∏ y : Fin 5, if x < y ∧ pf i y < pf i x then -1 else 1

theorem sc_nb : ∀ e i, sc (nb e i) = sc i * (Perm.sign (std e) : ℤ) := by decide +kernel

theorem sn_eq (i : Fin 240) : sn i = sc i := by
  have hs : ∀ i, sc i * sc i = 1 := by decide +kernel
  have h1 : ∀ n i, dp i ≤ n → sn i * sc i = sn 0 * sc 0 := by
    intro n
    induction n with
    | zero => intro i h; rw [dp_zero i (by omega)]
    | succ n ih =>
      intro i h
      by_cases h0 : dp i = 0
      · rw [dp_zero i h0]
      · rw [← ih (nb (pa i) i) (by have := dp_parent i (by omega); omega), sn_nb, sc_nb]
        have h2 : ((Perm.sign (std (pa i)) : ℤ)) * (Perm.sign (std (pa i)) : ℤ) = 1 := by
          rw [← Units.val_mul, Int.units_mul_self]; rfl
        linear_combination -(sn i * sc i) * h2
  have h0 : sn 0 * sc 0 = 1 := by
    have h3 : ∀ g : Perm (Fin 5), (∀ j, g j = pf 0 j) → (Perm.sign g : ℤ) * sc 0 = 1 := by
      decide +kernel
    exact h3 (pm 0) fun _ => rfl
  have h2 := h1 (dp i) i le_rfl
  rw [h0] at h2
  linear_combination sc i * h2 - sn i * hs i

/-- The change across the third side for the coordinate `c` and the integral vector `w`. -/
def jz (w : Fin 5 → ℤ) (c : Fin 5) (i : Fin 240) : ℤ :=
  if sg i then -(sc i * ∑ j, if pf i j = c then w j else 0)
  else sc (nb 0 i) * ∑ j, if pf (nb 0 i) j = c then w j else 0

theorem sum_jz_A : ∀ o t k c, ∑ j ∈ range (len t),
    (if (leave o t k j).2 = 0 then jz cA c (leave o t k j).1 else 0) =
      if t then -(3 * (if o then -1 else 1) * (if c = k.castSucc then 4 else -1)) else 0 := by
  decide +kernel

theorem sum_jz_B : ∀ o t k c, ∑ j ∈ range (len t),
    (if (leave o t k j).2 = 0 then jz cB c (leave o t k j).1 else 0) =
      if t then 0 else -(15 * ((if c = k.castSucc then 1 else 0) - if c = 4 then 1 else 0)) := by
  decide +kernel

variable {K : Type*} [Field K] [CharZero K]

theorem jump_eq (α β : K) (a : Fin 5 → K) (i : Fin 240) :
    jump (fun j => α * (cA j / 3) + β * (cB j / 15)) a i =
      ∑ c, a c * (α / 3 * jz cA c i + β / 15 * jz cB c i) := by
  have h1 : ∀ i, height (fun j => α * (cA j / 3) + β * (cB j / 15)) a i =
      ∑ c, a c * (α / 3 * (sc i * ∑ j, if pf i j = c then cA j else 0 : ℤ) +
        β / 15 * (sc i * ∑ j, if pf i j = c then cB j else 0 : ℤ)) := fun i => by
    have h2 : ∀ w : Fin 5 → ℤ, ∀ c, ((∑ j, if pf i j = c then w j else 0 : ℤ) : K) =
        ∑ j, if pf i j = c then (w j : K) else 0 := fun w c => by push_cast; rfl
    have h3 : ∀ j, a (pm i j) = ∑ c, if pf i j = c then a c else 0 := fun j => by
      rw [sum_ite_eq, if_pos (mem_univ _)]; rfl
    simp only [Int.cast_mul, h2]
    rw [height, sn_eq]
    simp only [h3, sum_mul, mul_sum, ← sum_add_distrib]
    rw [sum_comm]
    refine sum_congr rfl fun c _ => sum_congr rfl fun j _ => ?_
    split
    · ring
    · ring
  rw [jump]
  cases h : sg i
  · rw [if_neg Bool.false_ne_true, h1]
    refine sum_congr rfl fun c _ => ?_
    simp only [jz, h, Bool.false_eq_true, if_false]
  · rw [if_pos rfl, h1, ← sum_neg_distrib]
    refine sum_congr rfl fun c _ => ?_
    simp only [jz, h, if_true, Int.cast_neg]
    ring

/-- **The periods.** -/
theorem sum_jump (α β : K) (a : Fin 5 → K) (o t : Bool) (k : Fin 4) :
    ∑ j ∈ range (len t), (if (leave o t k j).2 = 0 then
      jump (fun j => α * (cA j / 3) + β * (cB j / 15)) a (leave o t k j).1 else 0) =
      -if t then (if o then -1 else 1) * α * (5 * a k.castSucc - ∑ c, a c)
        else β * (a k.castSucc - a 4) := by
  have h1 : ∀ x : Fin 240 × Fin 3, (if x.2 = 0 then
      jump (fun j => α * (cA j / 3) + β * (cB j / 15)) a x.1 else 0) =
      ∑ c, a c * (α / 3 * ((if x.2 = 0 then jz cA c x.1 else 0 : ℤ) : K) +
        β / 15 * ((if x.2 = 0 then jz cB c x.1 else 0 : ℤ) : K)) := fun x => by
    split
    · exact jump_eq α β a x.1
    · simp
  simp only [h1]
  rw [sum_comm]
  have h2 : ∀ c, ∑ j ∈ range (len t), a c *
      (α / 3 * ((if (leave o t k j).2 = 0 then jz cA c (leave o t k j).1 else 0 : ℤ) : K) +
        β / 15 * ((if (leave o t k j).2 = 0 then jz cB c (leave o t k j).1 else 0 : ℤ) : K)) =
      a c * (α / 3 * ((if t then -(3 * (if o then -1 else 1) * (if c = k.castSucc then 4 else -1))
        else 0 : ℤ) : K) + β / 15 * ((if t then 0 else
          -(15 * ((if c = k.castSucc then 1 else 0) - if c = 4 then 1 else 0)) : ℤ) : K)) := fun c => by
    rw [← mul_sum, sum_add_distrib, ← mul_sum, ← mul_sum, ← sum_jz_A o t k c, ← sum_jz_B o t k c]
    push_cast
    rfl
  simp only [h2]
  have h3 : (3 : K) ≠ 0 := by norm_num
  have h5 : (15 : K) ≠ 0 := by norm_num
  cases t
  · have h4 : ∀ c, a c * (α / 3 * (((if (false : Bool) = true then
        -(3 * (if o then -1 else 1) * (if c = k.castSucc then 4 else -1)) else 0 : ℤ)) : K) +
        β / 15 * ((if (false : Bool) = true then 0 else
          -(15 * ((if c = k.castSucc then 1 else 0) - if c = 4 then 1 else 0)) : ℤ) : K)) =
        -(β * ((if c = k.castSucc then a c else 0) - if c = 4 then a c else 0)) := fun c => by
      simp only [Bool.false_eq_true, if_false]
      push_cast
      split <;> split <;> field_simp <;> ring
    simp only [h4]
    rw [sum_neg_distrib, ← mul_sum, sum_sub_distrib, sum_ite_eq', sum_ite_eq']
    simp
  · have h4 : ∀ c, a c * (α / 3 * (((if (true : Bool) = true then
        -(3 * (if o then -1 else 1) * (if c = k.castSucc then 4 else -1)) else 0 : ℤ)) : K) +
        β / 15 * ((if (true : Bool) = true then 0 else
          -(15 * ((if c = k.castSucc then 1 else 0) - if c = 4 then 1 else 0)) : ℤ) : K)) =
        -((if o then -1 else 1) * α * (5 * (if c = k.castSucc then a c else 0) - a c)) := fun c => by
      simp only [if_true]
      push_cast
      split <;> split <;> field_simp <;> ring
    simp only [h4]
    rw [sum_neg_distrib, ← mul_sum, sum_sub_distrib, ← mul_sum, sum_ite_eq']
    simp

end QOU.Brings.ChamberTable
