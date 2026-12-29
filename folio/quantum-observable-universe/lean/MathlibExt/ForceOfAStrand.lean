import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Monoidal.Linear
import Mathlib.Tactic.Module
import MathlibExt.MugerCentre

/-!
# The force of a strand

`C` is a braided monoidal category and `Y` an object with a dual `D` (`ExactPairing Y D`, so
`ε_ Y D : D ⊗ Y ⟶ 𝟙`). The pair `D ⊗ Y` acts on every object `X`: the strand `Y` goes once round
`X` and closes with its dual (`act`).

No fibre functor, basis, simple object or quantum group is used.

* `act_natural`: the action is natural in `X`.
* `act_eq_passage`: it is the closed passage of `X` between `Y` and `D`, one crossing of each
  handedness.
* `act_eq_phase_iff`: the action is the closing of the pair followed by `χ : X ⟶ X` exactly when
  the double braiding of `Y` and `X` is `Y ◁ χ`. With `χ = 𝟙`: exactly when `Y` and `X` are transparent.
* `phase_tensor`: phases multiply along `X ⊗ X'`.
* `Carrier`: a complement of the vacuum in `D ⊗ Y`. `force_eq_zero_iff`: the carrier does nothing
  to `X` exactly when the double braiding is a phase. `carrier_zero_iff`: there is no carrier exactly when
  the closing `D ⊗ Y ⟶ 𝟙` is an isomorphism.
* `no_hidden_vacuum_iff`: the carrier has no invariant state exactly when every state of the pair is
  a multiple of the vacuum.
* `force_self`: if the double crossing of `Y` with itself is `z (1 + h β)`, the force of `Y` on
  `Y` is `z h` times the closing of one crossing.
* `doubleBraiding_eq_id_of_volume_forms`: if the double braiding of `V` and `W` is a scalar, and `V ⊗ V` and
  `W ⊗ (W ⊗ W)` have maps to `𝟙` that stay epi after tensoring, then `V` and `W` are transparent.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

theorem doubleBraiding_natural {X X' Y Y' : C} (f : Y ⟶ Y') (g : X ⟶ X') :
    (f ⊗ₘ g) ≫ doubleBraiding Y' X' = doubleBraiding Y X ≫ (f ⊗ₘ g) := by
  simp [doubleBraiding]

section Close

variable {Y D : C} [ExactPairing Y D]

/-- Close the strand `Y` with its dual after an operator on `Y ⊗ X`. -/
def close {X Z : C} (g : Y ⊗ X ⟶ Y ⊗ Z) : (D ⊗ Y) ⊗ X ⟶ Z :=
  (α_ D Y X).hom ≫ D ◁ g ≫ (α_ D Y Z).inv ≫ ε_ Y D ▷ Z ≫ (λ_ Z).hom

/-- Opening the pair again recovers the operator. -/
theorem open_close {X Z : C} (g : Y ⊗ X ⟶ Y ⊗ Z) :
    (λ_ (Y ⊗ X)).inv ≫ η_ Y D ▷ (Y ⊗ X) ≫ (α_ Y D (Y ⊗ X)).hom ≫ Y ◁ (α_ D Y X).inv
      ≫ Y ◁ close (D := D) g = g := by
  have key : (λ_ (Y ⊗ X)).inv ≫ η_ Y D ▷ (Y ⊗ X) ≫ (α_ Y D (Y ⊗ X)).hom ≫ Y ◁ (α_ D Y X).inv
      ≫ Y ◁ close (D := D) g
      = g ≫ (λ_ (Y ⊗ Z)).inv ≫ η_ Y D ▷ (Y ⊗ Z) ≫ (α_ Y D (Y ⊗ Z)).hom ≫ Y ◁ (α_ D Y Z).inv
        ≫ Y ◁ (ε_ Y D ▷ Z) ≫ Y ◁ (λ_ Z).hom := by
    simp only [close, MonoidalCategory.whiskerLeft_comp, whiskerLeft_inv_hom_assoc]
    rw [leftUnitor_inv_naturality_assoc, whisker_exchange_assoc]
    simp
  rw [key]
  have snake : (λ_ (Y ⊗ Z)).inv ≫ η_ Y D ▷ (Y ⊗ Z) ≫ (α_ Y D (Y ⊗ Z)).hom ≫ Y ◁ (α_ D Y Z).inv
        ≫ Y ◁ (ε_ Y D ▷ Z) ≫ Y ◁ (λ_ Z).hom
      = ((λ_ Y).inv ≫ (η_ Y D ▷ Y ≫ (α_ Y D Y).hom ≫ Y ◁ ε_ Y D) ≫ (ρ_ Y).hom) ▷ Z := by
    monoidal
  rw [snake, ExactPairing.evaluation_coevaluation]
  simp

theorem close_injective {X Z : C} {g g' : Y ⊗ X ⟶ Y ⊗ Z}
    (h : close (D := D) g = close g') : g = g' := by
  rw [← open_close (D := D) g, h, open_close]

theorem close_whiskerLeft {X Z : C} (χ : X ⟶ Z) :
    close (D := D) (Y ◁ χ) = ε_ Y D ▷ X ≫ (λ_ X).hom ≫ χ := by
  simp only [close]
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc, leftUnitor_naturality]
  simp

variable (Y D)

/-- **The action of the pair `D ⊗ Y` on `X`**: `Y` goes once round `X` and closes with `D`. -/
def act (X : C) : (D ⊗ Y) ⊗ X ⟶ X := close (doubleBraiding Y X)

theorem act_natural {X X' : C} (f : X ⟶ X') :
    (D ⊗ Y) ◁ f ≫ act Y D X' = act Y D X ≫ f := by
  have h := doubleBraiding_natural (𝟙 Y) f
  simp only [id_tensorHom] at h
  simp only [act, close, Category.assoc]
  rw [associator_naturality_right_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, h,
    MonoidalCategory.whiskerLeft_comp_assoc, associator_inv_naturality_right_assoc,
    whisker_exchange_assoc, leftUnitor_naturality]

/-- **The closed passage.** `X` crosses `Y` with one handedness and `D` with the other, then the
pair closes. -/
theorem act_eq_passage (X : C) :
    act Y D X = (α_ D Y X).hom ≫ D ◁ (β_ Y X).hom ≫ (α_ D X Y).inv ≫ (β_ X D).inv ▷ Y
      ≫ (α_ X D Y).hom ≫ X ◁ ε_ Y D ≫ (ρ_ X).hom := by
  have n : (β_ X (D ⊗ Y)).hom ≫ ε_ Y D ▷ X = X ◁ ε_ Y D ≫ (β_ X (𝟙_ C)).hom :=
    (braiding_naturality_right X (ε_ Y D)).symm
  have u : (β_ X (𝟙_ C)).hom ≫ (λ_ X).hom = (ρ_ X).hom := by simp
  have k : D ◁ (β_ X Y).hom ≫ (α_ D Y X).inv ≫ ε_ Y D ▷ X ≫ (λ_ X).hom
      = (α_ D X Y).inv ≫ (β_ X D).inv ▷ Y ≫ (α_ X D Y).hom ≫ X ◁ ε_ Y D ≫ (ρ_ X).hom := by
    rw [← u, ← reassoc_of% n, braiding_tensor_right_hom]
    simp
  simp only [act, close, doubleBraiding, MonoidalCategory.whiskerLeft_comp, Category.assoc, k]

/-- **Phase criterion.** -/
theorem act_eq_phase_iff (X : C) (χ : X ⟶ X) :
    act Y D X = ε_ Y D ▷ X ≫ (λ_ X).hom ≫ χ ↔ doubleBraiding Y X = Y ◁ χ := by
  rw [← close_whiskerLeft]
  exact ⟨fun h => close_injective h, fun h => by rw [act, h]⟩

/-- **Transparency criterion.** The pair only closes, whatever `X` is doing, exactly when `Y` and
`X` are transparent to each other. -/
theorem act_eq_vacuum_iff (X : C) :
    act Y D X = ε_ Y D ▷ X ≫ (λ_ X).hom ↔ doubleBraiding Y X = 𝟙 _ := by
  simpa using act_eq_phase_iff Y D X (𝟙 X)

/-- **A line exerts only phases**: if the pair `D ⊗ Y` is the vacuum, then `Y` meets every `X` by a
phase. The converse fails: a transparent `Y` of any size has the phase `𝟙`. -/
theorem line_meets_by_phase [IsIso (ε_ Y D)] (X : C) : ∃ χ : X ⟶ X, doubleBraiding Y X = Y ◁ χ :=
  ⟨(λ_ X).inv ≫ inv (ε_ Y D) ▷ X ≫ act Y D X, (act_eq_phase_iff Y D X _).1 (by
    simp [← comp_whiskerRight_assoc])⟩

end Close

/-- Going round `X ⊗ X'` is going round `X` and then round `X'`. -/
theorem doubleBraiding_tensor (Y X X' : C) :
    doubleBraiding Y (X ⊗ X') = (α_ Y X X').inv ≫ (β_ Y X).hom ▷ X' ≫ (α_ X Y X').hom
      ≫ X ◁ doubleBraiding Y X' ≫ (α_ X Y X').inv ≫ (β_ X Y).hom ▷ X' ≫ (α_ Y X X').hom := by
  simp [doubleBraiding, braiding_tensor_right_hom, braiding_tensor_left_hom]

/-- **Phases multiply.** -/
theorem phase_tensor {Y X X' : C} {χ : X ⟶ X} {χ' : X' ⟶ X'}
    (h : doubleBraiding Y X = Y ◁ χ) (h' : doubleBraiding Y X' = Y ◁ χ') :
    doubleBraiding Y (X ⊗ X') = Y ◁ (χ ⊗ₘ χ') := by
  have e : (β_ Y X).hom ▷ X' ≫ (α_ X Y X').hom ≫ X ◁ (Y ◁ χ') ≫ (α_ X Y X').inv
      ≫ (β_ X Y).hom ▷ X' = doubleBraiding Y X ▷ X' ≫ (Y ⊗ X) ◁ χ' := by
    rw [associator_inv_naturality_right_assoc, Iso.hom_inv_id_assoc, whisker_exchange, doubleBraiding,
      comp_whiskerRight_assoc]
  have e' := e =≫ (α_ Y X X').hom
  simp only [Category.assoc] at e'
  rw [doubleBraiding_tensor, h', e', h, tensorHom_def]
  simp

section Carrier

variable [Preadditive C] [MonoidalPreadditive C]
variable (Y D : C) [ExactPairing Y D]

/-- **The carrier of `Y`**: a complement `G` of the vacuum in `D ⊗ Y`. It exists, for example, when
idempotents split and the dimension of `Y` is a unit. -/
structure Carrier where
  /-- the carrier -/
  G : C
  /-- its inclusion in the pair -/
  incl : G ⟶ D ⊗ Y
  /-- the projection of the pair to the carrier -/
  proj : D ⊗ Y ⟶ G
  /-- the vacuum inside the pair -/
  vac : 𝟙_ C ⟶ D ⊗ Y
  incl_proj : incl ≫ proj = 𝟙 G
  incl_close : incl ≫ ε_ Y D = 0
  vac_close : vac ≫ ε_ Y D = 𝟙 _
  total : proj ≫ incl + ε_ Y D ≫ vac = 𝟙 _

variable {Y D}

/-- **The force of `Y` on `X`**: the carrier acts on `X`. -/
def force (c : Carrier Y D) (X : C) : c.G ⊗ X ⟶ X := c.incl ▷ X ≫ act Y D X

theorem force_natural (c : Carrier Y D) {X X' : C} (f : X ⟶ X') :
    c.G ◁ f ≫ force c X' = force c X ≫ f := by
  simp only [force, Category.assoc]
  rw [whisker_exchange_assoc, act_natural]

/-- **The phase operator of `Y` on `X`**: the vacuum part of the action. It is the closed loop of `Y`
around `X`, divided by the empty loop of `Y`. -/
def phaseOp (c : Carrier Y D) (X : C) : X ⟶ X := (λ_ X).inv ≫ c.vac ▷ X ≫ act Y D X

/-- The phaseOp commutes with every process on `X`, so it changes no state into another. -/
theorem phaseOp_natural (c : Carrier Y D) {X X' : C} (f : X ⟶ X') :
    f ≫ phaseOp c X' = phaseOp c X ≫ f := by
  simp only [phaseOp, Category.assoc]
  rw [← act_natural, leftUnitor_inv_naturality_assoc, whisker_exchange_assoc]

/-- **The action splits** into the vacuum part and the force. -/
theorem act_split (c : Carrier Y D) (X : C) :
    act Y D X = c.proj ▷ X ≫ force c X + ε_ Y D ▷ X ≫ (λ_ X).hom ≫ phaseOp c X := by
  have t : (c.proj ≫ c.incl + ε_ Y D ≫ c.vac) ▷ X ≫ act Y D X = act Y D X := by
    rw [c.total]; simp
  rw [MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, comp_whiskerRight_assoc,
    comp_whiskerRight_assoc] at t
  simp only [phaseOp, Iso.hom_inv_id_assoc]
  exact t.symm

/-- **No force exactly when the double braiding is a phase.** -/
theorem force_eq_zero_iff (c : Carrier Y D) (X : C) :
    force c X = 0 ↔ ∃ χ : X ⟶ X, doubleBraiding Y X = Y ◁ χ := by
  constructor
  · intro h
    refine ⟨(λ_ X).inv ≫ c.vac ▷ X ≫ act Y D X, (act_eq_phase_iff Y D X _).1 ?_⟩
    have t : (c.proj ≫ c.incl + ε_ Y D ≫ c.vac) ▷ X ≫ act Y D X = act Y D X := by
      rw [c.total]; simp
    rw [MonoidalPreadditive.add_whiskerRight, Preadditive.add_comp, comp_whiskerRight_assoc,
      comp_whiskerRight_assoc] at t
    change c.incl ▷ X ≫ act Y D X = 0 at h
    rw [h, Limits.comp_zero, zero_add] at t
    simp [t]
  · rintro ⟨χ, h⟩
    rw [force, (act_eq_phase_iff Y D X χ).2 h, ← comp_whiskerRight_assoc, c.incl_close]
    simp

/-- **The phase is unique**: if `Y` meets `X` by a phase, the phase is the phase operator. -/
theorem eq_phaseOp (c : Carrier Y D) {X : C} {χ : X ⟶ X} (h : doubleBraiding Y X = Y ◁ χ) :
    χ = phaseOp c X := by
  rw [phaseOp, (act_eq_phase_iff Y D X χ).2 h, ← comp_whiskerRight_assoc, c.vac_close]
  simp

/-- **A phase or a force**: `Y` meets `X` by its phase operator exactly when the force is zero. -/
theorem doubleBraiding_eq_phaseOp_iff (c : Carrier Y D) (X : C) :
    doubleBraiding Y X = Y ◁ phaseOp c X ↔ force c X = 0 := by
  rw [force_eq_zero_iff]
  exact ⟨fun h => ⟨_, h⟩, fun ⟨χ, h⟩ => by rw [← eq_phaseOp c h, h]⟩

/-- The vacuum gets no phase. -/
theorem phaseOp_unit (c : Carrier Y D) : phaseOp c (𝟙_ C) = 𝟙 _ :=
  (eq_phaseOp c (by simp [doubleBraiding])).symm

/-- **Phases multiply** where there is no force. -/
theorem phaseOp_tensor (c : Carrier Y D) {X X' : C} (h : force c X = 0) (h' : force c X' = 0) :
    phaseOp c (X ⊗ X') = phaseOp c X ⊗ₘ phaseOp c X' :=
  (eq_phaseOp c (phase_tensor ((doubleBraiding_eq_phaseOp_iff c X).2 h)
    ((doubleBraiding_eq_phaseOp_iff c X').2 h'))).symm

/-- **No carrier exactly when `Y` is a line**: the closing `D ⊗ Y ⟶ 𝟙` is an isomorphism. -/
theorem carrier_zero_iff (c : Carrier Y D) : 𝟙 c.G = 0 ↔ IsIso (ε_ Y D) := by
  constructor
  · intro h
    refine ⟨c.vac, ?_, c.vac_close⟩
    have p : c.proj ≫ c.incl = 0 := by
      rw [← Category.id_comp c.incl, h]; simp
    simpa [p] using c.total
  · intro h
    have i : c.incl = 0 := by
      rw [← cancel_mono (ε_ Y D), c.incl_close, Limits.zero_comp]
    rw [← c.incl_proj, i, Limits.zero_comp]

/-- **Phase or force**, the statements of this file for one strand together. -/
theorem phase_or_force (c : Carrier Y D) :
    (∀ {X X' : C} (f : X ⟶ X'), c.G ◁ f ≫ force c X' = force c X ≫ f) ∧
    (∀ {X X' : C} (f : X ⟶ X'), f ≫ phaseOp c X' = phaseOp c X ≫ f) ∧
    (∀ X, act Y D X = c.proj ▷ X ≫ force c X + ε_ Y D ▷ X ≫ (λ_ X).hom ≫ phaseOp c X) ∧
    (∀ X, doubleBraiding Y X = Y ◁ phaseOp c X ↔ force c X = 0) ∧
    (∀ {X : C} {χ : X ⟶ X}, doubleBraiding Y X = Y ◁ χ → χ = phaseOp c X) ∧
    phaseOp c (𝟙_ C) = 𝟙 _ ∧
    (∀ {X X' : C}, force c X = 0 → force c X' = 0 →
      phaseOp c (X ⊗ X') = phaseOp c X ⊗ₘ phaseOp c X') ∧
    (𝟙 c.G = 0 ↔ IsIso (ε_ Y D)) :=
  ⟨force_natural c, phaseOp_natural c, act_split c, doubleBraiding_eq_phaseOp_iff c,
    eq_phaseOp c, phaseOp_unit c, phaseOp_tensor c, carrier_zero_iff c⟩

/-- **The carrier hides no vacuum** exactly when every state of the pair is a multiple of the vacuum.
For a `Y` whose only endomorphisms are scalars this holds. It is a statement about one strand and is
not equivalent to the vanishing of the invariants of the whole adjoint object. -/
theorem no_hidden_vacuum_iff (c : Carrier Y D) :
    (∀ s : 𝟙_ C ⟶ c.G, s = 0) ↔ ∀ n : 𝟙_ C ⟶ D ⊗ Y, n = (n ≫ ε_ Y D) ≫ c.vac := by
  constructor
  · intro h n
    have t := congrArg (n ≫ ·) c.total
    simp only [Preadditive.comp_add, Category.comp_id] at t
    rw [← Category.assoc, h (n ≫ c.proj), Limits.zero_comp, zero_add] at t
    simpa using t.symm
  · intro h s
    have e := h (s ≫ c.incl)
    have z : (s ≫ c.incl) ≫ ε_ Y D = 0 := by rw [Category.assoc, c.incl_close, Limits.comp_zero]
    rw [z, Limits.zero_comp] at e
    rw [← Category.comp_id s, ← c.incl_proj, ← Category.assoc, e, Limits.zero_comp]

/-- **The force of a strand on a strand of the same kind.** -/
theorem force_self {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]
    (c : Carrier Y D) (z h : R)
    (hecke : doubleBraiding Y Y = z • (𝟙 _ + h • (β_ Y Y).hom)) :
    force c Y = (z * h) • (c.incl ▷ Y ≫ close (D := D) (β_ Y Y).hom) := by
  have one : c.incl ▷ Y ≫ close (D := D) (𝟙 (Y ⊗ Y)) = 0 := by
    have := close_whiskerLeft (Y := Y) (D := D) (𝟙 Y)
    rw [MonoidalCategory.whiskerLeft_id] at this
    rw [this, ← comp_whiskerRight_assoc, c.incl_close]
    simp
  have lin : close (D := D) (doubleBraiding Y Y)
      = z • (close (D := D) (𝟙 (Y ⊗ Y)) + h • close (D := D) (β_ Y Y).hom) := by
    rw [hecke]
    simp only [close, MonoidalLinear.whiskerLeft_smul, MonoidalPreadditive.whiskerLeft_add,
      Linear.smul_comp, Linear.comp_smul, Preadditive.add_comp, Preadditive.comp_add]
  rw [force, act, lin, Linear.comp_smul, Preadditive.comp_add, one, zero_add, Linear.comp_smul,
    smul_smul]

end Carrier

section Volume

variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

theorem doubleBraiding_unit (Y : C) : doubleBraiding Y (𝟙_ C) = 𝟙 _ := by simp [doubleBraiding]

theorem doubleBraiding_symm_scalar {V W : C} {r : R} (h : doubleBraiding V W = r • 𝟙 _) :
    doubleBraiding W V = r • 𝟙 _ := by
  have : (β_ V W).hom ≫ doubleBraiding W V = doubleBraiding V W ≫ (β_ V W).hom := by simp [doubleBraiding]
  rw [← cancel_epi (β_ V W).hom, this, h]
  simp

theorem scalar_tensor {Y X X' : C} {r s : R} (h : doubleBraiding Y X = r • 𝟙 _)
    (h' : doubleBraiding Y X' = s • 𝟙 _) : doubleBraiding Y (X ⊗ X') = (r * s) • 𝟙 _ := by
  have a : doubleBraiding Y X = Y ◁ (r • 𝟙 X) := by rw [h, MonoidalLinear.whiskerLeft_smul]; simp
  have b : doubleBraiding Y X' = Y ◁ (s • 𝟙 X') := by rw [h', MonoidalLinear.whiskerLeft_smul]; simp
  rw [phase_tensor a b, tensorHom_def, MonoidalLinear.smul_whiskerRight,
    MonoidalLinear.whiskerLeft_smul]
  simp [MonoidalLinear.whiskerLeft_smul, smul_smul, mul_comm]

/-- A map from `X` to the vacuum trivialises the phase of `X`. -/
theorem scalar_of_volume {Y X : C} {r : R} (h : doubleBraiding Y X = r • 𝟙 _) (π : X ⟶ 𝟙_ C)
    [Epi (Y ◁ π)] : r • 𝟙 Y = 𝟙 Y := by
  have n := doubleBraiding_natural (𝟙 Y) π
  rw [id_tensorHom, doubleBraiding_unit, h, Category.comp_id, Linear.smul_comp, Category.id_comp] at n
  have e : r • 𝟙 (Y ⊗ 𝟙_ C) = 𝟙 _ := by
    rw [← cancel_epi (Y ◁ π)]; simpa using n.symm
  have : (ρ_ Y).inv ≫ (r • 𝟙 (Y ⊗ 𝟙_ C)) ≫ (ρ_ Y).hom = 𝟙 Y := by rw [e]; simp
  simpa using this

/-- **Two volume forms of coprime degree make the strands transparent.** If `V` and `W` meet by a
scalar, `V ⊗ V` maps onto `𝟙` and `W ⊗ (W ⊗ W)` maps onto `𝟙`, then the scalar acts as `1`. -/
theorem doubleBraiding_eq_id_of_volume_forms {V W : C} {r : R} (h : doubleBraiding V W = r • 𝟙 _)
    (π₂ : V ⊗ V ⟶ 𝟙_ C) (π₃ : W ⊗ (W ⊗ W) ⟶ 𝟙_ C) [Epi (W ◁ π₂)] [Epi (V ◁ π₃)] :
    doubleBraiding V W = 𝟙 _ := by
  have h' := doubleBraiding_symm_scalar h
  have two : (r * r) • 𝟙 W = 𝟙 W := scalar_of_volume (scalar_tensor h' h') π₂
  have three : (r * (r * r)) • 𝟙 V = 𝟙 V :=
    scalar_of_volume (scalar_tensor h (scalar_tensor h h)) π₃
  have a : (r * r) • 𝟙 (V ⊗ W) = 𝟙 _ := by
    have := congrArg (V ◁ ·) two
    simpa [MonoidalLinear.whiskerLeft_smul] using this
  have b : (r * (r * r)) • 𝟙 (V ⊗ W) = 𝟙 _ := by
    have := congrArg (· ▷ W) three
    simpa [MonoidalLinear.smul_whiskerRight] using this
  rw [h]
  calc r • 𝟙 (V ⊗ W) = r • ((r * r) • 𝟙 (V ⊗ W)) := by rw [a]
    _ = 𝟙 _ := by rw [smul_smul, b]

end Volume

end MathlibExt.ForceOfAStrand
