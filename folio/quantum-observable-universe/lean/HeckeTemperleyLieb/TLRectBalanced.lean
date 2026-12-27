import HeckeTemperleyLieb.TLRectBraided
import MathlibExt.Ribbon
import MathlibExt.RigidTensorDual

/-!
# The balancing twist of the Temperley–Lieb category

For a unit `A` of a commutative ring `K` and `δ = -(A² + A⁻²)`, the Temperley–Lieb category is braided by the Kauffman crossing
(`kaufBraided`). This file adds the balancing twist with the value `A³` on one strand (`kaufBalanced`), and the rigid structure
(`kaufRigid`): every object is its own dual.

The twist is defined by the balancing axiom, one strand at a time. The balancing axiom for all objects is then a consequence of
the hexagon axioms. The twist is natural because it is natural for the cup and the cap: there the two curls `A³` cancel the square
of the crossing, which is `A⁻⁶`.
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The full twist of two objects, without a twist of the objects themselves. -/
def fullTwist (X Y : C) : X ⊗ Y ⟶ X ⊗ Y := (β_ X Y).hom ≫ (β_ Y X).hom

@[reassoc]
theorem fullTwist_naturality {X X' Y Y' : C} (f : X ⟶ X') (g : Y ⟶ Y') :
    fullTwist X Y ≫ (f ⊗ₘ g) = (f ⊗ₘ g) ≫ fullTwist X' Y' := by
  simp only [fullTwist, Category.assoc]
  rw [← braiding_naturality, ← braiding_naturality_assoc]

/-- The full twist of three objects can be built up in two ways. -/
theorem fullTwist_assoc (X Y Z : C) :
    fullTwist (X ⊗ Y) Z ≫ fullTwist X Y ▷ Z ≫ (α_ X Y Z).hom =
      (α_ X Y Z).hom ≫ fullTwist X (Y ⊗ Z) ≫ X ◁ fullTwist Y Z := by
  have h1 : (β_ Z (X ⊗ Y)).hom ≫ ((β_ X Y).hom ≫ (β_ Y X).hom) ▷ Z = Z ◁ ((β_ X Y).hom ≫ (β_ Y X).hom) ≫ (β_ Z (X ⊗ Y)).hom :=
    (braiding_naturality_right _ _).symm
  have h2 : (β_ (Y ⊗ Z) X).hom ≫ X ◁ ((β_ Y Z).hom ≫ (β_ Z Y).hom) =
      (β_ Y Z).hom ▷ X ≫ (β_ (Z ⊗ Y) X).hom ≫ X ◁ (β_ Z Y).hom := by
    rw [MonoidalCategory.whiskerLeft_comp, ← braiding_naturality_left_assoc]
  have h3 : (β_ X (Y ⊗ Z)).hom ≫ (β_ Y Z).hom ▷ X = X ◁ (β_ Y Z).hom ≫ (β_ X (Z ⊗ Y)).hom :=
    (braiding_naturality_right _ _).symm
  simp only [fullTwist, Category.assoc]
  rw [reassoc_of% h1, h2, reassoc_of% h3]
  simp [braiding_tensor_left_hom, braiding_tensor_right_hom]

theorem fullTwist_unit (X : C) : fullTwist X (𝟙_ C) = 𝟙 _ := by simp [fullTwist, braiding_tensorUnit_right, braiding_tensorUnit_left]

theorem unit_fullTwist (X : C) : fullTwist (𝟙_ C) X = 𝟙 _ := by simp [fullTwist, braiding_tensorUnit_right, braiding_tensorUnit_left]

instance (X Y : C) : IsIso (fullTwist X Y) := by unfold fullTwist; infer_instance

/-- The step of the induction for the balancing axiom: it passes from `Y` to `Y ⊗ Z`. -/
theorem fullTwist_step {X Y Z : C} {x : X ⟶ X} {y : Y ⟶ Y} {z : Z ⟶ Z} :
    fullTwist (X ⊗ Y) Z ≫ ((fullTwist X Y ≫ (x ⊗ₘ y)) ⊗ₘ z) =
      (α_ X Y Z).hom ≫ (fullTwist X (Y ⊗ Z) ≫ (x ⊗ₘ (fullTwist Y Z ≫ (y ⊗ₘ z)))) ≫ (α_ X Y Z).inv := by
  have h1 : ((fullTwist X Y ≫ (x ⊗ₘ y)) ⊗ₘ z) = fullTwist X Y ▷ Z ≫ ((x ⊗ₘ y) ⊗ₘ z) := by
    rw [← tensorHom_id, tensorHom_comp_tensorHom, Category.id_comp]
  have h2 : (x ⊗ₘ (fullTwist Y Z ≫ (y ⊗ₘ z))) = X ◁ fullTwist Y Z ≫ (x ⊗ₘ (y ⊗ₘ z)) := by
    rw [← id_tensorHom, tensorHom_comp_tensorHom, Category.id_comp]
  have h3 : ((x ⊗ₘ y) ⊗ₘ z) = (α_ X Y Z).hom ≫ (x ⊗ₘ (y ⊗ₘ z)) ≫ (α_ X Y Z).inv := by
    rw [← associator_naturality_assoc, Iso.hom_inv_id, Category.comp_id]
  rw [h1, h2, h3, reassoc_of% fullTwist_assoc X Y Z]
  simp only [Category.assoc]

end MathlibExt


namespace QOU.HeckeTemperleyLieb.TLRect

open CategoryTheory MonoidalCategory _root_.MathlibExt RTL
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

universe u

variable {K : Type u} [CommRing K] {δ : K} (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

/-- The twist on `n` strands, by the balancing axiom for one more strand. -/
noncomputable def twN : ∀ n : ℕ, obj δ n ⟶ obj δ n
  | 0 => 𝟙 _
  | n + 1 => letI := kaufBraided A hδ; fullTwist (obj δ n) (obj δ 1) ≫ (twN n ⊗ₘ ((A : K) ^ 3 • 𝟙 (obj δ 1)))

/-- The twist of an object. -/
noncomputable def tw (X : TLCat K δ) : X ⟶ X := twN A hδ X.n

theorem tw_succ (X : TLCat K δ) : letI := kaufBraided A hδ
    tw A hδ (X ⊗ obj δ 1) = fullTwist X (obj δ 1) ≫ (tw A hδ X ⊗ₘ ((A : K) ^ 3 • 𝟙 (obj δ 1))) := rfl

theorem tw_unit : tw A hδ (𝟙_ _) = 𝟙 _ := rfl

theorem tw_one : tw A hδ (obj δ 1) = (A : K) ^ 3 • 𝟙 (obj δ 1) := by
  letI := kaufBraided A hδ
  have h : tw A hδ (𝟙_ _ ⊗ obj δ 1) = (λ_ (obj δ 1)).hom ≫ ((A : K) ^ 3 • 𝟙 (obj δ 1)) ≫ (λ_ (obj δ 1)).inv := by
    rw [tw_succ, tw_unit, unit_fullTwist, Category.id_comp, id_tensorHom, leftUnitor_inv_naturality, Iso.hom_inv_id_assoc]
  rw [lam_one_hom, lam_one_inv] at h
  erw [Category.id_comp, Category.comp_id] at h
  exact h

/-- **The balancing axiom.** -/
theorem tw_tensor (X Y : TLCat K δ) : letI := kaufBraided A hδ
    tw A hδ (X ⊗ Y) = fullTwist X Y ≫ (tw A hδ X ⊗ₘ tw A hδ Y) := by
  letI := kaufBraided A hδ
  induction Y using obj_induction with
  | h0 =>
    rw [fullTwist_unit, Category.id_comp, tw_unit, tensorHom_id]
    have h := rightUnitor_naturality (tw A hδ X)
    rw [rho_hom] at h
    erw [Category.comp_id, Category.id_comp] at h
    exact h.symm
  | hs Y ih =>
    have h := fullTwist_step (X := X) (Y := Y) (Z := obj δ 1) (x := tw A hδ X) (y := tw A hδ Y) (z := (A : K) ^ 3 • 𝟙 _)
    rw [← ih, ← tw_succ, ← tw_succ, assoc_one_hom, assoc_one_inv] at h
    erw [Category.id_comp, Category.comp_id] at h
    exact h

theorem cup_braiding : letI := kaufBraided A hδ
    cupH (δ := δ) 0 ≫ (β_ (obj δ 1) (obj δ 1)).hom = (-((A⁻¹ : Kˣ) : K) ^ 3) • cupH 0 := by
  letI := kaufBraided A hδ
  have hU : Uh (δ := δ) 2 0 (by omega) = capH 0 ≫ cupH 0 := by rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]
  have hb : (β_ (obj δ 1) (obj δ 1)).hom = (A : K) • 𝟙 (obj δ 2) + ((A⁻¹ : Kˣ) : K) • (capH 0 ≫ cupH 0) :=
    (kaufBraided_one_one A hδ).trans (by rw [kauf, hU])
  rw [hb, Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul, Category.comp_id, reassoc_of% cupH_capH (δ := δ) 0]
  rw [Linear.smul_comp, Category.id_comp, smul_smul, ← add_smul]
  congr 1
  rw [hδ]
  linear_combination -(A : K) * A.mul_inv

theorem braiding_cap : letI := kaufBraided A hδ
    (β_ (obj δ 1) (obj δ 1)).hom ≫ capH (δ := δ) 0 = (-((A⁻¹ : Kˣ) : K) ^ 3) • capH 0 := by
  letI := kaufBraided A hδ
  have hU : Uh (δ := δ) 2 0 (by omega) = capH 0 ≫ cupH 0 := by rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]
  have hb : (β_ (obj δ 1) (obj δ 1)).hom = (A : K) • 𝟙 (obj δ 2) + ((A⁻¹ : Kˣ) : K) • (capH 0 ≫ cupH 0) :=
    (kaufBraided_one_one A hδ).trans (by rw [kauf, hU])
  rw [hb, Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.assoc, cupH_capH]
  erw [Category.id_comp]
  rw [Linear.comp_smul, Category.comp_id, smul_smul, ← add_smul]
  congr 1
  rw [hδ]
  linear_combination -(A : K) * A.mul_inv

theorem tw_two : letI := kaufBraided A hδ
    tw A hδ (obj δ 2) = (A : K) ^ 6 • ((β_ (obj δ 1) (obj δ 1)).hom ≫ (β_ (obj δ 1) (obj δ 1)).hom) := by
  letI := kaufBraided A hδ
  refine (tw_tensor A hδ (obj δ 1) (obj δ 1)).trans ?_
  rw [tw_one, tensorHom_def, MonoidalLinear.smul_whiskerRight, MonoidalLinear.whiskerLeft_smul, id_whiskerRight,
    MonoidalCategory.whiskerLeft_id, Linear.smul_comp, Linear.comp_smul, Linear.comp_smul, Category.id_comp,
    Linear.comp_smul, Category.comp_id, smul_smul, fullTwist, ← pow_add]

/-- **The twist is natural.** -/
theorem tw_naturality {X Y : TLCat K δ} (f : X ⟶ Y) : tw A hδ X ≫ f = f ≫ tw A hδ Y := by
  letI := kaufBraided A hδ
  have h6 : (A : K) ^ 6 * -((A⁻¹ : Kˣ) : K) ^ 3 * -((A⁻¹ : Kˣ) : K) ^ 3 = 1 := by
    have : ((A : K) * ((A⁻¹ : Kˣ) : K)) ^ 6 = 1 := by rw [A.mul_inv, one_pow]
    linear_combination this
  induction f using generated with
  | hcomp f g hf hg => rw [reassoc_of% hf, hg, Category.assoc]
  | hid X => rw [Category.comp_id, Category.id_comp]
  | hadd f g hf hg => rw [Preadditive.comp_add, Preadditive.add_comp, hf, hg]
  | hsmul r f hf => rw [Linear.comp_smul, Linear.smul_comp, hf]
  | hzero X Y => rw [Limits.comp_zero, Limits.zero_comp]
  | hwr f W hf =>
    rw [tw_tensor, tw_tensor, ← tensorHom_id, Category.assoc, tensorHom_comp_tensorHom, hf, Category.comp_id,
      ← fullTwist_naturality_assoc, tensorHom_comp_tensorHom, Category.id_comp]
  | hwl f W hf =>
    rw [tw_tensor, tw_tensor, ← id_tensorHom, Category.assoc, tensorHom_comp_tensorHom, hf, Category.comp_id,
      ← fullTwist_naturality_assoc, tensorHom_comp_tensorHom, Category.id_comp]
  | hcup =>
    refine (Category.id_comp _).trans ?_
    erw [tw_two]
    rw [Linear.comp_smul, reassoc_of% cup_braiding A hδ, Linear.smul_comp, cup_braiding, smul_smul, smul_smul, h6, one_smul]
  | hcap =>
    refine Eq.trans ?_ (Category.comp_id _).symm
    erw [tw_two]
    rw [Linear.smul_comp, Category.assoc, braiding_cap, Linear.comp_smul, braiding_cap, smul_smul, smul_smul, h6, one_smul]

instance isIso_smul_id (X : TLCat K δ) (n : ℕ) : IsIso ((A : K) ^ n • 𝟙 X) :=
  ⟨⟨((A⁻¹ : Kˣ) : K) ^ n • 𝟙 X, by
    rw [Linear.smul_comp, Category.id_comp, smul_smul, ← mul_pow, A.mul_inv, one_pow, one_smul], by
    rw [Linear.smul_comp, Category.id_comp, smul_smul, ← mul_pow, A.inv_mul, one_pow, one_smul]⟩⟩

theorem isIso_tw (X : TLCat K δ) : IsIso (tw A hδ X) := by
  letI := kaufBraided A hδ
  induction X using obj_induction with
  | h0 => rw [tw_unit]; infer_instance
  | hs X ih => rw [tw_succ]; haveI := isIso_smul_id A (obj δ 1) 3; infer_instance

/-- **The Temperley–Lieb category is balanced**, with the twist `A³` on one strand. -/
noncomputable def kaufBalanced : letI := kaufBraided A hδ; BalancedCategory (TLCat K δ) :=
  letI := kaufBraided A hδ
  { twist := tw A hδ
    twist_isIso := isIso_tw A hδ
    twist_unit := tw_unit A hδ
    twist_naturality := tw_naturality A hδ
    twist_tensor := fun X Y => by rw [tw_tensor, fullTwist, Category.assoc] }

/-- The dual of `n` strands is `n` strands. -/
noncomputable def pairN (δ : K) : ∀ n : ℕ, Σ Y : TLCat K δ, ExactPairing (obj δ n) Y × ExactPairing Y (obj δ n)
  | 0 => ⟨𝟙_ _, (inferInstance : ExactPairing (𝟙_ (TLCat K δ)) (𝟙_ (TLCat K δ))),
      (inferInstance : ExactPairing (𝟙_ (TLCat K δ)) (𝟙_ (TLCat K δ)))⟩
  | n + 1 =>
    letI := (pairN δ n).2.1; letI := (pairN δ n).2.2
    ⟨obj δ 1 ⊗ (pairN δ n).1, tensorExactPairing (obj δ n) (pairN δ n).1 (obj δ 1) (obj δ 1),
      tensorExactPairing (obj δ 1) (obj δ 1) (pairN δ n).1 (obj δ n)⟩

/-- **The Temperley–Lieb category is rigid.** -/
noncomputable instance rigidTL : RigidCategory (TLCat K δ) where
  toRightRigidCategory := @RightRigidCategory.mk _ _ _ fun X => @HasRightDual.mk _ _ _ X (pairN δ X.n).1 (pairN δ X.n).2.1
  toLeftRigidCategory := @LeftRigidCategory.mk _ _ _ fun X => @HasLeftDual.mk _ _ _ X (pairN δ X.n).1 (pairN δ X.n).2.2

end QOU.HeckeTemperleyLieb.TLRect
