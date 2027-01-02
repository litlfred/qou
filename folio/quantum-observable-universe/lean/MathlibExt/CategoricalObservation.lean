/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CategoricalTime
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel

/-!
# Intention and observation in a ribbon category

An intention is the choice of a probe: an object, a process on it and a number of meetings. A cup
prepares it. An observation closes the probe strand with a cap. Both live in the ribbon category
itself; no fibre functor, ring, metric or order is used.

`observation_statement` collects every item of the proposition.
-/

namespace MathlibExt.CategoricalObservation

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory RibbonTrace
open MathlibExt.CategoricalTime

universe v u

variable (C : Type u) [Category.{v} C]

/-- **Intention**: a probe object, a process on it, and the number of meetings. -/
structure Intention where
  /-- the probe object -/
  obj : C
  /-- the process on the probe -/
  proc : obj ⟶ obj
  /-- the number of meetings -/
  meetings : ℤ

variable {C} [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C]

/-- **Preparation**: a cup opens the probe strand, which meets `X` and runs its process. -/
noncomputable def prepare (I : Intention C) (X : C) : X ⟶ (X ⊗ I.obj) ⊗ I.objᘁ :=
  𝟙 X ⊗≫ X ◁ η_ I.obj I.objᘁ ⊗≫ ((meetingAut X I.obj ^ I.meetings).asIso.hom ≫ X ◁ I.proc) ▷ I.objᘁ

/-- **Closing**: the twisted cap on the probe strand. -/
noncomputable def close (X Y : C) : (X ⊗ Y) ⊗ Yᘁ ⟶ X :=
  (X ◁ twist Y) ▷ Yᘁ ⊗≫ X ◁ rcap Y ⊗≫ 𝟙 X

/-- **Observation** of the process `P` with the intention `I`. -/
noncomputable def observe (I : Intention C) {X : C} (P : X ⟶ X) : X ⟶ X :=
  prepare I X ≫ (P ▷ I.obj) ▷ I.objᘁ ≫ close X I.obj

/-- An observation is an interaction, cut into its cup side and its cap side. -/
theorem observe_eq_interaction (I : Intention C) {X : C} (P : X ⟶ X) :
    observe I P = interaction I.meetings P I.proc := by
  rw [observe, interaction, ptrR, prepare, close, tensorHom_def']
  generalize (meetingAut X I.obj ^ I.meetings).asIso.hom = m
  monoidal

theorem observe_eq (I : Intention C) {X : C} (P : X ⟶ X) :
    observe I P = P ≫ probe I.meetings I.proc X := by
  rw [observe_eq_interaction, interaction_eq]

/-- **Wrapping**: the flow of the pair for the chosen number of meetings, then the probe process. -/
noncomputable def wrap (I : Intention C) (X : C) : X ⊗ I.obj ⟶ X ⊗ I.obj :=
  (meetingAut X I.obj ^ I.meetings).asIso.hom ≫ X ◁ I.proc

/-- The three-row form: the process, then the cup, then the wrapping, then the cap. -/
theorem observe_eq_three_rows (I : Intention C) {X : C} (P : X ⟶ X) :
    observe I P = P ≫ (𝟙 X ⊗≫ X ◁ η_ I.obj I.objᘁ ⊗≫ 𝟙 ((X ⊗ I.obj) ⊗ I.objᘁ)) ≫
      wrap I X ▷ I.objᘁ ≫ close X I.obj := by
  rw [observe_eq, probe, ← observe_eq_interaction, observe, prepare, wrap]
  generalize (meetingAut X I.obj ^ I.meetings).asIso.hom = m
  monoidal

/-- Two observations of the same whole can be made in either order. -/
theorem observe_comm (I J : Intention C) {X : C} (P : X ⟶ X) :
    observe I (observe J P) = observe J (observe I P) := by
  simp only [observe_eq, Category.assoc]
  rw [probe_naturality]

/-- The empty intention leaves the process as it is. -/
theorem observe_empty (n : ℤ) {X : C} (P : X ⟶ X) :
    observe ⟨𝟙_ C, 𝟙 _, n⟩ P = P := by
  have h1 : meetingAut X (𝟙_ C) = 1 := Aut.ext (Iso.ext (meeting_vacuum X))
  have h2 : ptrR (𝟙 (X ⊗ 𝟙_ C)) = 𝟙 X := by
    rw [ptrR_id, dimR_tensorUnit]; monoidal
  rw [observe_eq, probe, interaction, h1, one_zpow, id_tensorHom_id]
  show P ≫ ptrR (𝟙 _ ≫ 𝟙 _) = P
  rw [Category.comp_id, h2, Category.comp_id]

/-- With no meeting the reading is the product of the separate readings. -/
theorem reading_no_meeting {X Y : C} (φ : Y ⟶ Y) (P : X ⟶ X) :
    trR (observe ⟨Y, φ, 0⟩ P) = trR φ ≫ trR P := by
  rw [observe_eq_interaction, reading_zero]

/-- The reading does not change when the probe process is conjugated. -/
theorem observe_conj (n : ℤ) {X Y Y' : C} (e : Y' ≅ Y) (φ : Y ⟶ Y) (P : X ⟶ X) :
    observe ⟨Y', e.hom ≫ φ ≫ e.inv, n⟩ P = observe ⟨Y, φ, n⟩ P := by
  simp only [observe_eq, probe_conj]

/-- The reading does not change when the particle process is conjugated. -/
theorem reading_conj (I : Intention C) {X X' : C} (e : X' ≅ X) (P : X ⟶ X) :
    trR (observe I (e.hom ≫ P ≫ e.inv)) = trR (observe I P) := by
  rw [observe_eq, observe_eq, Category.assoc, Category.assoc, ← probe_naturality,
    ← trR_conj e (P ≫ _), Category.assoc]

/-- The action of an intention on the part `X` of `(A ⊗ X) ⊗ B`. -/
noncomputable def atPart (I : Intention C) (A X B : C) : (A ⊗ X) ⊗ B ⟶ (A ⊗ X) ⊗ B :=
  (A ◁ probe I.meetings I.proc X) ▷ B

/-- An observation of the whole can be made before or after an observation of a part. -/
theorem whole_part_comm (I J : Intention C) (A X B : C) :
    probe I.meetings I.proc ((A ⊗ X) ⊗ B) ≫ atPart J A X B
      = atPart J A X B ≫ probe I.meetings I.proc ((A ⊗ X) ⊗ B) := probe_naturality _ _ _

/-- Observations of two parts `X` and `Y` that share no strand can be made in either order. Any
strands `A`, `B` and `D` may stand to the left, between and to the right. -/
theorem disjoint_comm (I J : Intention C) (A X B Y D : C) :
    (atPart I A X B ▷ Y) ▷ D ≫ atPart J ((A ⊗ X) ⊗ B) Y D
      = atPart J ((A ⊗ X) ⊗ B) Y D ≫ (atPart I A X B ▷ Y) ▷ D := by
  rw [atPart, atPart, ← comp_whiskerRight, ← comp_whiskerRight, whisker_exchange]

/-- Every item of the proposition. -/
theorem observation_statement :
    (∀ (I : Intention C) {X : C} (P : X ⟶ X),
      observe I P = interaction I.meetings P I.proc) ∧
    (∀ (n : ℤ) {X : C} (P : X ⟶ X), observe ⟨𝟙_ C, 𝟙 _, n⟩ P = P) ∧
    (∀ {X Y : C} (φ : Y ⟶ Y) (P : X ⟶ X), trR (observe ⟨Y, φ, 0⟩ P) = trR φ ≫ trR P) ∧
    ((∀ (n : ℤ) {X Y Y' : C} (e : Y' ≅ Y) (φ : Y ⟶ Y) (P : X ⟶ X),
        observe ⟨Y', e.hom ≫ φ ≫ e.inv, n⟩ P = observe ⟨Y, φ, n⟩ P) ∧
      ∀ (I : Intention C) {X X' : C} (e : X' ≅ X) (P : X ⟶ X),
        trR (observe I (e.hom ≫ P ≫ e.inv)) = trR (observe I P)) ∧
    ((∀ (I J : Intention C) {X : C} (P : X ⟶ X),
        observe I (observe J P) = observe J (observe I P)) ∧
      (∀ (I J : Intention C) (A X B : C),
        probe I.meetings I.proc ((A ⊗ X) ⊗ B) ≫ atPart J A X B
          = atPart J A X B ≫ probe I.meetings I.proc ((A ⊗ X) ⊗ B)) ∧
      ∀ (I J : Intention C) (A X B Y D : C),
        (atPart I A X B ▷ Y) ▷ D ≫ atPart J ((A ⊗ X) ⊗ B) Y D
          = atPart J ((A ⊗ X) ⊗ B) Y D ≫ (atPart I A X B ▷ Y) ▷ D) :=
  ⟨observe_eq_interaction, observe_empty, reading_no_meeting, ⟨observe_conj, reading_conj⟩,
    observe_comm, whole_part_comm, disjoint_comm⟩

/-- If an action on neighbouring pairs is `a + b σ`, the two overlapping actions fail to commute by
`b²` times the commutator of the crossings. -/
theorem overlap_commutator {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (a b : R) (s t : A) :
    (a • 1 + b • s) * (a • 1 + b • t) - (a • 1 + b • t) * (a • 1 + b • s)
      = (b * b) • (s * t - t * s) := by
  simp only [add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, smul_sub, mul_comm b a]
  abel

end MathlibExt.CategoricalObservation
