import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Algebra.Ring.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# `QOU.BraidsAndKnots.HeckeWordTransferAllLengths`

Word-length induction for the `h`-adic filtration: statements for **every** word length `L`
and every group, proved one letter at a time (no enumeration).

A Hecke-type algebra with basis `T_g` (`g` in a group `G`) acts on coefficient functions
`x : G → R` by right multiplication. For a generator with underlying group element `s` and
"descent weight" `d : G → R`, right multiplication by the generator is the transfer step
`(x · T)(g) = x (g s) + h · d g · x g`.
For the Iwahori–Hecke algebra of the symmetric group with `T² = 1 + h T`, `s` is an adjacent
transposition, `d g = 1` if `g s` is shorter than `g` and `0` otherwise for `T`, and `d - 1`
for `T⁻¹ = T - h`. Nothing below uses more than the shape of the step, so the results hold for
any number of strands.

## Results (all word lengths, generic `[CommRing R]`, any group `G`)

* `eval_filtration_zero`: `eval w = δ_{perm w} + h • r`. Modulo `h` a word is its permutation.
  For a pure braid word (`perm w = 1`) this is `eval w - 1 ∈ h · A`.
* `eval_filtration_one`: `eval w = δ_{perm w} + h • firstOrder w + h² • r`, where `firstOrder`
  is the sum over the letters of the word of (descent weight at that letter) × (the word with
  that letter deleted, modulo `h`). So a word with `perm w = 1` and `firstOrder w = 0` has
  `eval w - 1 ∈ h² · A`.
* `step_quadratic`: if `s² = 1`, `d g + d (g s) = 1` and `d g · d g = d g`, the step satisfies
  the Hecke quadratic relation `T² = 1 + h T`.
* `functional_filtration_one`: for an additive homogeneous functional `τ`,
  `τ (eval w) = τ δ_{perm w} + h τ (firstOrder w) + h² τ r`.

Words are lists with the **last-applied letter first**.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeWordTransferAllLengths

variable {G R : Type*} [Group G] [DecidableEq G] [CommRing R]

/-- A generator: its group element `s` and its descent weight `d`. -/
structure Letter (G R : Type*) where
  /-- Underlying group element. -/
  s : G
  /-- Descent weight (coefficient of `h · T_g` in `T_g · T`). -/
  d : G → R

/-- Translate a coefficient function: `(shift s x) g = x (g s)`. -/
def shift (s : G) (x : G → R) : G → R := fun g => x (g * s)

/-- Right multiplication by a generator: `(x · T)(g) = x (g s) + h · d g · x g`. -/
def step (h : R) (a : Letter G R) (x : G → R) : G → R :=
  fun g => x (g * a.s) + h * (a.d g * x g)

/-- Basis vector `δ_p`. -/
def basis (p : G) : G → R := fun g => if g = p then 1 else 0

/-- Evaluate a word (last-applied letter first) starting from `δ_1`. -/
def eval (h : R) : List (Letter G R) → (G → R)
  | [] => basis 1
  | a :: w => step h a (eval h w)

/-- The underlying group element of a word. -/
def perm : List (Letter G R) → G
  | [] => 1
  | a :: w => perm w * a.s⁻¹

/-- First-order part: sum over letters of (descent weight there) × (word with that letter
deleted, modulo `h`). -/
def firstOrder : List (Letter G R) → (G → R)
  | [] => 0
  | a :: w => fun g => firstOrder w (g * a.s) + a.d g * basis (perm w) g

theorem basis_shift (p s g : G) :
    (basis p : G → R) (g * s) = basis (p * s⁻¹) g := by
  unfold basis
  by_cases hg : g = p * s⁻¹
  · subst hg; simp
  · have : g * s ≠ p := fun hp => hg (by rw [← hp]; simp)
    simp [hg, this]

/-- **Filtration degree 0, every word length.** Modulo `h`, a word is its permutation. -/
theorem eval_filtration_zero (h : R) (w : List (Letter G R)) :
    ∃ r : G → R, ∀ g, eval h w g = basis (perm w) g + h * r g := by
  induction w with
  | nil => exact ⟨0, fun g => by simp [eval, perm]⟩
  | cons a w ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨fun g => r (g * a.s) + a.d g * eval h w g, fun g => ?_⟩
    simp only [eval, step, perm]
    rw [hr (g * a.s), basis_shift]
    ring

/-- **Filtration degree 1, every word length.**
`eval w = δ_{perm w} + h • firstOrder w + h² • r`. -/
theorem eval_filtration_one (h : R) (w : List (Letter G R)) :
    ∃ r : G → R, ∀ g,
      eval h w g = basis (perm w) g + h * firstOrder w g + h ^ 2 * r g := by
  induction w with
  | nil => exact ⟨0, fun g => by simp [eval, perm, firstOrder]⟩
  | cons a w ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨fun g => r (g * a.s) + a.d g * (firstOrder w g + h * r g), fun g => ?_⟩
    simp only [eval, step, perm, firstOrder]
    rw [hr (g * a.s), hr g, basis_shift]
    ring

/-- **Pure words are `1` modulo `h`** (every length, every number of strands). -/
theorem eval_pure_sub_one (h : R) (w : List (Letter G R)) (hw : perm w = 1) :
    ∃ r : G → R, ∀ g, eval h w g - basis 1 g = h * r g := by
  obtain ⟨r, hr⟩ := eval_filtration_zero h w
  exact ⟨r, fun g => by rw [hr g, hw]; ring⟩

/-- **Pure words with vanishing first-order part are `1` modulo `h²`** (every length). -/
theorem eval_pure_firstOrder_zero_sub_one (h : R) (w : List (Letter G R))
    (hw : perm w = 1) (h1 : ∀ g, firstOrder w g = 0) :
    ∃ r : G → R, ∀ g, eval h w g - basis 1 g = h ^ 2 * r g := by
  obtain ⟨r, hr⟩ := eval_filtration_one h w
  exact ⟨r, fun g => by rw [hr g, hw, h1 g]; ring⟩

omit [DecidableEq G] in
/-- **The step is a Hecke generator**: if `s² = 1`, exactly one of `g`, `g s` is a descent
(`d g + d (g s) = 1`) and `d` is idempotent, then `T² = 1 + h T`. -/
theorem step_quadratic (h : R) (a : Letter G R) (hs : a.s * a.s = 1)
    (hd : ∀ g, a.d g + a.d (g * a.s) = 1) (hidem : ∀ g, a.d g * a.d g = a.d g)
    (x : G → R) (g : G) :
    step h a (step h a x) g = x g + h * step h a x g := by
  simp only [step]
  rw [mul_assoc, hs, mul_one]
  linear_combination (h * x (g * a.s)) * hd g + (h ^ 2 * x g) * hidem g

/-- **Additive homogeneous functionals respect the expansion**:
`τ (eval w) = τ δ_{perm w} + h τ (firstOrder w) + h² τ r`. -/
theorem functional_filtration_one (h : R) (w : List (Letter G R))
    (τ : (G → R) → R) (hadd : ∀ x y, τ (x + y) = τ x + τ y)
    (hsmul : ∀ (c : R) x, τ (fun g => c * x g) = c * τ x) :
    ∃ r : G → R, τ (eval h w) =
      τ (basis (perm w)) + h * τ (firstOrder w) + h ^ 2 * τ r := by
  obtain ⟨r, hr⟩ := eval_filtration_one h w
  refine ⟨r, ?_⟩
  have hfun : eval h w =
      basis (perm w) + (fun g => h * firstOrder w g) + (fun g => h ^ 2 * r g) := by
    funext g; simp only [Pi.add_apply]; exact hr g
  rw [hfun, hadd, hadd, hsmul, hsmul]

end QOU.BraidsAndKnots.HeckeWordTransferAllLengths
