import QOU.BraidsAndKnots.HeckeWordTransferAllLengths
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Logic.Equiv.Fin.Basic

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeWordTransferBraid`

The transfer step of `HeckeWordTransferAllLengths` satisfies the **braid relation**, and for the
symmetric group with its descent weights the steps are Hecke generators, for any number of
strands.

## Results

* `step_braid` (any group, any `[CommRing R]`): if `s t s = t s t`, `s² = t² = 1`, the weights
  `d`, `e` of the two letters are idempotent and satisfy five exchange identities, then
  `T_s T_t T_s = T_t T_s T_t` on every coefficient function.
* `descent` and `perm_step_quadratic`: on `Equiv.Perm (Fin n)`, the letter for the
  transposition of positions `i ≠ j` with weight `[g j < g i]` satisfies `T² = 1 + h T`.
* `perm_step_braid`: for distinct positions `i, j, k`, the letters for `(i j)` and `(j k)`
  satisfy the braid relation.
* `perm_step_comm`: for disjoint pairs `{i, j}`, `{k, l}`, the letters commute.

With adjacent positions these are the quadratic, braid and far-commutation relations of the
Iwahori–Hecke algebra `H_n(q)`, so the steps give an action of `H_n(q)` on `Perm (Fin n) → R`.

The descent weight `[g j < g i]` is the right descent of `g` at the pair `(i, j)`: for adjacent
positions, `g · (i j)` is shorter than `g` exactly when `g j < g i`.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeWordTransferBraid

open QOU.BraidsAndKnots.HeckeWordTransferAllLengths

variable {G R : Type*} [Group G] [CommRing R]

/-- **Braid relation for the transfer step.** Five identities on the descent weights, with
`s t s = t s t` and `s² = t² = 1`, give `T_s T_t T_s = T_t T_s T_t`. -/
theorem step_braid (h : R) (a b : Letter G R)
    (hsa : a.s * a.s = 1) (hsb : b.s * b.s = 1)
    (hrel : a.s * b.s * a.s = b.s * a.s * b.s)
    (hida : ∀ g, a.d g * a.d g = a.d g) (hidb : ∀ g, b.d g * b.d g = b.d g)
    (e1 : ∀ g, a.d (g * a.s * b.s) = b.d g)
    (e2 : ∀ g, b.d (g * a.s) = a.d (g * b.s))
    (e3 : ∀ g, b.d (g * a.s) * a.d (g * a.s) + a.d g * b.d g = b.d g * b.d (g * a.s))
    (e4 : ∀ g, b.d (g * b.s * a.s) = a.d g)
    (e5 : ∀ g, a.d g * a.d (g * b.s) = a.d (g * b.s) * b.d (g * b.s) + b.d g * a.d g)
    (x : G → R) (g : G) :
    step h a (step h b (step h a x)) g = step h b (step h a (step h b x)) g := by
  simp only [step]
  have k1 : g * a.s * a.s = g := by rw [mul_assoc, hsa, mul_one]
  have k2 : g * b.s * b.s = g := by rw [mul_assoc, hsb, mul_one]
  have k3 : g * a.s * b.s * a.s = g * b.s * a.s * b.s := by
    simp only [mul_assoc]; rw [← mul_assoc a.s, hrel]; simp only [mul_assoc]
  rw [k1, k2, k3, e1 g, e4 g]
  have i1 := hida g
  have i2 := hidb g
  linear_combination (h ^ 2 * x (g * a.s)) * e3 g + (h ^ 2 * x (g * b.s)) * e5 g
    + (h * x g) * e2 g + (h ^ 3 * x g * b.d g) * i1 - (h ^ 3 * x g * a.d g) * i2

/-! ## The symmetric group -/

variable {n : ℕ}

/-- The letter for the transposition of positions `i, j` with descent weight `[g j < g i]`. -/
def descent (i j : Fin n) : Letter (Equiv.Perm (Fin n)) R where
  s := Equiv.swap i j
  d := fun g => if g j < g i then 1 else 0

theorem descent_d (i j : Fin n) (g : Equiv.Perm (Fin n)) :
    (descent i j : Letter _ R).d g = if g j < g i then 1 else 0 := rfl

theorem descent_s (i j : Fin n) : (descent i j : Letter _ R).s = Equiv.swap i j := rfl

/-- **Quadratic relation on `Perm (Fin n)`.** For `i ≠ j`, `T² = 1 + h T`. -/
theorem perm_step_quadratic (h : R) (i j : Fin n) (hij : i ≠ j)
    (x : Equiv.Perm (Fin n) → R) (g : Equiv.Perm (Fin n)) :
    step h (descent i j) (step h (descent i j) x) g = x g + h * step h (descent i j) x g := by
  refine step_quadratic h (descent i j) ?_ ?_ ?_ x g
  · simp [descent_s]
  · intro g
    have hne : g i ≠ g j := fun e => hij (g.injective e)
    simp only [descent_d, descent_s, Equiv.Perm.mul_apply, Equiv.swap_apply_left,
      Equiv.swap_apply_right]
    rcases lt_or_gt_of_ne hne with hl | hl
    · simp [hl, not_lt.mpr hl.le]
    · simp [hl, not_lt.mpr hl.le]
  · intro g; simp only [descent_d]; split_ifs <;> simp

/-- **Braid relation on `Perm (Fin n)`.** For distinct positions `i, j, k`, the letters for
`(i j)` and `(j k)` satisfy `T₁ T₂ T₁ = T₂ T₁ T₂`. -/
theorem perm_step_braid (h : R) (i j k : Fin n) (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k)
    (x : Equiv.Perm (Fin n) → R) (g : Equiv.Perm (Fin n)) :
    step h (descent i j) (step h (descent j k) (step h (descent i j) x)) g =
      step h (descent j k) (step h (descent i j) (step h (descent j k) x)) g := by
  have s1 : Equiv.swap i j k = k := Equiv.swap_apply_of_ne_of_ne hik.symm hjk.symm
  have s2 : Equiv.swap j k i = i := Equiv.swap_apply_of_ne_of_ne hij hik
  have hrel : Equiv.swap i j * Equiv.swap j k * Equiv.swap i j =
      Equiv.swap j k * Equiv.swap i j * Equiv.swap j k := by
    ext m
    simp only [Equiv.Perm.mul_apply]
    by_cases m1 : m = i
    · rw [m1]; simp [s1, s2]
    by_cases m2 : m = j
    · rw [m2]; simp [s1, s2]
    by_cases m3 : m = k
    · rw [m3]; simp [s1, s2]
    simp [Equiv.swap_apply_of_ne_of_ne m1 m2, Equiv.swap_apply_of_ne_of_ne m2 m3]
  -- the five exchange identities, reduced to the relative order of `g i, g j, g k`
  have key : ∀ g : Equiv.Perm (Fin n), ∀ P : Prop,
      ((g i < g j ∨ g j < g i) → (g j < g k ∨ g k < g j) → (g i < g k ∨ g k < g i) → P) → P := by
    intro g P hP
    exact hP (lt_or_gt_of_ne fun e => hij (g.injective e))
      (lt_or_gt_of_ne fun e => hjk (g.injective e)) (lt_or_gt_of_ne fun e => hik (g.injective e))
  refine step_braid h (descent i j) (descent j k) (by simp [descent_s]) (by simp [descent_s])
    hrel ?_ ?_ ?_ ?_ ?_ ?_ ?_ x g
  · intro g; simp only [descent_d]; split_ifs <;> simp
  · intro g; simp only [descent_d]; split_ifs <;> simp
  · intro g; simp [descent_d, descent_s, s1, s2]
  · intro g; simp [descent_d, descent_s, s1, s2]
  · intro g
    simp only [descent_d, descent_s, Equiv.Perm.mul_apply, Equiv.swap_apply_left,
      Equiv.swap_apply_right, s1]
    apply key g; intro h1 h2 h3
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3 <;>
      simp [h1, h2, h3, not_lt.mpr h1.le, not_lt.mpr h2.le, not_lt.mpr h3.le] <;> omega
  · intro g; simp [descent_d, descent_s, s1, s2]
  · intro g
    simp only [descent_d, descent_s, Equiv.Perm.mul_apply, Equiv.swap_apply_left,
      Equiv.swap_apply_right, s2]
    apply key g; intro h1 h2 h3
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3 <;>
      simp [h1, h2, h3, not_lt.mpr h1.le, not_lt.mpr h2.le, not_lt.mpr h3.le] <;> omega

/-- **Far commutation on `Perm (Fin n)`.** For disjoint pairs `{i, j}` and `{k, l}`, the letters
for `(i j)` and `(k l)` commute. -/
theorem perm_step_comm (h : R) (i j k l : Fin n)
    (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l)
    (x : Equiv.Perm (Fin n) → R) (g : Equiv.Perm (Fin n)) :
    step h (descent i j) (step h (descent k l) x) g =
      step h (descent k l) (step h (descent i j) x) g := by
  have hc : Equiv.swap i j * Equiv.swap k l = Equiv.swap k l * Equiv.swap i j := by
    ext m
    simp only [Equiv.Perm.mul_apply, Equiv.swap_apply_def]
    split_ifs <;> simp_all
  have a1 := Equiv.swap_apply_of_ne_of_ne hik.symm hjk.symm
  have a2 := Equiv.swap_apply_of_ne_of_ne hil.symm hjl.symm
  have a3 := Equiv.swap_apply_of_ne_of_ne hik hil
  have a4 := Equiv.swap_apply_of_ne_of_ne hjk hjl
  simp only [step, descent, Equiv.Perm.mul_apply, a1, a2, a3, a4, mul_assoc, hc]
  ring

end QOU.BraidsAndKnots.HeckeWordTransferBraid
