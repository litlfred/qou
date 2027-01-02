import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.CategoryTheory.Preadditive.Mat
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Algebra.Prod
import Mathlib.Algebra.Ring.Prod
import Mathlib.RingTheory.Nilpotent.Basic

/-!
# Intertwiners as commuting endomorphisms

Bean `qou-tnz5`. Let `f : X ⟶ Y` be a morphism of a preadditive category `C`, and let `A`, `A'` be
endomorphisms of `X`, `Y`. Then `f` intertwines `A` and `A'` exactly when, in the ring of
endomorphisms of `X ⊞ Y`, the off-diagonal endomorphism `offDiag f` commutes with the block-diagonal
one, `blockHom X Y (A, A')`. The biproduct is taken in the additive envelope `Mat_ C`, so `C` need
not have biproducts (`blockObj`). So a rule that respects commutation in every endomorphism
ring, and is
natural along `blockHom`, respects intertwiners. This is how an associator defined on rings becomes
natural in the morphisms of a category (`CatAssociator`).

Base ring (§7c): none for `offDiag_comm`; an arbitrary commutative ring in `blockHom_smul`.
Sorry-free.
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory Limits

section Envelope

variable {C : Type u} [Category.{v} C] [Preadditive C]

/-- The additive envelope of an `R`-linear category is `R`-linear. -/
instance {R : Type w} [CommRing R] [Linear R C] : Linear R (Mat_ C) where
  homModule M N := inferInstanceAs (Module R (∀ i j, M.X i ⟶ N.X j))
  smul_comp M N K r f g := by
    refine Mat_.hom_ext _ _ fun i k => ?_
    change ∑ j, (r • f i j) ≫ g j k = r • ∑ j, f i j ≫ g j k
    simp [Finset.smul_sum]
  comp_smul M N K f r g := by
    refine Mat_.hom_ext _ _ fun i k => ?_
    change ∑ j, f i j ≫ (r • g j k) = r • ∑ j, f i j ≫ g j k
    simp [Finset.smul_sum]

instance : HasBinaryBiproducts (Mat_ C) := hasBinaryBiproducts_of_finite_biproducts _

/-- The embedding in the additive envelope, on endomorphism rings. -/
def embedHom (X : C) : End X →+* End ((Mat_.embedding C).obj X) where
  toFun f := End.of ((Mat_.embedding C).map f.asHom)
  map_one' := End.ext ((Mat_.embedding C).map_id X)
  map_mul' f g := End.ext ((Mat_.embedding C).map_comp g.asHom f.asHom)
  map_zero' := End.ext ((Mat_.embedding C).map_zero X X)
  map_add' _ _ := End.ext (Mat_.embedding C).map_add

end Envelope

section Biproduct

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasBinaryBiproducts C]

/-- The block-diagonal embedding `End X × End Y → End (X ⊞ Y)`. -/
noncomputable def biprodHom (X Y : C) : End X × End Y →+* End (X ⊞ Y) where
  toFun p := End.of (biprod.map p.1.asHom p.2.asHom)
  map_one' := by
    refine End.ext ?_
    change biprod.map (𝟙 X) (𝟙 Y) = 𝟙 _
    ext <;> simp
  map_mul' p q := by
    refine End.ext ?_
    change biprod.map (q.1.asHom ≫ p.1.asHom) (q.2.asHom ≫ p.2.asHom) = biprod.map _ _ ≫ biprod.map _ _
    ext <;> simp
  map_zero' := by
    refine End.ext ?_
    change biprod.map (0 : X ⟶ X) (0 : Y ⟶ Y) = 0
    ext <;> simp
  map_add' p q := by
    refine End.ext ?_
    change biprod.map (p.1.asHom + q.1.asHom) (p.2.asHom + q.2.asHom) =
      biprod.map p.1.asHom p.2.asHom + biprod.map q.1.asHom q.2.asHom
    ext <;> simp

/-- The off-diagonal endomorphism of `X ⊞ Y` given by `f : X ⟶ Y`. -/
noncomputable def biprodOff {X Y : C} (f : X ⟶ Y) : End (X ⊞ Y) :=
  End.of (biprod.fst ≫ f ≫ biprod.inr)

/-- The off-diagonal endomorphism of `f` commutes with the block-diagonal one of `(A, A')` exactly
when `f` intertwines `A` and `A'`. -/
theorem biprodOff_comm {X Y : C} (f : X ⟶ Y) (A : X ⟶ X) (A' : Y ⟶ Y) :
    Commute (biprodOff f) (biprodHom X Y (End.of A, End.of A')) ↔ A ≫ f = f ≫ A' := by
  refine End.ext_iff.trans ?_
  change biprod.map A A' ≫ biprod.fst ≫ f ≫ biprod.inr =
    (biprod.fst ≫ f ≫ biprod.inr) ≫ biprod.map A A' ↔ _
  constructor
  · intro h
    have := congrArg (fun z => biprod.inl ≫ z ≫ biprod.snd) h
    simpa using this
  · intro h
    simp [reassoc_of% h]

/-- The block-diagonal embedding is linear. -/
theorem biprodHom_smul {R : Type w} [CommRing R] [Linear R C] (X Y : C) (r : R) (f : X ⟶ X)
    (g : Y ⟶ Y) : biprodHom X Y (End.of (r • f), End.of (r • g)) =
      r • biprodHom X Y (End.of f, End.of g) := by
  refine End.ext ?_
  change biprod.map (r • f) (r • g) = r • biprod.map f g
  ext <;> simp

end Biproduct

variable {C : Type u} [Category.{v} C] [Preadditive C]

/-- `X ⊞ Y`, formed in the additive envelope. -/
noncomputable abbrev blockObj (X Y : C) : Mat_ C :=
  (Mat_.embedding C).obj X ⊞ (Mat_.embedding C).obj Y

/-- The block-diagonal embedding `End X × End Y → End (X ⊞ Y)`. -/
noncomputable def blockHom (X Y : C) : End X × End Y →+* End (blockObj X Y) :=
  (biprodHom _ _).comp ((embedHom X).prodMap (embedHom Y))

/-- The off-diagonal endomorphism of `X ⊞ Y` given by `f : X ⟶ Y`. -/
noncomputable def offDiag {X Y : C} (f : X ⟶ Y) : End (blockObj X Y) :=
  biprodOff ((Mat_.embedding C).map f)

/-- The off-diagonal endomorphism of `f` commutes with the block-diagonal one of `(A, A')` exactly
when `f` intertwines `A` and `A'`. -/
theorem offDiag_comm {X Y : C} (f : X ⟶ Y) (A : X ⟶ X) (A' : Y ⟶ Y) :
    Commute (offDiag f) (blockHom X Y (End.of A, End.of A')) ↔ A ≫ f = f ≫ A' := by
  refine (biprodOff_comm _ _ _).trans ?_
  change (Mat_.embedding C).map A ≫ _ = _ ≫ (Mat_.embedding C).map A' ↔ _
  rw [← Functor.map_comp, ← Functor.map_comp]
  exact (Mat_.embedding C).map_injective.eq_iff

/-- The block-diagonal embedding is linear. -/
theorem blockHom_smul {R : Type w} [CommRing R] [Linear R C] (X Y : C) (r : R) (f : X ⟶ X)
    (g : Y ⟶ Y) : blockHom X Y (End.of (r • f), End.of (r • g)) =
      r • blockHom X Y (End.of f, End.of g) :=
  biprodHom_smul _ _ r ((Mat_.embedding C).map f) ((Mat_.embedding C).map g)

/-- The block-diagonal embedding is a map of algebras. -/
theorem blockHom_scalar {R : Type w} [CommRing R] [Linear R C] (X Y : C) (r : R) :
    blockHom X Y (algebraMap R (End X × End Y) r) = algebraMap R (End (blockObj X Y)) r :=
  (blockHom_smul X Y r (𝟙 X) (𝟙 Y)).trans (congrArg (r • ·) (map_one (blockHom X Y)))

/-- A pair of nilpotent elements is nilpotent. -/
theorem isNilpotent_pair {R : Type v} {S : Type w} [Ring R] [Ring S] {a : R} {b : S}
    (ha : IsNilpotent a) (hb : IsNilpotent b) : IsNilpotent (a, b) := by
  obtain ⟨m, hm⟩ := ha
  obtain ⟨n, hn⟩ := hb
  refine ⟨m + n, ?_⟩
  rw [Prod.pow_mk, pow_add, pow_add, hm, hn, zero_mul, mul_zero]; rfl

end QOU.KZ.AssociatorLaws
