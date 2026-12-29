import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Algebra.FreeMonoid.Basic
import Mathlib.GroupTheory.Congruence.Hom

/-!
# Transparency, restriction and the double braiding in a braided monoidal category

Attack E1 of the structural-gaps synthesis (litlfred/qou PR #14200, gap E): does restriction
(a presheaf map `End(X ⊗ Y) → End X`) exist on transparent objects, in a general braided
monoidal category? Preregistered in
`computations/probes/muger_alpha_transparency/PREREGISTRATION.md`.

Definitions follow Müger, *Modular categories* (arXiv 1201.6593), Def. 4.3: `X` and `Y`
**commute** (are mutually transparent) when the double braiding
`β_{X,Y} ≫ β_{Y,X}` is the identity.

## Results

* `transparent_iff_over_eq_under` (E1-a): `X, Y` are transparent iff the over and under
  isomorphisms `X ⊗ Y ≅ Y ⊗ X` coincide.
* `conj_over_eq_conj_under` (E1-a): conjugating an operator `g : Y ⟶ Y` across the crossing gives
  `X ◁ g` along both paths, for all `X, Y`. Transparency governs the transport of states, never
  of operators.
* `comm_of_restriction` (E1-b, no-go): if a multiplicative retraction
  `r : End(X ⊗ X) → End X` of the whiskering `f ↦ f ▷ X` exists, then `End X` is commutative.
  No transparency hypothesis is used, so transparency cannot supply restriction: in a symmetric
  category every object is transparent, and objects with non-commutative endomorphisms there
  admit no restriction.
* `vacuumRestrict` and its lemmas (E1-c): with a split vacuum `η ≫ ε = 𝟙` on `Y`, the
  conditional expectation `r F = ι ≫ F ≫ π` retracts whiskering, is an `End X`-bimodule map, and
  is multiplicative when the first factor stabilises the vacuum. The double braiding stabilises
  the vacuum and restricts to `𝟙` for all `X, Y`.
* `transparent_unit_left`, `transparent_symm`: the unit is transparent to everything, and
  transparency is symmetric.

All statements are over an arbitrary braided monoidal category (no linear structure, no ring,
no ribbon structure).
-/

namespace MathlibExt.MugerCentre

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The double braiding (monodromy) `β_{X,Y} ≫ β_{Y,X} : X ⊗ Y ⟶ X ⊗ Y`. -/
def doubleBraiding (X Y : C) : X ⊗ Y ⟶ X ⊗ Y := (β_ X Y).hom ≫ (β_ Y X).hom

/-- `X` and `Y` are mutually transparent (they *commute* in Müger's sense). -/
def Transparent (X Y : C) : Prop := doubleBraiding X Y = 𝟙 (X ⊗ Y)

/-- The Müger centralizer condition: `X` is transparent to every object of `S`. -/
def InCentralizer (S : C → Prop) (X : C) : Prop := ∀ Y, S Y → Transparent X Y

/-- The Müger (symmetric) centre condition: `X` is transparent to every object. -/
def InMugerCentre (X : C) : Prop := ∀ Y : C, Transparent X Y

/-- E1-a: transparency is exactly the coincidence of the over and under isomorphisms. -/
theorem transparent_iff_over_eq_under (X Y : C) :
    Transparent X Y ↔ (β_ X Y).hom = (β_ Y X).inv := by
  unfold Transparent doubleBraiding
  constructor
  · intro h
    calc (β_ X Y).hom = (β_ X Y).hom ≫ (β_ Y X).hom ≫ (β_ Y X).inv := by simp
      _ = 𝟙 _ ≫ (β_ Y X).inv := by rw [← Category.assoc, h]
      _ = (β_ Y X).inv := Category.id_comp _
  · intro h
    rw [h]
    simp

/-- Transparency is symmetric. -/
theorem transparent_symm {X Y : C} (h : Transparent X Y) : Transparent Y X := by
  rw [transparent_iff_over_eq_under] at h ⊢
  calc (β_ Y X).hom = (β_ X Y).inv ≫ (β_ X Y).hom ≫ (β_ Y X).hom := by simp
    _ = (β_ X Y).inv ≫ (β_ Y X).inv ≫ (β_ Y X).hom := by rw [h]
    _ = (β_ X Y).inv := by simp

/-- The unit is transparent to every object. -/
theorem transparent_unit_left (X : C) : Transparent (𝟙_ C) X := by
  unfold Transparent doubleBraiding
  rw [braiding_tensorUnit_left, braiding_tensorUnit_right]
  simp

/-- The centralizer is closed under `⊗` (Müger, Rem. 4.4.3), from the hexagon identities. -/
theorem transparent_tensor_right {X Y Z : C} (hY : Transparent X Y) (hZ : Transparent X Z) :
    Transparent X (Y ⊗ Z) := by
  rw [transparent_iff_over_eq_under] at hY hZ ⊢
  rw [braiding_tensor_right_hom, braiding_tensor_left_inv, hY, hZ]

/-- E1-a: conjugating an operator across the crossing over and under gives the same result,
`X ◁ g`, for every pair of objects (naturality of the braiding). -/
theorem conj_over_eq_conj_under (X Y : C) (g : Y ⟶ Y) :
    (β_ X Y).hom ≫ (g ▷ X) ≫ (β_ X Y).inv = X ◁ g ∧
      (β_ Y X).inv ≫ (g ▷ X) ≫ (β_ Y X).hom = X ◁ g := by
  constructor
  · rw [← Category.assoc, ← braiding_naturality_right]
    simp
  · rw [braiding_naturality_left]
    simp

/-- E1-b (no-go). A multiplicative retraction of the whiskering `End X → End(X ⊗ X)` forces
`End X` to be commutative. The braiding is the witness: it conjugates `f ▷ X` to `X ◁ f`, and
`X ◁ f` commutes with every `g ▷ X`. -/
theorem comm_of_restriction (X : C) (r : (X ⊗ X ⟶ X ⊗ X) → (X ⟶ X))
    (hmul : ∀ F G, r (F ≫ G) = r F ≫ r G) (hid : r (𝟙 _) = 𝟙 _)
    (hret : ∀ f : X ⟶ X, r (f ▷ X) = f) (f h : X ⟶ X) : h ≫ f = f ≫ h := by
  set u := r (β_ X X).hom with hu
  set u' := r (β_ X X).inv with hu'
  have huu' : u ≫ u' = 𝟙 X := by rw [hu, hu', ← hmul]; simp [hid]
  have hu'u : u' ≫ u = 𝟙 X := by rw [hu, hu', ← hmul]; simp [hid]
  -- `X ◁ f = β⁻¹ ≫ (f ▷ X) ≫ β`, hence `r (X ◁ f) = u' ≫ f ≫ u`.
  have hwl : r (X ◁ f) = u' ≫ f ≫ u := by
    have : X ◁ f = (β_ X X).inv ≫ (f ▷ X) ≫ (β_ X X).hom := by
      rw [braiding_naturality_left]; simp
    rw [this, hmul, hmul, hret]
  -- interchange: `(g ▷ X) ≫ (X ◁ f) = (X ◁ f) ≫ (g ▷ X)`
  have hcomm : ∀ g : X ⟶ X, g ≫ (u' ≫ f ≫ u) = (u' ≫ f ≫ u) ≫ g := by
    intro g
    have e : (g ▷ X) ≫ (X ◁ f) = (X ◁ f) ≫ (g ▷ X) := (whisker_exchange g f).symm
    have := congrArg r e
    rwa [hmul, hmul, hret, hwl] at this
  have key := hcomm (u' ≫ h ≫ u)
  -- conjugate back by `u`
  have key' := congrArg (fun k => u ≫ k ≫ u') key
  simp only [Category.assoc, reassoc_of% huu', huu', Category.comp_id]
    at key'
  exact key'

/-! ## E1-c: restriction along a split vacuum -/

section Vacuum

variable {X Y : C} (η : 𝟙_ C ⟶ Y) (ε : Y ⟶ 𝟙_ C)

omit [BraidedCategory C] in
/-- Inclusion of `X` as the vacuum sector `X ⊗ 𝟙 ⊂ X ⊗ Y`. -/
def vacIn : X ⟶ X ⊗ Y := (ρ_ X).inv ≫ X ◁ η

omit [BraidedCategory C] in
/-- Projection `X ⊗ Y ⟶ X` onto the vacuum sector. -/
def vacOut : X ⊗ Y ⟶ X := X ◁ ε ≫ (ρ_ X).hom

omit [BraidedCategory C] in
/-- The vacuum conditional expectation `End(X ⊗ Y) → End X`. -/
def vacuumRestrict (F : X ⊗ Y ⟶ X ⊗ Y) : X ⟶ X := vacIn (X := X) η ≫ F ≫ vacOut (X := X) ε

variable {η ε}

omit [BraidedCategory C] in
theorem vacIn_vacOut (hv : η ≫ ε = 𝟙 _) : vacIn (X := X) η ≫ vacOut (X := X) ε = 𝟙 X := by
  unfold vacIn vacOut
  simp only [Category.assoc]
  rw [← Category.assoc (X ◁ η), ← whiskerLeft_comp, hv]
  simp

omit [BraidedCategory C] in
/-- The vacuum restriction retracts whiskering: `r (f ▷ Y) = f`. -/
theorem vacuumRestrict_whiskerRight (hv : η ≫ ε = 𝟙 _) (f : X ⟶ X) :
    vacuumRestrict η ε (f ▷ Y) = f := by
  unfold vacuumRestrict vacIn vacOut
  simp only [Category.assoc]
  rw [whisker_exchange_assoc, ← whiskerLeft_comp_assoc, hv]
  simp

omit [BraidedCategory C] in
/-- The vacuum restriction is an `End X`-bimodule map. -/
theorem vacuumRestrict_bimodule (f g : X ⟶ X) (F : X ⊗ Y ⟶ X ⊗ Y) :
    vacuumRestrict η ε ((f ▷ Y) ≫ F ≫ (g ▷ Y)) = f ≫ vacuumRestrict η ε F ≫ g := by
  unfold vacuumRestrict vacIn vacOut
  simp only [Category.assoc]
  rw [whisker_exchange_assoc, ← whisker_exchange_assoc g ε,
    ← rightUnitor_inv_naturality_assoc, rightUnitor_naturality]

omit [BraidedCategory C] in
/-- `F` stabilises the vacuum sector. -/
def StabilisesVacuum (F : X ⊗ Y ⟶ X ⊗ Y) : Prop :=
  ∃ g : X ⟶ X, vacIn (X := X) η ≫ F = g ≫ vacIn (X := X) η

omit [BraidedCategory C] in
/-- On the vacuum stabiliser the restriction is multiplicative. -/
theorem vacuumRestrict_comp (hv : η ≫ ε = 𝟙 _) {F : X ⊗ Y ⟶ X ⊗ Y}
    (hF : StabilisesVacuum (η := η) F) (G : X ⊗ Y ⟶ X ⊗ Y) :
    vacuumRestrict η ε (F ≫ G) = vacuumRestrict η ε F ≫ vacuumRestrict η ε G := by
  obtain ⟨g, hg⟩ := hF
  have hrF : vacuumRestrict η ε F = g := by
    unfold vacuumRestrict
    rw [← Category.assoc, hg, Category.assoc, vacIn_vacOut hv, Category.comp_id]
  rw [hrF]
  unfold vacuumRestrict
  simp only [Category.assoc]
  rw [← Category.assoc (vacIn (X := X) η) F, hg, Category.assoc]

/-- The double braiding fixes the vacuum sector pointwise, for every `X, Y`. -/
theorem vacIn_doubleBraiding : vacIn (X := X) η ≫ doubleBraiding X Y = vacIn (X := X) η := by
  unfold vacIn doubleBraiding
  simp only [Category.assoc]
  rw [braiding_naturality_right_assoc, braiding_naturality_left,
    braiding_tensorUnit_right, braiding_tensorUnit_left]
  simp

theorem doubleBraiding_stabilisesVacuum : StabilisesVacuum (η := η) (doubleBraiding X Y) :=
  ⟨𝟙 X, by rw [vacIn_doubleBraiding, Category.id_comp]⟩

/-- The vacuum restriction of the double braiding is the identity, with no transparency
hypothesis: the expectation onto the vacuum sector cannot see the monodromy. -/
theorem vacuumRestrict_doubleBraiding (hv : η ≫ ε = 𝟙 _) :
    vacuumRestrict η ε (doubleBraiding X Y) = 𝟙 X := by
  unfold vacuumRestrict
  rw [← Category.assoc, vacIn_doubleBraiding, vacIn_vacOut hv]

/-- **Vacuum restriction** (bundled). With a split vacuum `η ≫ ε = 𝟙` on `Y`, the vacuum
expectation `End(X ⊗ Y) → End X` retracts whiskering, is an `End X`-bimodule map, is
multiplicative on the vacuum stabiliser, and sends the double braiding to `𝟙`. -/
theorem vacuum_restriction (hv : η ≫ ε = 𝟙 _) :
    (∀ f : X ⟶ X, vacuumRestrict η ε (f ▷ Y) = f) ∧
    (∀ (f g : X ⟶ X) (F : X ⊗ Y ⟶ X ⊗ Y),
      vacuumRestrict η ε ((f ▷ Y) ≫ F ≫ (g ▷ Y)) = f ≫ vacuumRestrict η ε F ≫ g) ∧
    (∀ F G : X ⊗ Y ⟶ X ⊗ Y, StabilisesVacuum (η := η) F →
      vacuumRestrict η ε (F ≫ G) = vacuumRestrict η ε F ≫ vacuumRestrict η ε G) ∧
    vacuumRestrict η ε (doubleBraiding X Y) = 𝟙 X :=
  ⟨vacuumRestrict_whiskerRight hv, vacuumRestrict_bimodule,
    fun _ G hF => vacuumRestrict_comp hv hF G, vacuumRestrict_doubleBraiding hv⟩

end Vacuum

/-! ## E1-d: the trace-monoid case

Letters `a, b` with `I a b` commute. Erasing the letters outside `Γ` is a monoid endomorphism of
the trace monoid (Cartier–Foata, Diekert), with no hypothesis on `I` or `Γ`: restriction is free
here because a trace factors into letters, which `End(X ⊗ Y)` of a braided category does not. -/

section TraceMonoid

variable {α : Type*} (I : α → α → Prop)

/-- The commutation relation `ab ~ ba` for independent letters. -/
def commRel : FreeMonoid α → FreeMonoid α → Prop :=
  fun x y => ∃ a b, I a b ∧ x = FreeMonoid.of a * FreeMonoid.of b ∧
    y = FreeMonoid.of b * FreeMonoid.of a

/-- The trace monoid (free partially commutative monoid) of `(α, I)`. -/
abbrev TraceMonoid := (conGen (commRel I)).Quotient

/-- Any letter assignment into a monoid that sends independent letters to commuting elements
descends to the trace monoid. -/
def TraceMonoid.lift {M : Type*} [Monoid M] (φ : α → M)
    (hφ : ∀ a b, I a b → φ a * φ b = φ b * φ a) : TraceMonoid I →* M :=
  (conGen (commRel I)).lift (FreeMonoid.lift φ) (by
    refine Con.conGen_le.2 ?_
    rintro x y ⟨a, b, hab, rfl, rfl⟩
    simp [Con.ker_rel, hφ a b hab])

/-- Restriction in the trace-monoid case: erasing the letters outside `Γ`. -/
def TraceMonoid.erase (Γ : Set α) [DecidablePred (· ∈ Γ)] : TraceMonoid I →* TraceMonoid I :=
  TraceMonoid.lift I (fun a => if a ∈ Γ then ((FreeMonoid.of a : FreeMonoid α) : TraceMonoid I)
    else 1) (by
    intro a b hab
    by_cases ha : a ∈ Γ <;> by_cases hb : b ∈ Γ <;> simp only [ha, hb, if_true, if_false,
      one_mul, mul_one]
    rw [← Con.coe_mul, ← Con.coe_mul]
    exact (Con.eq _).2 (ConGen.Rel.of _ _ ⟨a, b, hab, rfl, rfl⟩))

theorem TraceMonoid.erase_of_mem (Γ : Set α) [DecidablePred (· ∈ Γ)] {a : α} (ha : a ∈ Γ) :
    TraceMonoid.erase I Γ (FreeMonoid.of a : TraceMonoid I) = (FreeMonoid.of a : TraceMonoid I) := by
  simp [TraceMonoid.erase, TraceMonoid.lift, ha]

theorem TraceMonoid.erase_of_not_mem (Γ : Set α) [DecidablePred (· ∈ Γ)] {a : α} (ha : a ∉ Γ) :
    TraceMonoid.erase I Γ (FreeMonoid.of a : TraceMonoid I) = 1 := by
  simp [TraceMonoid.erase, TraceMonoid.lift, ha]

end TraceMonoid

end MathlibExt.MugerCentre
