import QOU.PreTranscription.T0PivotalTwist
import Mathlib.Algebra.Group.Fin.Basic

/-!
# Stage `T0`: a balanced category that is not ribbon

Let `G` be a commutative group (objects) and `U` a commutative group (scalars), both written
multiplicatively.  `Graded G U` has one object for each `g : G`, the arrows `g ⟶ h` are the
elements of `U` when `g = h` and there are none otherwise, and `⊗` multiplies objects and scalars.
It is symmetric and every object has a dual, `g⁻¹`.

* `characterBalanced χ` — every homomorphism `χ : G →* U` is a balancing twist, `θ_g = χ g`.
* `character_ribbon_iff` — it is ribbon at `g` exactly when `χ g * χ g = 1`.
* `exists_balanced_not_ribbon` — so the identity of the cyclic group of order three gives a balancing
  twist whose negative curl is not the inverse twist.
* `pivotal_structures_are_twists` — the statement of the page: the bijection between pivotal
  structures and balancing twists, the two curls, the ribbon condition, and this example.

No ground ring, no `q`, no `sorry`, no axioms beyond the standard three.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.T0CharacterTwist

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt QOU.MathlibExt
open QOU.PreTranscription.T0BraidClosureMarkov QOU.PreTranscription.T0PivotalTwist

universe v u

/-- One object for each element of `G`; the scalars are `U`. -/
structure Graded (G : Type u) (U : Type v) where
  /-- The degree of the object. -/
  deg : G

variable {G : Type u} {U : Type v} [CommGroup G] [CommGroup U]

/-- An arrow is a scalar between objects of the same degree. -/
@[ext] structure Graded.Hom (X Y : Graded G U) where
  /-- The scalar. -/
  val : U
  deg_eq : X.deg = Y.deg

instance : Category (Graded G U) where
  Hom := Graded.Hom
  id _ := ⟨1, rfl⟩
  comp f g := ⟨f.val * g.val, f.deg_eq.trans g.deg_eq⟩
  id_comp _ := Graded.Hom.ext (one_mul _)
  comp_id _ := Graded.Hom.ext (mul_one _)
  assoc _ _ _ := Graded.Hom.ext (mul_assoc _ _ _)

/-- The scalar of an arrow. -/
def scalar {X Y : Graded G U} (f : X ⟶ Y) : U := Graded.Hom.val f

/-- The arrow with a given scalar. -/
def arr {X Y : Graded G U} (u : U) (h : X.deg = Y.deg) : X ⟶ Y := Graded.Hom.mk u h

theorem hom_ext {X Y : Graded G U} {f g : X ⟶ Y} (h : scalar f = scalar g) : f = g :=
  Graded.Hom.ext h

@[simp] theorem scalar_arr {X Y : Graded G U} (u : U) (h : X.deg = Y.deg) :
    scalar (arr u h : X ⟶ Y) = u := rfl

@[simp] theorem scalar_id (X : Graded G U) : scalar (𝟙 X) = 1 := rfl

@[simp] theorem scalar_comp {X Y Z : Graded G U} (f : X ⟶ Y) (g : Y ⟶ Z) :
    scalar (f ≫ g) = scalar f * scalar g := rfl

/-- Objects of equal degree are isomorphic, by the scalar `1`. -/
def eqIso {X Y : Graded G U} (h : X.deg = Y.deg) : X ≅ Y where
  hom := arr 1 h
  inv := arr 1 h.symm
  hom_inv_id := hom_ext (by simp)
  inv_hom_id := hom_ext (by simp)

@[simp] theorem scalar_eqIso_hom {X Y : Graded G U} (h : X.deg = Y.deg) :
    scalar (eqIso h).hom = 1 := rfl

@[simp] theorem scalar_eqIso_inv {X Y : Graded G U} (h : X.deg = Y.deg) :
    scalar (eqIso h).inv = 1 := rfl

instance : MonoidalCategoryStruct (Graded G U) where
  tensorObj X Y := ⟨X.deg * Y.deg⟩
  whiskerLeft X _ _ f := arr (scalar f) (congrArg (X.deg * ·) (Graded.Hom.deg_eq f))
  whiskerRight f Y := arr (scalar f) (congrArg (· * Y.deg) (Graded.Hom.deg_eq f))
  tensorUnit := ⟨1⟩
  associator X Y Z := eqIso (mul_assoc X.deg Y.deg Z.deg)
  leftUnitor X := eqIso (one_mul X.deg)
  rightUnitor X := eqIso (mul_one X.deg)

@[simp] theorem scalar_whiskerLeft (X : Graded G U) {Y Z : Graded G U} (f : Y ⟶ Z) :
    scalar (X ◁ f) = scalar f := rfl

@[simp] theorem scalar_whiskerRight {X Y : Graded G U} (f : X ⟶ Y) (Z : Graded G U) :
    scalar (f ▷ Z) = scalar f := rfl

@[simp] theorem scalar_tensorHom {X Y X' Y' : Graded G U} (f : X ⟶ Y) (g : X' ⟶ Y') :
    scalar (f ⊗ₘ g) = scalar f * scalar g := rfl

@[simp] theorem scalar_assoc (X Y Z : Graded G U) :
    scalar (α_ X Y Z).hom = 1 ∧ scalar (α_ X Y Z).inv = 1 := ⟨rfl, rfl⟩

@[simp] theorem scalar_unitors (X : Graded G U) :
    scalar (λ_ X).hom = 1 ∧ scalar (λ_ X).inv = 1 ∧
      scalar (ρ_ X).hom = 1 ∧ scalar (ρ_ X).inv = 1 := ⟨rfl, rfl, rfl, rfl⟩

instance : MonoidalCategory (Graded G U) := by
  refine MonoidalCategory.ofTensorHom ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ <;> intros <;>
    apply hom_ext <;> simp [mul_comm, mul_left_comm, mul_assoc]

instance : SymmetricCategory (Graded G U) where
  braiding X Y := eqIso (mul_comm X.deg Y.deg)
  braiding_naturality_right _ _ _ _ := hom_ext (by simp)
  braiding_naturality_left _ _ := hom_ext (by simp)
  hexagon_forward _ _ _ := hom_ext (by simp)
  hexagon_reverse _ _ _ := hom_ext (by simp)
  symmetry _ _ := hom_ext (by simp)

instance : RightRigidCategory (Graded G U) where
  rightDual X :=
    { rightDual := ⟨X.deg⁻¹⟩
      exact :=
        { coevaluation' := arr 1 (mul_inv_cancel X.deg).symm
          evaluation' := arr 1 (inv_mul_cancel X.deg)
          coevaluation_evaluation' := hom_ext (by simp)
          evaluation_coevaluation' := hom_ext (by simp) } }

/-- The dual of an arrow has the same scalar. -/
theorem scalar_mate {X Y : Graded G U} (f : X ⟶ Y) : scalar (fᘁ) = scalar f := by
  have h : scalar (η_ X Xᘁ) = 1 := rfl
  have h' : scalar (ε_ Y Yᘁ) = 1 := rfl
  simp [rightAdjointMate, h, h']

/-- **Every homomorphism `χ : G →* U` is a balancing twist**, `θ_g = χ g`. -/
def characterBalanced (χ : G →* U) : BalancedCategory (Graded G U) where
  twist X := arr (χ X.deg) rfl
  twist_isIso X := ⟨arr (χ X.deg)⁻¹ rfl, hom_ext (by simp), hom_ext (by simp)⟩
  twist_unit := hom_ext (map_one χ)
  twist_naturality {X Y} f := hom_ext (by
    have h : X.deg = Y.deg := Graded.Hom.deg_eq f
    simp [h, mul_comm])
  twist_tensor X Y := hom_ext (by
    have h : scalar (β_ X Y).hom = 1 := rfl
    have h' : scalar (β_ Y X).hom = 1 := rfl
    simp only [scalar_comp, scalar_tensorHom, scalar_arr, h, h', one_mul]
    exact map_mul χ X.deg Y.deg)

/-- **The character twist is ribbon at `X` exactly when `χ` squares to `1` there.** -/
theorem character_ribbon_iff (χ : G →* U) (X : Graded G U) :
    (characterBalanced χ).twist (Xᘁ) = ((characterBalanced χ).twist X)ᘁ ↔
      χ X.deg * χ X.deg = 1 := by
  constructor
  · intro h
    have h1 := congrArg scalar h
    rw [scalar_mate] at h1
    have h2 : (χ X.deg)⁻¹ = χ X.deg := (map_inv χ X.deg).symm.trans h1
    calc χ X.deg * χ X.deg = (χ X.deg)⁻¹ * χ X.deg := by rw [h2]
      _ = 1 := inv_mul_cancel _
  · intro h
    refine hom_ext ?_
    rw [scalar_mate]
    exact (map_inv χ X.deg).trans (inv_eq_of_mul_eq_one_left h)

/-- **The ribbon condition is not automatic**: there are a symmetric category with duals, a pivotal
structure on it and an object at which the negative curl is not the inverse of the twist. -/
theorem exists_balanced_not_ribbon :
    ∃ (p : PivotalCategory (Graded (Multiplicative (Fin 3)) (Multiplicative (Fin 3))))
      (V : Graded (Multiplicative (Fin 3)) (Multiplicative (Fin 3))),
      letI := p
      ptrRight (β_ V V).inv ≠ (pivotalTwist V).inv := by
  let χ : Multiplicative (Fin 3) →* Multiplicative (Fin 3) := MonoidHom.id _
  let V : Graded (Multiplicative (Fin 3)) (Multiplicative (Fin 3)) := ⟨Multiplicative.ofAdd 1⟩
  refine ⟨pivotalEquivBalanced.symm (characterBalanced χ), V, ?_⟩
  letI := pivotalEquivBalanced.symm (characterBalanced χ)
  have e : ∀ X, (pivotalTwist X).hom = (characterBalanced χ).twist X := fun X =>
    congrArg (fun b : BalancedCategory _ => b.twist X)
      (pivotalEquivBalanced.apply_symm_apply (characterBalanced χ))
  intro h
  have h1 := (ptrRight_braiding_inv_iff V).1 h
  rw [e, e, character_ribbon_iff] at h1
  exact absurd h1 (by decide)

/-- **Pivotal structures are twists, and the curl is the twist** (page statement).  Let `C` be a
braided category with right duals.

1. Composing the pivotor with the inverse Drinfeld isomorphism is a bijection from the pivotal
   structures to the balancing twists; its inverse composes the twist with the Drinfeld isomorphism.
2. The positive curl is the twist, and a strand stabilised by a positive crossing gets one twist.
3. The dual of the negative curl is the inverse twist of the dual object.
4. The negative curl is the inverse twist exactly when the twist is ribbon at `V`.
5. There is a symmetric category with duals and a pivotal structure for which it is not. -/
theorem pivotal_structures_are_twists {C : Type u} [Category.{v} C] [MonoidalCategory C]
    [RightRigidCategory C] [BraidedCategory C] :
    (∃ e : PivotalCategory C ≃ BalancedCategory C,
      (∀ (p : PivotalCategory C) (X : C),
        (e p).twist X = (p.pivotor.hom.app X : X ⟶ _) ≫ (drinfeldIso X).inv) ∧
      ∀ (b : BalancedCategory C) (X : C),
        ((e.symm b).pivotor.hom.app X : X ⟶ _) = b.twist X ≫ (drinfeldIso X).hom) ∧
    (∀ [PivotalCategory C],
      (∀ V : C, ptrRight (β_ V V).hom = (pivotalTwist V).hom) ∧
      (∀ {X V : C} (β : X ⊗ V ⟶ X ⊗ V),
        ptrRight (stabilise β (β_ V V).hom) = β ≫ (X ◁ (pivotalTwist V).hom)) ∧
      (∀ V : C, (ptrRight (β_ V V).inv)ᘁ = (pivotalTwist (Vᘁ)).inv) ∧
      (∀ V : C, ptrRight (β_ V V).inv = (pivotalTwist V).inv ↔
        (pivotalTwist (Vᘁ)).hom = (pivotalTwist V).homᘁ)) ∧
    (∃ (p : PivotalCategory (Graded (Multiplicative (Fin 3)) (Multiplicative (Fin 3))))
      (V : Graded (Multiplicative (Fin 3)) (Multiplicative (Fin 3))),
      letI := p
      ptrRight (β_ V V).inv ≠ (pivotalTwist V).inv) :=
  ⟨⟨pivotalEquivBalanced, fun _ _ => rfl, fun _ _ => rfl⟩,
    ⟨curl_is_twist.1, curl_is_twist.2.2.2, curl_is_twist.2.1, curl_is_twist.2.2.1⟩,
    exists_balanced_not_ribbon⟩

end QOU.PreTranscription.T0CharacterTwist
