import MathlibExt.ForceDegree

/-!
# The sector of a strand

`C` is a braided monoidal category and `Y` an object with a dual `D`.

* `InSector Y D X`: `X` is built from `𝟙`, `Y` and `D` by tensor products, finite sums and
  summands. This is the sector of `Y`.
* `transparent_dual`, `transparent_summand`: transparency passes to duals and to summands.
* `sectors_transparent`: if `Y` and `Z` are transparent to each other, so are all objects of their
  sectors.
* `Independent`: two sectors are transparent to each other and share only sums of `𝟙` and their
  summands.
* `sectors_transparent_of_volume_forms`: strands whose double braiding is a scalar, with volume
  forms of degree two and three, have sectors transparent to each other.
* `HasTrivialDet`: a strand of degree `k` whose determinant `Λᵏ Y` is `𝟙`.
* `ThreeStrands`: a line, a strand of degree two and a strand of degree three, independent in pairs.
* `HasTrivialDet.charge`: phases on a strand with trivial determinant count modulo the degree.
-/

set_option autoImplicit false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- **Transparency passes to the dual.** -/
theorem transparent_dual {Z Y D : C} [ExactPairing Y D] (h : Transparent Z Y) :
    Transparent Z D := by
  have t : doubleBraiding Z (D ⊗ Y)
      = (α_ Z D Y).inv ≫ doubleBraiding Z D ▷ Y ≫ (α_ Z D Y).hom := by
    rw [doubleBraiding_tensor, show doubleBraiding Z Y = 𝟙 _ from h]
    simp [doubleBraiding]
  have n := doubleBraiding_natural (𝟙 Z) (ε_ Y D)
  rw [id_tensorHom, show doubleBraiding Z (𝟙_ C) = 𝟙 _ from
    transparent_symm (transparent_unit_left Z), Category.comp_id, t] at n
  have k : doubleBraiding Z D ▷ Y ≫ (α_ Z D Y).hom ≫ Z ◁ ε_ Y D = (α_ Z D Y).hom ≫ Z ◁ ε_ Y D := by
    rw [← cancel_epi (α_ Z D Y).inv]; simpa using n.symm
  apply (tensorRightHomEquiv (Z ⊗ D) Y D Z).symm.injective
  simp only [tensorRightHomEquiv, Equiv.coe_fn_symm_mk]
  rw [← Category.assoc, ← Category.assoc, Category.assoc (doubleBraiding Z D ▷ Y), k]
  simp

variable [Preadditive C] [MonoidalPreadditive C]

/-- **The sector of `Y`** (with dual `D`): what `𝟙`, `Y` and `D` build by tensor products, finite
sums and summands. In `summand` the identity of `X` factors through `A` and `B` together, so `X` is
a summand of `A ⊕ B`; with `b = 0` it is a summand of `A`. -/
inductive InSector (Y D : C) : C → Prop
  | vacuum : InSector Y D (𝟙_ C)
  | strand : InSector Y D Y
  | dual : InSector Y D D
  | tensor {A B : C} (hA : InSector Y D A) (hB : InSector Y D B) : InSector Y D (A ⊗ B)
  | summand {A B X : C} (hA : InSector Y D A) (hB : InSector Y D B)
      (i : X ⟶ A) (p : A ⟶ X) (j : X ⟶ B) (r : B ⟶ X) (h : i ≫ p + j ≫ r = 𝟙 X) : InSector Y D X

/-- **Transparency passes to summands.** -/
theorem transparent_summand {Z A B X : C} (hA : Transparent Z A) (hB : Transparent Z B)
    (i : X ⟶ A) (p : A ⟶ X) (j : X ⟶ B) (r : B ⟶ X) (h : i ≫ p + j ≫ r = 𝟙 X) :
    Transparent Z X := by
  have one : ∀ {A : C} (_ : Transparent Z A) (i : X ⟶ A) (p : A ⟶ X),
      doubleBraiding Z X ≫ Z ◁ (i ≫ p) = Z ◁ (i ≫ p) := by
    intro A hA i p
    have n := doubleBraiding_natural (𝟙 Z) i
    rw [id_tensorHom, show doubleBraiding Z A = 𝟙 _ from hA, Category.comp_id] at n
    rw [MonoidalCategory.whiskerLeft_comp, ← Category.assoc, ← n]
  have e : doubleBraiding Z X ≫ Z ◁ (i ≫ p + j ≫ r) = Z ◁ (i ≫ p + j ≫ r) := by
    rw [MonoidalPreadditive.whiskerLeft_add, Preadditive.comp_add, one hA, one hB]
  rw [h] at e
  simpa [Transparent] using e

/-- What is transparent to a strand is transparent to its sector. -/
theorem transparent_sector {Z Y D : C} [ExactPairing Y D] (h : Transparent Z Y) {X : C}
    (hX : InSector Y D X) : Transparent Z X := by
  induction hX with
  | vacuum => exact transparent_symm (transparent_unit_left Z)
  | strand => exact h
  | dual => exact transparent_dual h
  | tensor _ _ a b => exact transparent_tensor_right a b
  | summand _ _ i p j r e a b => exact transparent_summand a b i p j r e

/-- **Transparent strands have transparent sectors.** -/
theorem sectors_transparent {Y D Z E : C} [ExactPairing Y D] [ExactPairing Z E]
    (h : Transparent Y Z) {A B : C} (hA : InSector Y D A) (hB : InSector Z E B) :
    Transparent A B :=
  transparent_symm (transparent_sector (transparent_symm (transparent_sector h hB)) hA)

/-- **Independent sectors**: no object of one has an effect on an object of the other, and they
share only what the vacuum builds. -/
structure Independent (Y D Z E : C) : Prop where
  transparent : ∀ {A B : C}, InSector Y D A → InSector Z E B → Transparent A B
  vacuum_only : ∀ {X : C}, InSector Y D X → InSector Z E X → InSector (𝟙_ C) (𝟙_ C) X

/-- Independence needs only the strands to be transparent, and the vacuum to be all they share. -/
theorem independent_iff {Y D Z E : C} [ExactPairing Y D] [ExactPairing Z E] :
    Independent Y D Z E ↔ Transparent Y Z ∧
      ∀ {X : C}, InSector Y D X → InSector Z E X → InSector (𝟙_ C) (𝟙_ C) X :=
  ⟨fun h => ⟨h.transparent .strand .strand, h.vacuum_only⟩,
    fun h => ⟨sectors_transparent h.1, h.2⟩⟩

/-- **Between independent sectors there is no force.** -/
theorem Independent.force_eq_zero {Y D Z E : C} [ExactPairing Y D] (h : Independent Y D Z E)
    (c : Carrier Y D) {X : C} (hX : InSector Z E X) : force c X = 0 :=
  (force_eq_zero_iff c X).2 ⟨𝟙 X, by
    rw [show doubleBraiding Y X = 𝟙 _ from h.transparent .strand hX]; simp⟩

variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **Volume forms of degree two and three separate the sectors**, if the strands meet by a scalar. -/
theorem sectors_transparent_of_volume_forms {V V' W W' : C} [ExactPairing V V']
    [ExactPairing W W'] {r : R} (h : doubleBraiding V W = r • 𝟙 _)
    (π₂ : V ⊗ V ⟶ 𝟙_ C) (π₃ : W ⊗ (W ⊗ W) ⟶ 𝟙_ C) [Epi (W ◁ π₂)] [Epi (V ◁ π₃)]
    {A B : C} (hA : InSector V V' A) (hB : InSector W W' B) : Transparent A B :=
  sectors_transparent (doubleBraiding_eq_id_of_volume_forms h π₂ π₃) hA hB

/-- **Trivial determinant in degree `k`**: `Y` has degree `k` and `Λᵏ Y` is the vacuum. -/
structure HasTrivialDet (c : R) (Y : C) (k : ℕ) : Prop where
  degree : HasDegree c Y k
  det : ∃ E : ExteriorPower c Y k, Nonempty (E.obj ≅ 𝟙_ C)

/-- A phase of the category acts on a strand with trivial determinant by a `k`-th root of `1`. -/
theorem HasTrivialDet.charge {c r : R} {Y : C} {k : ℕ} (h : HasTrivialDet c Y k)
    (φ : CategoryPhase C) (hφ : φ.app Y = r • 𝟙 Y) : r ^ k • 𝟙 (𝟙_ C) = 𝟙 (𝟙_ C) := by
  obtain ⟨E, ⟨i⟩⟩ := h.det
  exact charge_pow_eq_one φ hφ E i

/-- **Degree one with trivial determinant is no force at all**: the strand is the vacuum. -/
theorem HasTrivialDet.transparent_of_one {c : R} {Y : C} (h : HasTrivialDet c Y 1) (X : C) :
    Transparent Y X := by
  obtain ⟨E, ⟨i⟩⟩ := h.det
  let j : E.obj ⟶ Y := E.desc (ρ_ Y).hom (antisymm_one c _)
  have ij : ((ρ_ Y).inv ≫ E.π ≫ i.hom) ≫ i.inv ≫ j = 𝟙 Y := by
    rw [Category.assoc, Category.assoc, Iso.hom_inv_id_assoc, E.fac, Iso.inv_hom_id]
  exact transparent_symm (transparent_summand (B := 𝟙_ C)
    (transparent_symm (transparent_unit_left X)) (transparent_symm (transparent_unit_left X))
    _ _ 0 0 (by rw [ij]; simp))

/-- **Degree and determinant**, the statements for one strand together. -/
theorem degree_and_determinant {Y D : C} [ExactPairing Y D] {c : R} :
    (𝟙 (𝟙_ C) ≠ 0 → ∀ {k m : ℕ}, HasDegree c Y k → HasDegree c Y m → k = m) ∧
    (HasDegree c Y 1 → ∀ X : C, ∃ χ : X ⟶ X, doubleBraiding Y X = Y ◁ χ) ∧
    (∀ {z : R}, IsLine Y → (β_ Y Y).hom = z • 𝟙 _ → IsUnit (z - c) → HasDegree c Y 1) ∧
    (HasTrivialDet c Y 1 → ∀ X : C, Transparent Y X) ∧
    (∀ {k : ℕ} {r : R} (φ : CategoryPhase C), HasTrivialDet c Y k → φ.app Y = r • 𝟙 Y →
      r ^ k • 𝟙 (𝟙_ C) = 𝟙 (𝟙_ C)) :=
  ⟨fun nz _ _ h h' => degree_unique (D := D) nz h h', phase_of_degree_one, degree_one_of_line,
    HasTrivialDet.transparent_of_one, fun φ h hφ => h.charge φ hφ⟩

/-- **Independent sectors**, the statements for two strands together. -/
theorem independent_sectors {Y D Z E : C} [ExactPairing Y D] [ExactPairing Z E] :
    (Transparent Y Z → ∀ {A B : C}, InSector Y D A → InSector Z E B → Transparent A B) ∧
    (Independent Y D Z E → ∀ (c : Carrier Y D) {X : C}, InSector Z E X → force c X = 0) ∧
    (∀ {r : R}, doubleBraiding Y Z = r • 𝟙 _ → ∀ (π₂ : Y ⊗ Y ⟶ 𝟙_ C) (π₃ : Z ⊗ (Z ⊗ Z) ⟶ 𝟙_ C),
      Epi (Z ◁ π₂) → Epi (Y ◁ π₃) → Transparent Y Z) :=
  ⟨fun h _ _ hA hB => sectors_transparent h hA hB, fun h c _ hX => h.force_eq_zero c hX,
    fun h π₂ π₃ _ _ => doubleBraiding_eq_id_of_volume_forms h π₂ π₃⟩

/-- **Three independent strands**: a line, a strand of degree two and a strand of degree three, the
last two with trivial determinant. No power of the line is transparent to the line, and `V` and `W`
do not meet themselves by a phase, so all three act. The scalars `a`, `b` are the antisymmetry
scalars of `V` and `W`. -/
structure ThreeStrands (a b : R) (L L' V V' W W' : C) [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] : Prop where
  line : IsLine L
  line_acts : ∀ n : ℕ, 0 < n → ¬ Transparent (copies L n) L
  two : HasTrivialDet a V 2
  two_acts : ¬ ∃ χ : V ⟶ V, doubleBraiding V V = V ◁ χ
  three : HasTrivialDet b W 3
  three_acts : ¬ ∃ χ : W ⟶ W, doubleBraiding W W = W ◁ χ
  line_two : Independent L L' V V'
  line_three : Independent L L' W W'
  two_three : Independent V V' W W'

end MathlibExt.ForceOfAStrand
