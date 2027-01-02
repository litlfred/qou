/-
Copyright (c) 2027 Quantum Observable Universe Project. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ChargeLine
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# A confined body seen from outside

`C` is a braided monoidal category. The probe `M` is any object. It goes around all of `X` several
times, and processes `T : X ⟶ X` happen in between. Nothing is assumed about what `T` is made of.

* `turn_passes_inside`: a turn around all of `X` passes through every process inside `X`. For a turn
  closed by a cap this is `MathlibExt.ForceOfAStrand.act_natural`.
* `history_eq`: a history of turns and inner processes is all inner processes, then all turns.
* `body_from_outside`: for a body `B` inside `X` on which the inner processes come to the number `c`,
  the whole diagram is `c` times the diagram of `B` as one strand.
* `sum_over_insides`: the same for a finite weighted sum of histories with the same number of turns.
* `charge_from_outside`: if `M` goes around `X` by a scalar `a`, then `n` turns give `a ^ n`. No
  confinement is needed.
* `mixed_charge_iff`: with two charges inside, the weights drop out only if the charges are equal.
* `part_once`, `part_twice`: a probe of one part sees a mean the first time. The second time it sees
  whether the parts were exchanged, by the square of the difference.
-/

namespace QOU.Electromagnetism.ConfinedFromOutside

open CategoryTheory MonoidalCategory BraidedCategory
open MathlibExt.MugerCentre MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- **A turn around everything passes through every process inside.** -/
theorem turn_passes_inside (M : C) {X Y : C} (T : X ⟶ Y) :
    doubleBraiding M X ≫ M ◁ T = M ◁ T ≫ doubleBraiding M Y := by
  simpa using (doubleBraiding_natural (𝟙 M) T).symm

/-- A history: for each `T` in the list, `T` happens inside and then the probe goes around once. -/
def history (M : C) {X : C} : List (X ⟶ X) → (M ⊗ X ⟶ M ⊗ X)
  | [] => 𝟙 _
  | T :: l => M ◁ T ≫ doubleBraiding M X ≫ history M l

/-- What happens inside, without the probe. -/
def inside {X : C} : List (X ⟶ X) → (X ⟶ X)
  | [] => 𝟙 _
  | T :: l => T ≫ inside l

/-- `n` turns and nothing inside. -/
def turns (M X : C) : ℕ → (M ⊗ X ⟶ M ⊗ X)
  | 0 => 𝟙 _
  | n + 1 => doubleBraiding M X ≫ turns M X n

theorem turns_pass_inside (M : C) {X Y : C} (T : X ⟶ Y) (n : ℕ) :
    turns M X n ≫ M ◁ T = M ◁ T ≫ turns M Y n := by
  induction n with
  | zero => simp [turns]
  | succ n ih => rw [turns, turns, Category.assoc, ih, ← Category.assoc, turn_passes_inside, Category.assoc]

/-- **Inside and outside separate.** -/
theorem history_eq (M : C) {X : C} (l : List (X ⟶ X)) :
    history M l = M ◁ inside l ≫ turns M X l.length := by
  induction l with
  | nil => simp [history, inside, turns]
  | cons T l ih =>
    rw [history, ih, inside, List.length_cons, turns, MonoidalCategory.whiskerLeft_comp,
      Category.assoc, ← Category.assoc (doubleBraiding M X), turn_passes_inside, Category.assoc]

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **A confined body from outside.** The body `B` enters `X` by `i` and leaves it by `p`. If all
that happens inside comes to the number `c` on `B`, then, whatever comes before (`f`) and after
(`g`), the diagram is `c` times the one where the probe goes around the single strand `B`. -/
theorem body_from_outside (M : C) {X B A A' : C} (i : B ⟶ X) (p : X ⟶ B) (l : List (X ⟶ X)) {c : R}
    (hc : i ≫ inside l ≫ p = c • 𝟙 B) (f : A ⟶ M ⊗ B) (g : M ⊗ B ⟶ A') :
    f ≫ M ◁ i ≫ history M l ≫ M ◁ p ≫ g = c • (f ≫ turns M B l.length ≫ g) := by
  have e : M ◁ i ≫ history M l ≫ M ◁ p = c • turns M B l.length := by
    rw [history_eq, Category.assoc, turns_pass_inside, ← MonoidalCategory.whiskerLeft_comp_assoc,
      ← MonoidalCategory.whiskerLeft_comp_assoc, Category.assoc, hc]
    simp
  rw [reassoc_of% e]
  simp

/-- **The sum over the insides cancels.** Every history in the finite set `S` has `n` turns, the
weight `w` and the number `c`. With the probe and without it the same factor `∑ w c` appears, for
every `S`. So no cut-off has to be removed. -/
theorem sum_over_insides {ι : Type*} (S : Finset ι) (M : C) {X B A A' : C} (i : B ⟶ X) (p : X ⟶ B)
    (l : ι → List (X ⟶ X)) (w c : ι → R) (n : ℕ) (hn : ∀ k ∈ S, (l k).length = n)
    (hc : ∀ k ∈ S, i ≫ inside (l k) ≫ p = c k • 𝟙 B) (f : A ⟶ M ⊗ B) (g : M ⊗ B ⟶ A') :
    ∑ k ∈ S, w k • (f ≫ M ◁ i ≫ history M (l k) ≫ M ◁ p ≫ g) =
        (∑ k ∈ S, w k * c k) • (f ≫ turns M B n ≫ g) ∧
      ∑ k ∈ S, w k • (f ≫ M ◁ i ≫ M ◁ inside (l k) ≫ M ◁ p ≫ g) =
        (∑ k ∈ S, w k * c k) • (f ≫ g) := by
  refine ⟨?_, ?_⟩ <;> rw [Finset.sum_smul] <;> refine Finset.sum_congr rfl fun k hk => ?_
  · rw [body_from_outside M i p (l k) (hc k hk), hn k hk, mul_smul]
  · have e : M ◁ i ≫ M ◁ inside (l k) ≫ M ◁ p = c k • 𝟙 (M ⊗ B) := by
      rw [← MonoidalCategory.whiskerLeft_comp, ← MonoidalCategory.whiskerLeft_comp, hc k hk]
      simp
    rw [reassoc_of% e, mul_smul]
    simp

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- **For a charge no confinement is needed.** If the probe goes around `X` by the scalar `a`, a
history with `n` turns is `a ^ n` times the inner processes. -/
theorem charge_from_outside (M : C) {X : C} {a : R} (h : doubleBraiding M X = a • 𝟙 _)
    (l : List (X ⟶ X)) : history M l = a ^ l.length • M ◁ inside l := by
  have e : ∀ n, turns M X n = a ^ n • 𝟙 _ := by
    intro n
    induction n with
    | zero => simp [turns]
    | succ n ih => rw [turns, ih, h, pow_succ]; simp [smul_smul]
  rw [history_eq, e]
  simp

/-- **Two charges inside one body.** If the inside gives the weight `x` to the charge `a` and `y` to
`b`, the weights drop out for all `x`, `y` exactly when both charges are the same. -/
theorem mixed_charge_iff {R : Type*} [CommRing R] (a b t : R) :
    (∀ x y : R, x * a + y * b = t * (x + y)) ↔ a = t ∧ b = t := by
  refine ⟨fun h => ⟨by simpa using h 1 0, by simpa using h 0 1⟩, ?_⟩
  rintro ⟨rfl, rfl⟩ x y
  ring

/-- **A probe of one part, used once.** Two places, each found in the part that is probed in one of
two states, with values `g true`, `g false`. An exchange of the places changes nothing. -/
theorem part_once {R : Type*} [CommRing R] (g : Bool → R) : ∑ x, g (!x) = ∑ x, g x := by
  simp [add_comm]

/-- **Used twice, it sees what happened in between**: the exchange changes the sum by the square of
the difference of the two values. -/
theorem part_twice {R : Type*} [CommRing R] (g : Bool → R) :
    ∑ x, g x * g x - ∑ x, g x * g (!x) = (g true - g false) ^ 2 := by
  simp
  ring

end QOU.Electromagnetism.ConfinedFromOutside
