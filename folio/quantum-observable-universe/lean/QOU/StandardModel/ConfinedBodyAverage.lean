/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CrossingRuleForComposites
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Averages inside a confined body, and averages over the two directions

`P` is the idempotent of a body in the algebra of its strands. Everything is over a commutative ring.

* `inner_value_is_trace`: if the body has only scalar endomorphisms, `P T P = c P`, then `c` is the
  trace average of `T`: `τ (P T) = c τ (P)`. The average over the inside is forced.
* `direction_gap`: for one crossing `s` and its inverse `s - h` the two values differ by `h`, for
  every `P`. So the average over the inside never identifies the two directions of one crossing.
* `over_eq_under_iff`: a whole body passes over another as it passes under it exactly when their
  full turn is trivial. `neutral_over_eq_under`: this holds for a copy of the empty strand.
* `eq_of_mean_eq`: the mean of two maps is one of them only if they are equal.
* `label_over_ne_under`: two copies of a Hecke strand pass over and under alike only if `h = 0`.
* `affine_letters_braid`: letters `a + b s` satisfy the braid relation exactly when
  `a b (a + b h) (s - t) = 0`.
* `symmetriser_sq`: the sum over both ways to join two strands, `1 + q s`, is a multiple of a
  projection.
-/

namespace QOU.StandardModel.ConfinedBodyAverage

open CategoryTheory MonoidalCategory

section Inside

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- **The average over the inside of a body is forced.** Here `P` is idempotent, `P T P = c P`, and
`τ` is any function that respects scalars and is cyclic, in particular every trace. -/
theorem inner_value_is_trace (τ : A → R) (hsmul : ∀ (r : R) a, τ (r • a) = r * τ a)
    (hτ : ∀ a b, τ (a * b) = τ (b * a)) {P T : A} {c : R} (hP : P * P = P) (hT : P * T * P = c • P) : τ (P * T) = c * τ P := by
  have h1 : τ (P * T * P) = τ (P * T) := by rw [hτ, ← mul_assoc, hP]
  rw [← h1, hT, hsmul]

/-- **One crossing and its inverse differ by `h` inside every body.** -/
theorem direction_gap {P s : A} {h : R} (hP : P * P = P) :
    P * (s - h • (1 : A)) * P = P * s * P - h • P := by
  simp only [mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, mul_one, hP]

/-- The same for a pair of bodies with a label: only the constant changes, not the coefficient of
the crossing `S` of the two bodies. -/
theorem direction_gap_label {P s S : A} {a b h : R} (hP : P * P = P)
    (hs : P * s * P = a • P + b • S) :
    P * (s - h • (1 : A)) * P = (a - h) • P + b • S := by
  rw [direction_gap hP, hs]; module

end Inside

section Outside

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- **Over and under agree exactly when the full turn is trivial.** -/
theorem over_eq_under_iff (X Y : C) :
    (β_ X Y).hom = (β_ Y X).inv ↔ (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y) :=
  ((β_ Y X).comp_hom_eq_id).symm

/-- The empty strand passes over and under alike. -/
theorem unit_over_eq_under (Y : C) : (β_ (𝟙_ C) Y).hom = (β_ Y (𝟙_ C)).inv := by
  rw [over_eq_under_iff, braiding_tensorUnit_left, braiding_tensorUnit_right]
  simp

/-- **A neutral body passes over and under alike**, past every `Y`. Neutral means: a copy of the
empty strand. -/
theorem neutral_over_eq_under {B : C} (f : B ≅ 𝟙_ C) (Y : C) :
    (β_ B Y).hom = (β_ Y B).inv := by
  rw [over_eq_under_iff,
    CrossingRuleForComposites.crossing_of_copy f (Iso.refl Y),
    CrossingRuleForComposites.crossing_of_copy (Iso.refl Y) f]
  have e : ((Iso.refl Y).inv ⊗ₘ f.inv) ≫ ((Iso.refl Y).hom ⊗ₘ f.hom) = 𝟙 (Y ⊗ 𝟙_ C) := by simp
  simp only [Category.assoc]
  rw [reassoc_of% e, reassoc_of% ((over_eq_under_iff (𝟙_ C) Y).1 (unit_over_eq_under Y))]
  simp

end Outside

section Letters

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {s t : A} {h : R}

/-- **The mean of two values is one of them only if they are equal.** Here `m + m = a + b`. -/
theorem eq_of_mean_eq {M : Type*} [AddCommGroup M] {m a b : M} (hm : m + m = a + b) (h : m = a) :
    a = b := by
  subst h; exact add_left_cancel hm

/-- **Two bodies that cross as copies of a Hecke strand** pass over (`s`) and under (`s - h`) alike
only if `h` acts as zero. -/
theorem label_over_ne_under (hu : s = s - h • (1 : A)) : h • (1 : A) = 0 := by
  rwa [eq_comm, sub_eq_self] at hu

/-- **Which letters `a + b s` satisfy the braid relation**: those with `a b (a + b h) (s - t) = 0`. -/
theorem affine_letters_braid (a b : R) (hs : s * s = h • s + 1) (ht : t * t = h • t + 1)
    (hb : s * t * s = t * s * t) :
    (a • (1 : A) + b • s) * (a • (1 : A) + b • t) * (a • (1 : A) + b • s) =
      (a • (1 : A) + b • t) * (a • (1 : A) + b • s) * (a • (1 : A) + b • t) ↔
      (a * b * (a + b * h)) • (s - t) = 0 := by
  have e : (a • (1 : A) + b • s) * (a • (1 : A) + b • t) * (a • (1 : A) + b • s) -
      (a • (1 : A) + b • t) * (a • (1 : A) + b • s) * (a • (1 : A) + b • t) =
      (a * b * (a + b * h)) • (s - t) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hs, ht, hb]
    module
  rw [← sub_eq_zero, e]

/-- **Both ways to join two strands**, `1` and `q s`, add up to a multiple of a projection. -/
theorem symmetriser_sq {q qi : R} (hq : q * qi = 1) (hs : s * s = (q - qi) • s + 1) :
    (1 + q • s) * (1 + q • s) = (1 + q ^ 2) • (1 + q • s) := by
  have e : q * (q * (q - qi)) = q ^ 3 - q := by linear_combination -q * hq
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, mul_one, one_mul, hs, smul_add,
    smul_smul, e]
  module

end Letters

end QOU.StandardModel.ConfinedBodyAverage
