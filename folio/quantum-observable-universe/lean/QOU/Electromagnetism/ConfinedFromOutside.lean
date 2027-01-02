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
* `natural_history`: the same for any kind of probe that is one map on every object and commutes with
  every process, for bodies on several strands at once.
* `photon`, `photon_natural`, `photon_on_bodies`: the four-term element `1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹`
  on three equal bodies is such a probe, so it sees of a body only how the whole body crosses.
* `conj_outside_blind`, `conj_beside`: conjugating inside a body, or beside it, does not change the
  operator of an outside probe.
* `electric_from_outside`: a symmetry `g` of the states, for example the electric charge symmetry. If all
  inner processes commute with `g`, and `g` is the number `a` on `B`, then `n` readings give `a ^ n`.
* `vacuum_insertion`: taking a vector out of the vacuum that `g` fixes commutes with `g`. So the inside
  may use the vacuum.
* `choice_of_insertion`: a process inside two strands gives one of two numbers, according to the way
  the body is inserted, so the number is not fixed by the label alone.
* `part_once`, `part_twice`: two equally weighted places. A probe of one place sees the mean the first
  time. The second time it sees whether the places were exchanged, by the square of the difference.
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

section Natural

universe v₁ u₁ v₂ u₂

variable {𝒞 : Type u₁} [Category.{v₁} 𝒞] {𝒟 : Type u₂} [Category.{v₂} 𝒟] {F : 𝒞 ⥤ 𝒟}

/-- A history for a general probe: for each `(T, U)` the process `T` happens inside, then `U` acts.
`F` says how the probe sees an object: `X` next to a probe, or `X` on three strands. -/
def naturalHistory {X : 𝒞} : List ((X ⟶ X) × (F ⟶ F)) → (F.obj X ⟶ F.obj X)
  | [] => 𝟙 _
  | (T, U) :: l => F.map T ≫ U.app X ≫ naturalHistory l

/-- What the probe does, without the inside. -/
def probe (X : 𝒞) : List (F ⟶ F) → (F.obj X ⟶ F.obj X)
  | [] => 𝟙 _
  | U :: l => U.app X ≫ probe X l

theorem probe_natural {X Y : 𝒞} (T : X ⟶ Y) (l : List (F ⟶ F)) :
    probe X l ≫ F.map T = F.map T ≫ probe Y l := by
  induction l with
  | nil => simp [probe]
  | cons U l ih => rw [probe, probe, Category.assoc, ih, U.naturality_assoc]

theorem swap_assoc {X Y : 𝒞} {T : X ⟶ Y} {Z : 𝒟} {g : F.obj Y ⟶ Z} (U : F ⟶ F) :
    U.app X ≫ F.map T ≫ g = F.map T ≫ U.app Y ≫ g := by rw [← U.naturality_assoc]

/-- **Every outside probe sees the body only.** What happens inside `X`, from the way `i` in to the
way `p` out, is one process of `B`. Then the probe acts on `B` itself. -/
theorem natural_history {X : 𝒞} {B B' : 𝒞} (i : B ⟶ X) (p : X ⟶ B') (l : List ((X ⟶ X) × (F ⟶ F))) :
    F.map i ≫ naturalHistory l ≫ F.map p =
      F.map (i ≫ ((l.map Prod.fst).foldr (fun T S => T ≫ S) (𝟙 X)) ≫ p) ≫ probe B' (l.map Prod.snd) := by
  have e : ∀ l : List ((X ⟶ X) × (F ⟶ F)), naturalHistory l =
      F.map ((l.map Prod.fst).foldr (fun T S => T ≫ S) (𝟙 X)) ≫ probe X (l.map Prod.snd) := by
    intro l
    induction l with
    | nil => simp [naturalHistory, probe]
    | cons a l ih =>
      simp only [naturalHistory, ih, List.map_cons, List.foldr_cons, probe, F.map_comp, Category.assoc]
      rw [swap_assoc]
  rw [e, Category.assoc, probe_natural]
  simp

/-- **Conjugation inside does not change the operator of an outside probe.** -/
theorem conj_outside_blind {X : 𝒞} (u : X ≅ X) (U : F ⟶ F) :
    F.map u.hom ≫ U.app X ≫ F.map u.inv = U.app X := by
  rw [← U.naturality, ← F.map_comp_assoc]; simp

end Natural

omit [BraidedCategory C] in
/-- **Conjugation on other strands does not touch the body.** -/
theorem conj_beside {M X : C} (u : M ≅ M) (T : X ⟶ X) :
    u.hom ▷ X ≫ M ◁ T ≫ u.inv ▷ X = M ◁ T := by
  rw [whisker_exchange, ← comp_whiskerRight_assoc]; simp

/-- The first crossing on three equal strands. -/
def cross₀ (X : C) : X ⊗ (X ⊗ X) ≅ X ⊗ (X ⊗ X) :=
  (α_ X X X).symm ≪≫ whiskerRightIso (β_ X X) X ≪≫ α_ X X X

/-- The second crossing. -/
def cross₁ (X : C) : X ⊗ (X ⊗ X) ≅ X ⊗ (X ⊗ X) := whiskerLeftIso X (β_ X X)

/-- `T` on each of three strands. -/
abbrev thrice {X Y : C} (T : X ⟶ Y) : X ⊗ (X ⊗ X) ⟶ Y ⊗ (Y ⊗ Y) := T ⊗ₘ (T ⊗ₘ T)

theorem cross₀_natural {X Y : C} (T : X ⟶ Y) :
    (cross₀ X).hom ≫ thrice T = thrice T ≫ (cross₀ Y).hom := by
  simp only [cross₀, thrice, Iso.trans_hom, Iso.symm_hom, whiskerRightIso_hom, Category.assoc]
  rw [← associator_naturality]
  have h : (β_ X X).hom ▷ X ≫ ((T ⊗ₘ T) ⊗ₘ T) = ((T ⊗ₘ T) ⊗ₘ T) ≫ (β_ Y Y).hom ▷ Y := by
    simp only [← tensorHom_id, tensorHom_comp_tensorHom, braiding_naturality, Category.id_comp,
      Category.comp_id]
  rw [reassoc_of% h, ← reassoc_of% (associator_inv_naturality T T T)]

theorem cross₁_natural {X Y : C} (T : X ⟶ Y) :
    (cross₁ X).hom ≫ thrice T = thrice T ≫ (cross₁ Y).hom := by
  simp only [cross₁, thrice, whiskerLeftIso_hom, ← id_tensorHom, tensorHom_comp_tensorHom,
    braiding_naturality, Category.id_comp, Category.comp_id]

theorem cross₁_inv_natural {X Y : C} (T : X ⟶ Y) :
    (cross₁ X).inv ≫ thrice T = thrice T ≫ (cross₁ Y).inv := by
  rw [Iso.inv_comp_eq, ← Category.assoc, Iso.eq_comp_inv, cross₁_natural]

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

section Photon

/-- The four-term element on three copies of `X`. Words are read in the order in which they act. -/
def photon (φ₀ φ₁ φ₂ : R) (X : C) : X ⊗ (X ⊗ X) ⟶ X ⊗ (X ⊗ X) :=
  𝟙 _ + φ₀ • (cross₀ X).hom + φ₁ • (cross₁ X).hom + φ₂ • ((cross₀ X).hom ≫ (cross₁ X).inv)

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- **It commutes with every process that happens alike on the three strands.** -/
theorem photon_natural (φ₀ φ₁ φ₂ : R) {X Y : C} (T : X ⟶ Y) :
    photon φ₀ φ₁ φ₂ X ≫ thrice T = thrice T ≫ photon φ₀ φ₁ φ₂ Y := by
  have h : ((cross₀ X).hom ≫ (cross₁ X).inv) ≫ thrice T =
      thrice T ≫ (cross₀ Y).hom ≫ (cross₁ Y).inv := by
    rw [Category.assoc, cross₁_inv_natural, ← Category.assoc, cross₀_natural, Category.assoc]
  simp only [photon, Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp, Category.comp_id, cross₀_natural, cross₁_natural, h]

/-- **On three bodies it sees each body as one strand.** The insides `T₁`, `T₂`, `T₃` come to the
numbers `c₁`, `c₂`, `c₃`. -/
theorem photon_on_bodies (φ₀ φ₁ φ₂ : R) {X B : C} (i : B ⟶ X) (p : X ⟶ B) (T₁ T₂ T₃ : X ⟶ X)
    {c₁ c₂ c₃ : R} (h₁ : i ≫ T₁ ≫ p = c₁ • 𝟙 B) (h₂ : i ≫ T₂ ≫ p = c₂ • 𝟙 B)
    (h₃ : i ≫ T₃ ≫ p = c₃ • 𝟙 B) :
    thrice i ≫ photon φ₀ φ₁ φ₂ X ≫ (T₁ ⊗ₘ (T₂ ⊗ₘ T₃)) ≫ thrice p =
      (c₁ * c₂ * c₃) • photon φ₀ φ₁ φ₂ B := by
  rw [← reassoc_of% (photon_natural φ₀ φ₁ φ₂ i)]
  have e : thrice i ≫ (T₁ ⊗ₘ (T₂ ⊗ₘ T₃)) ≫ thrice p = (c₁ * c₂ * c₃) • 𝟙 _ := by
    simp only [thrice, tensorHom_comp_tensorHom, h₁, h₂, h₃]
    simp only [tensorHom_def, MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul,
      id_whiskerRight, whiskerLeft_id, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
      smul_smul]
    congr 1; ring
  rw [e]
  simp

end Photon

section Electric

universe v₃ u₃

variable {𝒮 : Type u₃} [Category.{v₃} 𝒮]

/-- A process happens, then the symmetry is read, and so on. -/
def readings {E : 𝒮} (g : E ⟶ E) : List (E ⟶ E) → (E ⟶ E)
  | [] => 𝟙 _
  | T :: l => T ≫ g ≫ readings g l

/-- The same processes without the readings. -/
def during {E : 𝒮} : List (E ⟶ E) → (E ⟶ E)
  | [] => 𝟙 _
  | T :: l => T ≫ during l

/-- **Reading a symmetry from outside.** `B` is put into `E` by `i`. The processes in `l` and `i`
commute with the symmetry, which is the number `a` on `B`. The way out `p` is not restricted. -/
theorem electric_from_outside {𝒮 : Type u₃} [Category.{v₃} 𝒮] [Preadditive 𝒮] {R : Type w}
    [CommRing R] [Linear R 𝒮] {B E Z : 𝒮} (g : E ⟶ E) {a : R} (l : List (E ⟶ E))
    (hl : ∀ T ∈ l, T ≫ g = g ≫ T) (i : B ⟶ E) (hi : i ≫ g = a • i) (p : E ⟶ Z) :
    i ≫ readings g l ≫ p = a ^ l.length • (i ≫ during l ≫ p) := by
  induction l generalizing i with
  | nil => simp [readings, during]
  | cons T l ih =>
    have h : (i ≫ T) ≫ g = a • (i ≫ T) := by
      rw [Category.assoc, hl T (by simp), ← Category.assoc, hi, Linear.smul_comp]
    have e : i ≫ readings g (T :: l) ≫ p = a • ((i ≫ T) ≫ readings g l ≫ p) := by
      rw [← Linear.smul_comp, ← h]; simp [readings]
    rw [e, ih (fun S hS => hl S (by simp [hS])) (i ≫ T) h, smul_smul, List.length_cons, pow_succ']
    simp [during]

/-- **The inside may use the vacuum.** `v` is a vector of `V` that the symmetry fixes. Putting it
next to `E` commutes with the symmetry, which acts on `V ⊗ E` by `gV ⊗ gE`. -/
theorem vacuum_insertion {𝒮 : Type u₃} [Category.{v₃} 𝒮] [MonoidalCategory 𝒮] {V E : 𝒮}
    (gV : V ⟶ V) (gE : E ⟶ E) (v : 𝟙_ 𝒮 ⟶ V) (hv : v ≫ gV = v) :
    ((λ_ E).inv ≫ v ▷ E) ≫ (gV ⊗ₘ gE) = gE ≫ (λ_ E).inv ≫ v ▷ E := by
  rw [Category.assoc, tensorHom_def, ← comp_whiskerRight_assoc, hv, ← whisker_exchange,
    leftUnitor_inv_naturality_assoc]

end Electric

/-- **The number of an inner process depends on how the body is inserted.** For a crossing `s` with
`(s - a) (s - b) = 0`, the two ways in `s - b` and `s - a` give the numbers `a` and `b`. -/
theorem choice_of_insertion {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {s : A} {a b : R}
    (h : s * s = (a + b) • s - (a * b) • (1 : A)) :
    s * (s - b • (1 : A)) = a • (s - b • (1 : A)) ∧ s * (s - a • (1 : A)) = b • (s - a • (1 : A)) := by
  constructor <;> simp only [mul_sub, h, mul_smul_comm, mul_one] <;> module

/-- **Two charges inside one body.** If the inside gives the weight `x` to the charge `a` and `y` to
`b`, the weights drop out for all `x`, `y` exactly when both charges are the same. -/
theorem mixed_charge_iff {R : Type*} [CommRing R] (a b t : R) :
    (∀ x y : R, x * a + y * b = t * (x + y)) ↔ a = t ∧ b = t := by
  refine ⟨fun h => ⟨by simpa using h 1 0, by simpa using h 0 1⟩, ?_⟩
  rintro ⟨rfl, rfl⟩ x y
  ring

/-- **A probe of one part, used once, in a model with two equally weighted places.** The probe reads
`g true` or `g false`. An exchange of the places changes nothing. -/
theorem part_once {R : Type*} [CommRing R] (g : Bool → R) : ∑ x, g (!x) = ∑ x, g x := by
  simp [add_comm]

/-- **Used twice in this model, it sees what happened in between**: the exchange changes the sum by the square of
the difference of the two values. -/
theorem part_twice {R : Type*} [CommRing R] (g : Bool → R) :
    ∑ x, g x * g x - ∑ x, g x * g (!x) = (g true - g false) ^ 2 := by
  simp
  ring

end QOU.Electromagnetism.ConfinedFromOutside
