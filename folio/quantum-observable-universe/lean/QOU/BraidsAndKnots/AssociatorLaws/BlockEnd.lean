import Mathlib.CategoryTheory.Preadditive.Biproducts
import Mathlib.CategoryTheory.Endomorphism
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Ring.Prod
import Mathlib.RingTheory.Nilpotent.Basic

/-!
# Intertwiners as commuting endomorphisms

Bean `qou-tnz5`. Let `f : X ⟶ Y` be a morphism of an additive category, and let `A`, `A'` be
endomorphisms of `X`, `Y`. Then `f` intertwines `A` and `A'` exactly when, in the ring
`End (X ⊞ Y)`, the off-diagonal endomorphism `offDiag f` commutes with the block-diagonal one,
`blockHom X Y (A, A')`. So a rule that respects commutation in every endomorphism ring, and is
natural along `blockHom`, respects intertwiners. This is how an associator defined on rings becomes
natural in the morphisms of a category (`CatAssociator`).

Base ring (§7c): none for `offDiag_comm`; an arbitrary commutative ring in `blockHom_smul`.
Sorry-free.
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory Limits

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasBinaryBiproducts C]

/-- The block-diagonal embedding `End X × End Y → End (X ⊞ Y)`. -/
noncomputable def blockHom (X Y : C) : End X × End Y →+* End (X ⊞ Y) where
  toFun p := biprod.map p.1 p.2
  map_one' := by
    change biprod.map (𝟙 X) (𝟙 Y) = 𝟙 _
    ext <;> simp
  map_mul' p q := by
    change biprod.map (q.1 ≫ p.1) (q.2 ≫ p.2) = biprod.map _ _ ≫ biprod.map _ _
    ext <;> simp
  map_zero' := by
    change biprod.map (0 : X ⟶ X) (0 : Y ⟶ Y) = 0
    ext <;> simp
  map_add' p q := by
    change biprod.map ((p.1 : X ⟶ X) + q.1) ((p.2 : Y ⟶ Y) + q.2) =
      biprod.map p.1 p.2 + biprod.map q.1 q.2
    ext <;> simp

/-- The off-diagonal endomorphism of `X ⊞ Y` given by `f : X ⟶ Y`. -/
noncomputable def offDiag {X Y : C} (f : X ⟶ Y) : End (X ⊞ Y) := biprod.fst ≫ f ≫ biprod.inr

/-- The off-diagonal endomorphism of `f` commutes with the block-diagonal one of `(A, A')` exactly
when `f` intertwines `A` and `A'`. -/
theorem offDiag_comm {X Y : C} (f : X ⟶ Y) (A : X ⟶ X) (A' : Y ⟶ Y) :
    Commute (offDiag f) (blockHom X Y (A, A')) ↔ A ≫ f = f ≫ A' := by
  change biprod.map A A' ≫ biprod.fst ≫ f ≫ biprod.inr =
    (biprod.fst ≫ f ≫ biprod.inr) ≫ biprod.map A A' ↔ _
  constructor
  · intro h
    have := congrArg (fun z => biprod.inl ≫ z ≫ biprod.snd) h
    simpa using this
  · intro h
    simp [reassoc_of% h]

/-- The block-diagonal embedding preserves scalars. -/
theorem blockHom_smul {R : Type w} [CommRing R] [Linear R C] (X Y : C) (r : R) :
    blockHom X Y ((r • 𝟙 X : X ⟶ X), (r • 𝟙 Y : Y ⟶ Y)) = (r • 𝟙 (X ⊞ Y) : X ⊞ Y ⟶ X ⊞ Y) := by
  change biprod.map (r • 𝟙 X) (r • 𝟙 Y) = r • 𝟙 (X ⊞ Y)
  ext <;> simp

/-- A pair of nilpotent elements is nilpotent. -/
theorem isNilpotent_pair {R : Type v} {S : Type w} [Ring R] [Ring S] {a : R} {b : S}
    (ha : IsNilpotent a) (hb : IsNilpotent b) : IsNilpotent (a, b) := by
  obtain ⟨m, hm⟩ := ha
  obtain ⟨n, hn⟩ := hb
  refine ⟨m + n, ?_⟩
  rw [Prod.pow_mk, pow_add, pow_add, hm, hn, zero_mul, mul_zero]; rfl

end QOU.KZ.AssociatorLaws
