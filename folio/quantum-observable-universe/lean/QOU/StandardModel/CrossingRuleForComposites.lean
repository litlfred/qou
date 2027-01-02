/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# One crossing rule for strands and for bodies made of strands

In a braided category the crossing of a body is fixed by the crossings of its parts.

* `crossing_of_copy`: bodies isomorphic to `X` and `Y` cross as `X` and `Y` do.
* `hecke_of_copy`: a body isomorphic to a strand whose crossing satisfies
  `(β - a)(β - b) = 0` satisfies the same relation.
* `shifted_letters_braid`: for Hecke letters `s`, `t`, the shifted letters `s - k`, `t - k` satisfy
  the braid relation exactly when `k (k - h) (s - t) = 0`.
* `unlike_letter_braid`: the same condition for two like strands and one unlike strand, when like
  strands cross by `s` and unlike ones by `s - k`.
* `unlike_between_braid`: with the unlike strand in the middle, and letters `s - k`, `s - l` for the
  two orders, the condition is `k l (s - t) = 0`.
* `unlike_letter_eq_like`: for one letter in both orders, `k = l`, this forces `k h (s - t) = 0`, and
  `k = 0` is the only letter left.
* `ordered_letters`: `k = 0`, `l = h` meets all conditions: `s` in one order and `s⁻¹` in the other.
* `mixed_letter_braid`: for the mixed letter, `2 k = h`, the relation forces `h² (s - t) = 0`.

The algebra is over a commutative ring, and nothing is divided by `2`.
-/

namespace QOU.StandardModel.CrossingRuleForComposites

open CategoryTheory MonoidalCategory

section Category

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- **Copies cross alike.** The crossing of `X'` and `Y'` is that of `X` and `Y`, carried over by the
isomorphisms. -/
theorem crossing_of_copy {X X' Y Y' : C} (f : X' ≅ X) (g : Y' ≅ Y) :
    (β_ X' Y').hom = (f.hom ⊗ₘ g.hom) ≫ (β_ X Y).hom ≫ (g.inv ⊗ₘ f.inv) := by
  rw [← Category.assoc, BraidedCategory.braiding_naturality, Category.assoc]
  simp

/-- **Operators on the states do not change the crossing.** -/
theorem crossing_commutes {X : C} (f : X ⟶ X) :
    (f ⊗ₘ f) ≫ (β_ X X).hom = (β_ X X).hom ≫ (f ⊗ₘ f) :=
  BraidedCategory.braiding_naturality f f

/-- **A copy of a Hecke strand is a Hecke strand**, with the same two numbers `a` and `b`. -/
theorem hecke_of_copy {R : Type*} [CommRing R] [Preadditive C] [CategoryTheory.Linear R C] {X X' : C}
    (f : X' ≅ X) {a b : R}
    (h : ((β_ X X).hom - a • 𝟙 (X ⊗ X)) ≫ ((β_ X X).hom - b • 𝟙 (X ⊗ X)) = 0) :
    ((β_ X' X').hom - a • 𝟙 (X' ⊗ X')) ≫ ((β_ X' X').hom - b • 𝟙 (X' ⊗ X')) = 0 := by
  have e : ∀ c : R, (β_ X' X').hom - c • 𝟙 (X' ⊗ X') =
      (f.hom ⊗ₘ f.hom) ≫ ((β_ X X).hom - c • 𝟙 (X ⊗ X)) ≫ (f.inv ⊗ₘ f.inv) := fun c => by
    rw [crossing_of_copy f f]
    simp [Preadditive.comp_sub, Preadditive.sub_comp]
  have i : (f.inv ⊗ₘ f.inv) ≫ (f.hom ⊗ₘ f.hom) = 𝟙 (X ⊗ X) := by simp
  rw [e a, e b]
  simp only [Category.assoc]
  rw [reassoc_of% i, reassoc_of% h]
  simp

end Category

section Letters

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {s t : A} {h : R}

/-- The defect of the braid relation for shifted letters. -/
theorem shifted_letters_defect (k : R) (hs : s * s = h • s + 1) (ht : t * t = h • t + 1)
    (hb : s * t * s = t * s * t) :
    (s - k • (1 : A)) * (t - k • (1 : A)) * (s - k • (1 : A)) -
      (t - k • (1 : A)) * (s - k • (1 : A)) * (t - k • (1 : A)) =
      (k * (k - h)) • (s - t) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hs, ht, hb]
  module

/-- **Which shifted letters are crossings**: exactly those with `k (k - h) (s - t) = 0`. Over a
domain, with `s ≠ t` and no torsion, this leaves `k = 0` (the letter `s`) and `k = h` (`s⁻¹`). -/
theorem shifted_letters_braid (k : R) (hs : s * s = h • s + 1) (ht : t * t = h • t + 1)
    (hb : s * t * s = t * s * t) :
    (s - k • (1 : A)) * (t - k • (1 : A)) * (s - k • (1 : A)) =
      (t - k • (1 : A)) * (s - k • (1 : A)) * (t - k • (1 : A)) ↔
      (k * (k - h)) • (s - t) = 0 := by
  rw [← sub_eq_zero, shifted_letters_defect k hs ht hb]

/-- **Two like strands and one unlike strand.** Like strands cross by `s`, unlike ones by the
shifted letter. The two ways to sort the three strands agree under the same condition. -/
theorem unlike_letter_braid (k : R) (hs : s * s = h • s + 1) (ht : t * t = h • t + 1)
    (hb : s * t * s = t * s * t) :
    s * (t - k • (1 : A)) * (s - k • (1 : A)) = (t - k • (1 : A)) * (s - k • (1 : A)) * t ↔
      (k * (k - h)) • (s - t) = 0 := by
  have e : s * (t - k • (1 : A)) * (s - k • (1 : A)) -
      (t - k • (1 : A)) * (s - k • (1 : A)) * t = (k * (k - h)) • (s - t) := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hs, ht, hb]
    module
  rw [← sub_eq_zero, e]

/-- **An unlike strand between two like ones.** The pair crosses by `s - k` in one order and by
`s - l` in the other. The condition is `k l (s - t) = 0`. -/
theorem unlike_between_braid (k l : R) (hb : s * t * s = t * s * t) :
    (s - k • (1 : A)) * t * (s - l • (1 : A)) = (t - l • (1 : A)) * s * (t - k • (1 : A)) ↔
      (k * l) • (s - t) = 0 := by
  have e : (s - k • (1 : A)) * t * (s - l • (1 : A)) -
      (t - l • (1 : A)) * s * (t - k • (1 : A)) = -((k * l) • (s - t)) := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hb]
    module
  rw [← sub_eq_zero, e, neg_eq_zero]

/-- **One kind always in front.** The letters `s` in one order of an unlike pair and `s - h = s⁻¹` in
the other meet all three conditions: `k (k - h) = 0`, `l (l - h) = 0` and `k l = 0`. That these are
the braid relations is `unlike_letter_braid` (for `k` and for `l`) and `unlike_between_braid`. -/
theorem ordered_letters (s t : A) (h : R) :
    ((0 : R) * (0 - h)) • (s - t) = 0 ∧ (h * (h - h)) • (s - t) = 0 ∧ ((0 : R) * h) • (s - t) = 0 := by
  simp

/-- **One letter for all pairs.** If like strands cross by `s` and every unlike pair, in either
order, crosses by `s - k`, then the two braid relations together force `k h (s - t) = 0`. So where
`h` is a unit and `s ≠ t` has no torsion, `k = 0`: unlike strands cross by `s` too. -/
theorem unlike_letter_eq_like (k : R) (hs : s * s = h • s + 1) (ht : t * t = h • t + 1)
    (hb : s * t * s = t * s * t)
    (h1 : s * (t - k • (1 : A)) * (s - k • (1 : A)) =
      (t - k • (1 : A)) * (s - k • (1 : A)) * t)
    (h2 : (s - k • (1 : A)) * t * (s - k • (1 : A)) =
      (t - k • (1 : A)) * s * (t - k • (1 : A))) :
    (k * h) • (s - t) = 0 := by
  have e1 := (unlike_letter_braid k hs ht hb).1 h1
  have e2 := (unlike_between_braid k k hb).1 h2
  have : k * h = k * k - k * (k - h) := by ring
  rw [this, sub_smul, e1, e2, sub_zero]

/-- **The mixed letter is not a crossing** unless `h²` kills the difference of the two letters. Here
`2 k = h`. -/
theorem mixed_letter_braid (k : R) (hk : 2 * k = h) (hs : s * s = h • s + 1)
    (ht : t * t = h • t + 1) (hb : s * t * s = t * s * t)
    (hm : s * (t - k • (1 : A)) * (s - k • (1 : A)) = (t - k • (1 : A)) * (s - k • (1 : A)) * t) :
    h ^ 2 • (s - t) = 0 := by
  have e := (unlike_letter_braid k hs ht hb).1 hm
  have : h ^ 2 = -4 * (k * (k - h)) := by subst hk; ring
  rw [this, mul_smul, e, smul_zero]

end Letters

end QOU.StandardModel.CrossingRuleForComposites
