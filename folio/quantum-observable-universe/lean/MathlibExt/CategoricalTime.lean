/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonPartialTrace
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Algebra.Group.Commute.Basic

/-!
# Time and interaction in a braided category

Data: a balanced braided monoidal category, nothing else. The turn is the balancing twist, read as
an automorphism of the identity functor; its integer powers are an action of `ℤ`, which is the
same thing as an action of the circle `Bℤ` on the category. The time taken by a meeting of two
objects is the double braiding. No duals, fibre functor, ring, metric or order is used.

An interaction uses duals as well (a ribbon category): the probe strand is closed by a cup and a
cap after `n` meetings with the particle strand. Still no fibre functor, ring, metric or order.

`time_statement` and `interaction_statement` collect every item of `prop:categorical-time-calculus`
and `prop:categorical-interaction-calculus`.
-/

namespace MathlibExt.CategoricalTime

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory

universe v u

variable {C : Type u} [Category.{v} C]

/-- Reading an automorphism of the identity functor on one object. -/
def evalAt (X : C) : Aut (𝟭 C) →* Aut X where
  toFun a := Aut.of (a.asIso.app X)
  map_one' := rfl
  map_mul' _ _ := rfl

variable [MonoidalCategory C] [BraidedCategory C]

/-- The time taken by a meeting: `X` and `Y` go once around each other. -/
def meeting (X Y : C) : X ⊗ Y ⟶ X ⊗ Y := (β_ X Y).hom ≫ (β_ Y X).hom

/-- Meeting times are natural: processes on the two sides pass through. -/
theorem meeting_naturality {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') :
    (f ⊗ₘ g) ≫ meeting X' Y' = meeting X Y ≫ (f ⊗ₘ g) := by
  simp [meeting]

/-- A meeting with the vacuum takes no time. -/
theorem meeting_vacuum (X : C) : meeting X (𝟙_ C) = 𝟙 _ := by
  simp [meeting, braiding_tensorUnit_right, braiding_tensorUnit_left]

/-- A meeting takes no time exactly when the braiding equals its reverse. -/
theorem meeting_eq_id_iff (X Y : C) :
    meeting X Y = 𝟙 _ ↔ (β_ X Y).hom = (β_ Y X).inv := by
  rw [meeting, ← Iso.eq_comp_inv, Category.id_comp]

section Balanced

variable [BalancedCategory C]

/-- The clock: `n` turns, as a homomorphism from `ℤ` to automorphisms of the identity functor. -/
noncomputable def clock : Multiplicative ℤ →* Aut (𝟭 C) := zpowersHom _ (Aut.of (twistNatIso (C := C)))

/-- `n` turns on the object `X`. -/
noncomputable def turns (n : ℤ) (X : C) : Aut X := evalAt X (clock (Multiplicative.ofAdd n))

theorem turns_eq_zpow (n : ℤ) (X : C) : turns n X = Aut.of (twistIso X) ^ n := by
  simp only [turns, clock, zpowersHom_apply, toAdd_ofAdd, map_zpow]
  rfl

/-- Every process commutes with the clock. -/
theorem turns_naturality (n : ℤ) {X Y : C} (f : X ⟶ Y) :
    (turns n X).asIso.hom ≫ f = f ≫ (turns n Y).asIso.hom :=
  ((clock (C := C) (Multiplicative.ofAdd n)).asIso.hom.naturality f).symm

/-- The vacuum feels no time. -/
theorem turns_vacuum (n : ℤ) : turns n (𝟙_ C) = 1 := by
  have h : Aut.of (twistIso (𝟙_ C)) = 1 := Aut.ext (Iso.ext twist_unit)
  rw [turns_eq_zpow, h, one_zpow]

/-- One turn of a pair is the meeting followed by one turn of each. -/
theorem twist_pair (X Y : C) :
    twist (X ⊗ Y) = meeting X Y ≫ (twist X ⊗ₘ twist Y) := by
  simp [meeting, twist_tensor]

/-- The total meeting time of three objects does not depend on who meets first. -/
theorem meeting_three (X Y Z : C) :
    meeting (X ⊗ Y) Z ≫ (meeting X Y ▷ Z) ≫ (α_ X Y Z).hom
      = (α_ X Y Z).hom ≫ meeting X (Y ⊗ Z) ≫ (X ◁ meeting Y Z) := by
  have h := twist_naturality (α_ X Y Z).hom
  have e1 : twist ((X ⊗ Y) ⊗ Z) = meeting (X ⊗ Y) Z ≫ (meeting X Y ▷ Z)
      ≫ ((twist X ⊗ₘ twist Y) ⊗ₘ twist Z) := by
    rw [twist_pair (X ⊗ Y) Z, twist_pair X Y]
    simp [tensorHom_def]
  have e2 : twist (X ⊗ Y ⊗ Z) = meeting X (Y ⊗ Z) ≫ (X ◁ meeting Y Z)
      ≫ (twist X ⊗ₘ twist Y ⊗ₘ twist Z) := by
    rw [twist_pair X (Y ⊗ Z), twist_pair Y Z]
    simp [tensorHom_def']
  rw [e1, e2] at h
  simp only [Category.assoc, associator_naturality] at h
  rw [← cancel_mono (twist X ⊗ₘ twist Y ⊗ₘ twist Z)]
  simpa only [Category.assoc] using h

/-- Running the clock backwards is the clock of the reversed braiding. -/
theorem reversed_balancing (X Y : C) :
    inv (twist (X ⊗ Y)) =
      (β_ Y X).inv ≫ (β_ X Y).inv ≫ (inv (twist X) ⊗ₘ inv (twist Y)) := by
  have hc : (inv (twist X) ⊗ₘ inv (twist Y)) ≫ meeting X Y
      = meeting X Y ≫ (inv (twist X) ⊗ₘ inv (twist Y)) := meeting_naturality _ _
  rw [IsIso.inv_eq_of_hom_inv_id]
  have h1 : (twist X ⊗ₘ twist Y) ≫ (β_ Y X).inv ≫ (β_ X Y).inv
      = (β_ Y X).inv ≫ (β_ X Y).inv ≫ (twist X ⊗ₘ twist Y) := by simp
  rw [twist_pair, Category.assoc, reassoc_of% h1]
  simp [meeting]

end Balanced

/-- Two choices of twist on the same braiding differ by a monoidal automorphism of the identity,
so the meeting time does not depend on the choice. -/
theorem twist_ratio_monoidal (b b' : BalancedCategory C) (X Y : C) :
    inv (b.twist (X ⊗ Y)) ≫ b'.twist (X ⊗ Y)
      = (inv (b.twist X) ≫ b'.twist X) ⊗ₘ (inv (b.twist Y) ≫ b'.twist Y) := by
  rw [IsIso.inv_comp_eq, b.twist_tensor, b'.twist_tensor]
  simp

/-! ### Repeated meetings, and conservation of time -/

/-- The meeting as an automorphism of the pair. -/
def meetingAut (X Y : C) : Aut (X ⊗ Y) := Aut.of (β_ X Y ≪≫ β_ Y X)

theorem meetingAut_hom (X Y : C) : (meetingAut X Y).asIso.hom = meeting X Y := rfl

omit [MonoidalCategory C] [BraidedCategory C] in
/-- Whatever passes through an automorphism passes through its integer powers. -/
theorem zpow_naturality {X Y : C} (a : Aut X) (b : Aut Y) (f : X ⟶ Y)
    (h : a.asIso.hom ≫ f = f ≫ b.asIso.hom) (n : ℤ) : (a ^ n).asIso.hom ≫ f = f ≫ (b ^ n).asIso.hom := by
  have hinv : a.asIso.inv ≫ f = f ≫ b.asIso.inv := by
    rw [Iso.inv_comp_eq, ← Category.assoc, h, Category.assoc, b.asIso.hom_inv_id, Category.comp_id]
  induction n using Int.induction_on with
  | zero => rw [zpow_zero, zpow_zero]; exact (Category.id_comp f).trans (Category.comp_id f).symm
  | succ n ih =>
    rw [zpow_add_one, zpow_add_one]
    show (a.asIso.hom ≫ (a ^ (n : ℤ)).asIso.hom) ≫ f = f ≫ b.asIso.hom ≫ (b ^ (n : ℤ)).asIso.hom
    rw [Category.assoc, ih, ← Category.assoc, h, Category.assoc]
  | pred n ih =>
    rw [zpow_sub_one, zpow_sub_one]
    show (a.asIso.inv ≫ (a ^ (-(n : ℤ))).asIso.hom) ≫ f = f ≫ b.asIso.inv ≫ (b ^ (-(n : ℤ))).asIso.hom
    rw [Category.assoc, ih, ← Category.assoc, hinv, Category.assoc]

theorem meetings_naturality (n : ℤ) {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') :
    (meetingAut X Y ^ n).asIso.hom ≫ (f ⊗ₘ g) = (f ⊗ₘ g) ≫ (meetingAut X' Y' ^ n).asIso.hom :=
  zpow_naturality _ _ _ (meeting_naturality f g).symm n

/-- Two automorphisms acting side by side, as a homomorphism. -/
def sideBySide (X Y : C) : Aut X × Aut Y →* Aut (X ⊗ Y) where
  toFun p := Aut.of (p.1.asIso ⊗ᵢ p.2.asIso)
  map_one' := by apply Aut.ext; ext; exact id_tensorHom_id _ _
  map_mul' p r := by apply Aut.ext; ext; exact (tensorHom_comp_tensorHom _ _ _ _).symm

/-- **Time is conserved.** The time of a pair is the meeting time together with the times of the
two parts, for every number of turns. -/
theorem turns_pair [BalancedCategory C] (n : ℤ) (X Y : C) :
    turns n (X ⊗ Y) = meetingAut X Y ^ n * sideBySide X Y (turns n X, turns n Y) := by
  have h1 : Aut.of (twistIso (X ⊗ Y))
      = meetingAut X Y * sideBySide X Y (Aut.of (twistIso X), Aut.of (twistIso Y)) := by
    ext
    show twist (X ⊗ Y) = (twist X ⊗ₘ twist Y) ≫ meeting X Y
    rw [meeting_naturality, twist_pair]
  have hc : Commute (meetingAut X Y) (sideBySide X Y (Aut.of (twistIso X), Aut.of (twistIso Y))) := by
    ext
    show (twist X ⊗ₘ twist Y) ≫ meeting X Y = meeting X Y ≫ (twist X ⊗ₘ twist Y)
    exact meeting_naturality _ _
  rw [turns_eq_zpow, h1, hc.mul_zpow, ← map_zpow, turns_eq_zpow, turns_eq_zpow]
  rfl

/-- Every item of `prop:categorical-time-calculus`. -/
theorem time_statement [b : BalancedCategory C] :
    (∀ (n : ℤ) {X Y : C} (f : X ⟶ Y), (turns n X).asIso.hom ≫ f = f ≫ (turns n Y).asIso.hom) ∧
    ((∀ n : ℤ, turns n (𝟙_ C) = 1) ∧ ∀ X : C, meeting X (𝟙_ C) = 𝟙 _) ∧
    (∀ (n : ℤ) (X Y : C),
      turns n (X ⊗ Y) = meetingAut X Y ^ n * sideBySide X Y (turns n X, turns n Y)) ∧
    (∀ X Y Z : C, meeting (X ⊗ Y) Z ≫ (meeting X Y ▷ Z) ≫ (α_ X Y Z).hom
      = (α_ X Y Z).hom ≫ meeting X (Y ⊗ Z) ≫ (X ◁ meeting Y Z)) ∧
    (∀ X Y : C, meeting X Y = 𝟙 _ ↔ (β_ X Y).hom = (β_ Y X).inv) ∧
    (∀ (b' : BalancedCategory C) (X Y : C),
      inv (b.twist (X ⊗ Y)) ≫ b'.twist (X ⊗ Y)
        = (inv (b.twist X) ≫ b'.twist X) ⊗ₘ (inv (b.twist Y) ≫ b'.twist Y)) ∧
    (∀ X Y : C, inv (twist (X ⊗ Y)) =
      (β_ Y X).inv ≫ (β_ X Y).inv ≫ (inv (twist X) ⊗ₘ inv (twist Y))) :=
  ⟨fun n _ _ f => turns_naturality n f, ⟨turns_vacuum, meeting_vacuum⟩, turns_pair, meeting_three,
    meeting_eq_id_iff, twist_ratio_monoidal b, reversed_balancing⟩

/-! ### Interaction: the probe strand is closed on itself -/

section Interaction

open RibbonTrace

variable [RightRigidCategory C] [RibbonCategory C]

/-- **Interaction.** The particle process `P` on `X` meets the probe process `φ` on `Y` for `n`
turns, and the probe strand is closed by a cup and a cap. The result is a process on `X`. -/
noncomputable def interaction (n : ℤ) {X Y : C} (P : X ⟶ X) (φ : Y ⟶ Y) : X ⟶ X :=
  ptrR ((meetingAut X Y ^ n).asIso.hom ≫ (P ⊗ₘ φ))

/-- What the probe alone does to a strand `X`. -/
noncomputable def probe (n : ℤ) {Y : C} (φ : Y ⟶ Y) (X : C) : X ⟶ X := interaction n (𝟙 X) φ

/-- The interaction is the particle process followed by the action of the probe. -/
theorem interaction_eq (n : ℤ) {X Y : C} (P : X ⟶ X) (φ : Y ⟶ Y) :
    interaction n P φ = P ≫ probe n φ X := by
  have h : (meetingAut X Y ^ n).asIso.hom ≫ (P ⊗ₘ φ)
      = P ▷ Y ≫ (meetingAut X Y ^ n).asIso.hom ≫ (𝟙 X ⊗ₘ φ) := by
    rw [← tensorHom_id, ← Category.assoc, ← meetings_naturality, Category.assoc,
      tensorHom_comp_tensorHom, Category.comp_id, Category.id_comp]
  rw [probe, interaction, h, ptrR_whiskerRight_comp]; rfl

/-- **A probe is a natural endomorphism of the identity functor**, the same kind of thing as the
clock: every process passes through it. -/
theorem probe_naturality (n : ℤ) {Y : C} (φ : Y ⟶ Y) {X X' : C} (f : X ⟶ X') :
    probe n φ X ≫ f = f ≫ probe n φ X' := by
  apply ptrR_naturality
  rw [← tensorHom_id, Category.assoc, tensorHom_comp_tensorHom, ← Category.assoc,
    ← meetings_naturality, Category.assoc, tensorHom_comp_tensorHom]
  simp

/-- **Only the conjugacy class of the probe matters.** -/
theorem probe_conj (n : ℤ) {Y Y' : C} (e : Y' ≅ Y) (φ : Y ⟶ Y) (X : C) :
    probe n (e.hom ≫ φ ≫ e.inv) X = probe n φ X := by
  have h1 : (meetingAut X Y' ^ n).asIso.hom ≫ (𝟙 X ⊗ₘ (e.hom ≫ φ ≫ e.inv))
      = X ◁ e.hom ≫ (meetingAut X Y ^ n).asIso.hom ≫ X ◁ (φ ≫ e.inv) := by
    have h := meetings_naturality n (𝟙 X) e.hom
    rw [id_tensorHom] at h
    rw [← reassoc_of% h, id_tensorHom, MonoidalCategory.whiskerLeft_comp]
  show ptrR _ = ptrR _
  rw [h1, ← ptrR_comp_comm, Category.assoc, ← MonoidalCategory.whiskerLeft_comp,
    Category.assoc, e.inv_hom_id, Category.comp_id, id_tensorHom]

/-- The reading: closing the particle as well gives an endomorphism of the unit. -/
theorem reading_eq (n : ℤ) {X Y : C} (P : X ⟶ X) (φ : Y ⟶ Y) :
    trR (interaction n P φ) = trR ((meetingAut X Y ^ n).asIso.hom ≫ (P ⊗ₘ φ)) := trR_ptrR _

/-- With no meeting the reading is the product of the separate readings. -/
theorem reading_zero {X Y : C} (P : X ⟶ X) (φ : Y ⟶ Y) :
    trR (interaction 0 P φ) = trR φ ≫ trR P := by
  rw [reading_eq, zpow_zero, ← trR_tensor]
  exact congrArg trR (Category.id_comp _)

/-- The twist passes from one leg of a cup to the other, for every number of turns. -/
theorem cup_turns (n : ℤ) (X : C) :
    η_ X Xᘁ ≫ X ◁ (turns n Xᘁ).asIso.hom = η_ X Xᘁ ≫ (turns n X).asIso.hom ▷ Xᘁ := by
  have h1 : η_ X Xᘁ ≫ X ◁ twist Xᘁ = η_ X Xᘁ ≫ twist X ▷ Xᘁ := by
    rw [RibbonCategory.twist_dual, coevaluation_comp_rightAdjointMate]
  let a : Aut (X ⊗ Xᘁ) := sideBySide X Xᘁ (Aut.of (twistIso X), 1)
  let b : Aut (X ⊗ Xᘁ) := sideBySide X Xᘁ (1, Aut.of (twistIso Xᘁ))
  have hab : Commute b a := by
    show _ = _
    rw [← map_mul, ← map_mul]; simp
  have hba : η_ X Xᘁ ≫ (b * a⁻¹).asIso.hom = η_ X Xᘁ := by
    show η_ X Xᘁ ≫ a.asIso.inv ≫ b.asIso.hom = _
    have hc : a.asIso.inv ≫ b.asIso.hom = b.asIso.hom ≫ a.asIso.inv := congrArg (fun x => x.asIso.hom) ((show Commute b a⁻¹ from Commute.inv_right hab).eq)
    rw [hc, ← Category.assoc, Iso.comp_inv_eq]
    show η_ X Xᘁ ≫ (𝟙 X ⊗ₘ twist Xᘁ) = η_ X Xᘁ ≫ (twist X ⊗ₘ 𝟙 Xᘁ)
    simpa using h1
  have hn := zpow_naturality (1 : Aut (𝟙_ C)) (b * a⁻¹) (η_ X Xᘁ)
    ((Category.id_comp _).trans hba.symm) n
  rw [one_zpow, (show Commute b a⁻¹ from Commute.inv_right hab).mul_zpow, inv_zpow] at hn
  have hn' : η_ X Xᘁ ≫ (a ^ n).asIso.inv ≫ (b ^ n).asIso.hom = η_ X Xᘁ := by
    simpa using hn.symm.trans (Category.id_comp _)
  have hc : (a ^ n).asIso.inv ≫ (b ^ n).asIso.hom = (b ^ n).asIso.hom ≫ (a ^ n).asIso.inv :=
    congrArg (fun x => x.asIso.hom) (Commute.inv_right (Commute.zpow_zpow hab n n)).eq
  rw [hc, ← Category.assoc, Iso.comp_inv_eq] at hn'
  have ha : a ^ n = sideBySide X Xᘁ (turns n X, 1) := by
    rw [turns_eq_zpow]; simp only [a, ← map_zpow]; congr 1; simp [Prod.pow_def]
  have hb : b ^ n = sideBySide X Xᘁ (1, turns n Xᘁ) := by
    rw [turns_eq_zpow]; simp only [b, ← map_zpow]; congr 1; simp [Prod.pow_def]
  rw [ha, hb] at hn'
  change η_ X Xᘁ ≫ (𝟙 X ⊗ₘ (turns n Xᘁ).asIso.hom) = η_ X Xᘁ ≫ ((turns n X).asIso.hom ⊗ₘ 𝟙 Xᘁ) at hn'
  rwa [id_tensorHom, tensorHom_id] at hn'

/-- **A strand joined to its partner by a cup.** The two legs can only meet by turning on
themselves: `n` meetings are undone by `n` turns on each leg, that is `2 n` turns of `X`. -/
theorem cup_meetings (n : ℤ) (X : C) :
    η_ X Xᘁ ≫ (meetingAut X Xᘁ ^ n).asIso.hom ≫ (turns (2 * n) X).asIso.hom ▷ Xᘁ = η_ X Xᘁ := by
  have h := turns_naturality (C := C) n (η_ X Xᘁ)
  rw [turns_vacuum, turns_pair] at h
  have h' : η_ X Xᘁ ≫ ((turns n X).asIso.hom ⊗ₘ (turns n Xᘁ).asIso.hom) ≫ (meetingAut X Xᘁ ^ n).asIso.hom
      = η_ X Xᘁ := h.symm.trans (Category.id_comp _)
  have h2 : (turns (2 * n) X).asIso.hom = (turns n X).asIso.hom ≫ (turns n X).asIso.hom := by
    rw [turns_eq_zpow, turns_eq_zpow, two_mul, zpow_add]; rfl
  rw [← tensorHom_id, meetings_naturality, h2]
  rw [tensorHom_def', ← Category.assoc, ← Category.assoc, cup_turns, Category.assoc] at h'
  rw [tensorHom_id, comp_whiskerRight]
  simpa only [Category.assoc] using h'

/-- Every item of `prop:categorical-interaction-calculus`. -/
theorem interaction_statement :
    (∀ (n : ℤ) {X Y : C} (P : X ⟶ X) (φ : Y ⟶ Y), interaction n P φ = P ≫ probe n φ X) ∧
    (∀ (n : ℤ) {Y : C} (φ : Y ⟶ Y) {X X' : C} (f : X ⟶ X'),
      probe n φ X ≫ f = f ≫ probe n φ X') ∧
    (∀ (n : ℤ) {Y Y' : C} (e : Y' ≅ Y) (φ : Y ⟶ Y) (X : C),
      probe n (e.hom ≫ φ ≫ e.inv) X = probe n φ X) ∧
    (∀ {X Y : C} (P : X ⟶ X) (φ : Y ⟶ Y), trR (interaction 0 P φ) = trR φ ≫ trR P) ∧
    (∀ (n : ℤ) (X : C),
      η_ X Xᘁ ≫ (meetingAut X Xᘁ ^ n).asIso.hom ≫ (turns (2 * n) X).asIso.hom ▷ Xᘁ = η_ X Xᘁ) :=
  ⟨interaction_eq, probe_naturality, probe_conj, reading_zero, cup_meetings⟩

end Interaction

end MathlibExt.CategoricalTime
