/-
Copyright (c) 2027 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibContrib.CategoryTheory.CategoricalTime
import QOU.QuantumGroup.SuperTime
import Mathlib.CategoryTheory.Linear.Basic

/-!
# Huygens' principle for the clock, and the `q`-spiral

The clock is the one of `def:categorical-time` (`MathlibExt.CategoricalTime.turns`), and the turn on
a label is the one of `def:super-time` (`QOU.QuantumGroup.SuperTime.twist`). Nothing is redefined.

* `turns_cut`: if an object is cut into parts, `n` turns of the object are the sum over the parts of
  `n` turns of each part.
* `turns_two_cuts`: the cut may be made again, in a different way, after any number of turns.
* `turns_smul`, `turns_cut_scalar`: on a part where one turn is a scalar `θ`, `n` turns are `θ ^ n`.
* `label_step`, `label_ratio`, `label_beat`, `label_unique`: the turns along the labels. One more
  spin strand multiplies the turn by the turn of the strand and by the meeting time; that factor
  grows by exactly `q` from each label to the next, and this law fixes every turn.

LaTeX label: `prop:clock-huygens`.

-- Ref: [huygens1690] C. Huygens, Traité de la lumière (1690), Ch. I.
-- Ref: [joyal1993] A. Joyal, R. Street, Braided tensor categories, Adv. Math. 102 (1993).
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.ClockHuygens

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.BalancedCategory
  _root_.MathlibExt.CategoricalTime
open QOU.QuantumGroup.SuperTime (meeting_up)

universe v u

/-! ### An object cut into parts -/

section Cut

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [BalancedCategory C] [Preadditive C]

/-- **Huygens' principle for the clock.** Cut `X` into parts `Y i`, with maps `p i` to the parts
and `s i` back whose composites add up to the identity. Then `n` turns of `X` are the sum of `n`
turns of the parts, each on its own clock. -/
theorem turns_cut {ι : Type*} [Fintype ι] {X : C} {Y : ι → C} (p : ∀ i, X ⟶ Y i)
    (s : ∀ i, Y i ⟶ X) (cut : ∑ i, p i ≫ s i = 𝟙 X) (n : ℤ) :
    (turns n X).asIso.hom = ∑ i, p i ≫ (turns n (Y i)).asIso.hom ≫ s i := by
  calc (turns n X).asIso.hom = (∑ i, p i ≫ s i) ≫ (turns n X).asIso.hom := by
        rw [cut, Category.id_comp]
    _ = ∑ i, p i ≫ (turns n (Y i)).asIso.hom ≫ s i := by
        rw [Preadditive.sum_comp]
        exact Finset.sum_congr rfl fun i _ => by
          rw [Category.assoc, turns_naturality]

omit [Preadditive C] in
/-- Turns add up. -/
theorem turns_add (m n : ℤ) (X : C) :
    (turns (m + n) X).asIso.hom = (turns m X).asIso.hom ≫ (turns n X).asIso.hom := by
  rw [add_comm, turns_eq_zpow, turns_eq_zpow, turns_eq_zpow, zpow_add]; rfl

/-- **Every intermediate state is a new set of sources.** After `m` turns `X` may be cut again, in
another way, and each new part runs on its own clock for the `n` turns that are left. -/
theorem turns_two_cuts {ι κ : Type*} [Fintype ι] [Fintype κ] {X : C} {Y : ι → C} {Z : κ → C}
    (p : ∀ i, X ⟶ Y i) (s : ∀ i, Y i ⟶ X) (cut : ∑ i, p i ≫ s i = 𝟙 X)
    (p' : ∀ j, X ⟶ Z j) (s' : ∀ j, Z j ⟶ X) (cut' : ∑ j, p' j ≫ s' j = 𝟙 X) (m n : ℤ) :
    (turns (m + n) X).asIso.hom
      = ∑ i, ∑ j, p i ≫ (turns m (Y i)).asIso.hom ≫ (s i ≫ p' j) ≫
          (turns n (Z j)).asIso.hom ≫ s' j := by
  rw [turns_add, turns_cut p s cut m, turns_cut p' s' cut' n, Preadditive.sum_comp]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Preadditive.comp_sum]
  exact Finset.sum_congr rfl fun j _ => by simp only [Category.assoc]

variable {R : Type*} [CommRing R] [Linear R C]

omit [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C] in
/-- Multiplication by a unit, as an automorphism. -/
def scalarAut (X : C) : Rˣ →* Aut X where
  toFun r := Aut.of
    { hom := (r : R) • 𝟙 X
      inv := ((r⁻¹ : Rˣ) : R) • 𝟙 X
      hom_inv_id := by simp [smul_smul]
      inv_hom_id := by simp [smul_smul] }
  map_one' := by
    apply Aut.ext; ext; exact one_smul R (𝟙 X)
  map_mul' r t := by
    apply Aut.ext; ext
    show ((r * t : Rˣ) : R) • 𝟙 X = ((t : R) • 𝟙 X) ≫ ((r : R) • 𝟙 X)
    simp [smul_smul]

/-- If one turn of `Y` is the scalar `θ`, then `n` turns are `θ ^ n`. -/
theorem turns_smul {Y : C} (θ : Rˣ) (h : twist Y = (θ : R) • 𝟙 Y) (n : ℤ) :
    (turns n Y).asIso.hom = ((θ ^ n : Rˣ) : R) • 𝟙 Y := by
  have e : Aut.of (twistIso Y) = scalarAut (R := R) Y θ := by
    apply Aut.ext; ext; exact h
  rw [turns_eq_zpow, e, ← map_zpow]; rfl

/-- **The wave as a sum of scalar waves.** When one turn of every part is a scalar `θ i`, `n` turns
of the whole are the sum of the projections to the parts with the weights `θ i ^ n`. -/
theorem turns_cut_scalar {ι : Type*} [Fintype ι] {X : C} {Y : ι → C} (p : ∀ i, X ⟶ Y i)
    (s : ∀ i, Y i ⟶ X) (cut : ∑ i, p i ≫ s i = 𝟙 X) (θ : ι → Rˣ)
    (h : ∀ i, twist (Y i) = (θ i : R) • 𝟙 (Y i)) (n : ℤ) :
    (turns n X).asIso.hom = ∑ i, ((θ i ^ n : Rˣ) : R) • (p i ≫ s i) := by
  rw [turns_cut p s cut n]
  exact Finset.sum_congr rfl fun i _ => by rw [turns_smul (θ i) (h i) n]; simp

end Cut

/-! ### The turns along the labels -/

section Label

variable {R : Type*} [CommRing R]

/-- **One more spin strand.** The turn on the label `a + 1` is the turn on `a`, times the turn of
the strand, times the meeting time `q ^ a`, with `q = u²`; the exponent is `D - 1` for the Dirac
clock generator `D = a + 1`. -/
theorem label_step (u : Rˣ) (a : ℤ) :
    SuperTime.twist u (a + 1) = SuperTime.twist u a * SuperTime.twist u 1 * (u ^ 2) ^ a := by
  have h := meeting_up u a
  rw [add_sub_cancel_right, mul_inv_eq_iff_eq_mul, mul_inv_eq_iff_eq_mul] at h
  rw [h, zpow_ofNat]; ac_rfl

/-- **The `q`-spiral.** The factor from one label to the next grows by exactly `q = u²`. -/
theorem label_ratio (u : Rˣ) (a : ℤ) :
    SuperTime.twist u (a + 2) * SuperTime.twist u a = u ^ 2 * SuperTime.twist u (a + 1) ^ 2 := by
  have h1 := label_step u (a + 1)
  have h0 := label_step u a
  rw [show a + 1 + 1 = a + 2 by ring, zpow_add_one] at h1
  rw [h1, sq (SuperTime.twist u (a + 1))]
  nth_rewrite 2 [h0]
  ac_rfl

/-- **Two wavelets.** One more strand splits the label `a` into `a + 1` and `a - 1`. In each turn
the first runs ahead of the second by `q ^ (2 D)`, `D = a + 1`. -/
theorem label_beat (u : Rˣ) (a n : ℤ) :
    SuperTime.twist u (a + 1) ^ n
      = (u ^ 2) ^ (2 * (a + 1) * n) * SuperTime.twist u (a - 1) ^ n := by
  unfold SuperTime.twist
  rw [← zpow_natCast u 2, ← zpow_mul, ← zpow_mul, ← zpow_mul, ← zpow_add]
  congr 1; push_cast; ring

/-- **The law fixes the turns.** A sequence of units that starts with the vacuum and with one spin
strand, and whose step grows by `q`, is the sequence of turns. -/
theorem label_unique (u : Rˣ) (t : ℕ → Rˣ) (h0 : t 0 = 1) (h1 : t 1 = u ^ 3)
    (h : ∀ a, t (a + 2) * t a = u ^ 2 * t (a + 1) ^ 2) (a : ℕ) :
    t a = SuperTime.twist u a := by
  have key : ∀ a : ℕ, t a = SuperTime.twist u a ∧ t (a + 1) = SuperTime.twist u (a + 1 : ℕ) := by
    intro a
    induction a with
    | zero =>
      refine ⟨by simp [h0, SuperTime.twist], ?_⟩
      rw [h1]; simp only [SuperTime.twist, ← zpow_natCast]; norm_num
    | succ a ih =>
      refine ⟨ih.2, mul_right_cancel (b := t a) ?_⟩
      have r := label_ratio u a
      have e := h a
      rw [ih.2] at e
      rw [show a + 1 + 1 = a + 2 from rfl, e, ih.1]
      push_cast
      exact r.symm
  exact (key a).1

end Label

/-- **Huygens' principle for the clock and the `q`-spiral**, every item of `prop:clock-huygens`. -/
theorem clock_huygens {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    [BalancedCategory C] [Preadditive C] {R : Type*} [CommRing R] [Linear R C] :
    (∀ {ι : Type} [Fintype ι] {X : C} {Y : ι → C} (p : ∀ i, X ⟶ Y i) (s : ∀ i, Y i ⟶ X),
      ∑ i, p i ≫ s i = 𝟙 X →
      (∀ n : ℤ, (turns n X).asIso.hom = ∑ i, p i ≫ (turns n (Y i)).asIso.hom ≫ s i) ∧
      (∀ {κ : Type} [Fintype κ] {Z : κ → C} (p' : ∀ j, X ⟶ Z j) (s' : ∀ j, Z j ⟶ X),
        ∑ j, p' j ≫ s' j = 𝟙 X → ∀ m n : ℤ,
        (turns (m + n) X).asIso.hom
          = ∑ i, ∑ j, p i ≫ (turns m (Y i)).asIso.hom ≫ (s i ≫ p' j) ≫
              (turns n (Z j)).asIso.hom ≫ s' j) ∧
      (∀ θ : ι → Rˣ, (∀ i, twist (Y i) = (θ i : R) • 𝟙 (Y i)) → ∀ n : ℤ,
        (turns n X).asIso.hom = ∑ i, ((θ i ^ n : Rˣ) : R) • (p i ≫ s i))) ∧
    (∀ u : Rˣ,
      (∀ a : ℤ, SuperTime.twist u (a + 1)
        = SuperTime.twist u a * SuperTime.twist u 1 * (u ^ 2) ^ a) ∧
      (∀ a : ℤ, SuperTime.twist u (a + 2) * SuperTime.twist u a
        = u ^ 2 * SuperTime.twist u (a + 1) ^ 2) ∧
      (∀ a n : ℤ, SuperTime.twist u (a + 1) ^ n
        = (u ^ 2) ^ (2 * (a + 1) * n) * SuperTime.twist u (a - 1) ^ n) ∧
      (∀ t : ℕ → Rˣ, t 0 = 1 → t 1 = u ^ 3 →
        (∀ a, t (a + 2) * t a = u ^ 2 * t (a + 1) ^ 2) → ∀ a : ℕ, t a = SuperTime.twist u a)) :=
  ⟨fun p s cut => ⟨turns_cut p s cut, fun p' s' cut' => turns_two_cuts p s cut p' s' cut',
      turns_cut_scalar p s cut⟩,
    fun u => ⟨label_step u, label_ratio u, label_beat u, label_unique u⟩⟩

end QOU.QuantumGroup.ClockHuygens
