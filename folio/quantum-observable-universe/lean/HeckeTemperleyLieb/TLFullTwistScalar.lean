import HeckeTemperleyLieb.TLThroughStrands
import HeckeTemperleyLieb.TLRectBalanced

/-!
# The full twist on the cells of the Temperley–Lieb algebra

Up to morphisms through fewer strands, the twist on `n` strands is the scalar `A ^ (n (n + 2))` (`tw_mod_thr`). Every commutative
ring, every unit `A`, loop value `δ = -(A² + A⁻²)`.

The proof is by induction on `n`: every crossing is `A` up to the cap followed by the cup, the full twist of `n` strands around one
strand has `2n` crossings, and the twist of one strand is `A³`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open CategoryTheory MonoidalCategory _root_.MathlibExt RTL

universe v u

section General

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- The full twist of two objects around a third. -/
theorem fullTwist_tensor_left (X Y Z : C) : fullTwist (X ⊗ Y) Z = (α_ X Y Z).hom ≫ X ◁ (β_ Y Z).hom ≫ (α_ X Z Y).inv ≫
    fullTwist X Z ▷ Y ≫ (α_ X Z Y).hom ≫ X ◁ (β_ Z Y).hom ≫ (α_ X Y Z).inv := by
  rw [fullTwist, fullTwist, BraidedCategory.braiding_tensor_left_hom, BraidedCategory.braiding_tensor_right_hom]
  simp

end General

variable {K : Type u} [CommRing K] {δ : K}

/-- `x` is the scalar `c`, up to morphisms through fewer than `X.n` strands. -/
def IsScalarMod {X : TLCat K δ} (c : K) (x : X ⟶ X) : Prop := x - c • 𝟙 X ∈ thr X.n X X

namespace IsScalarMod

variable {X : TLCat K δ} {c d : K} {x y : X ⟶ X}

theorem comp (hx : IsScalarMod c x) (hy : IsScalarMod d y) : IsScalarMod (c * d) (x ≫ y) := by
  have h1 := add_mem (thr_comp_mem hx y) (Submodule.smul_mem _ c hy)
  unfold IsScalarMod
  convert h1 using 1
  rw [Preadditive.sub_comp, Linear.smul_comp, Category.id_comp, smul_sub, smul_smul]
  abel

theorem smul (r : K) (hx : IsScalarMod c x) : IsScalarMod (r * c) (r • x) := by
  have := Submodule.smul_mem _ r hx
  rwa [smul_sub, smul_smul] at this

theorem id : IsScalarMod 1 (𝟙 X) := by
  unfold IsScalarMod
  rw [one_smul, sub_self]
  exact zero_mem _

theorem whisker (hx : IsScalarMod c x) : IsScalarMod c (x ▷ obj δ 1) := by
  have h := whisker_mem_thr hx
  rwa [sub_eq_add_neg, MonoidalPreadditive.add_whiskerRight, ← neg_smul, MonoidalLinear.smul_whiskerRight, id_whiskerRight,
    neg_smul, ← sub_eq_add_neg] at h

end IsScalarMod

variable (A : Kˣ) (hδ : δ = -((A : K) ^ 2 + ((A⁻¹ : Kˣ) : K) ^ 2))

theorem scalar_whisker {X Y : TLCat K δ} (c d : K) (y : Y ⟶ Y) {b : Y ⟶ Y} (hb : b = c • 𝟙 Y + d • y) :
    d • X ◁ y = X ◁ b - c • 𝟙 (X ⊗ Y) := by
  rw [hb, MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul, MonoidalLinear.whiskerLeft_smul,
    MonoidalCategory.whiskerLeft_id, add_sub_cancel_left]

/-- A crossing of the last two strands is `A`, up to morphisms through fewer strands. -/
theorem crossing_mod_thr (X : TLCat K δ) : letI := kaufBraided A hδ
    IsScalarMod (X := X ⊗ (obj δ 1 ⊗ obj δ 1)) (A : K) (X ◁ (β_ (obj δ 1) (obj δ 1)).hom) := by
  letI := kaufBraided A hδ
  have hU : Uh (δ := δ) 2 0 (by omega) = capH 0 ≫ cupH 0 := by rw [dg_comp Cap_comp_Cup, pow_zero, one_smul]
  have hb : (β_ (obj δ 1) (obj δ 1)).hom = (A : K) • 𝟙 (obj δ 1 ⊗ obj δ 1) + ((A⁻¹ : Kˣ) : K) • (capH 0 ≫ cupH 0) :=
    (kaufBraided_one_one A hδ).trans (by rw [kauf, hU]; rfl)
  have hm := Submodule.smul_mem _ ((A⁻¹ : Kˣ) : K) (Uh_mem_thr (δ := δ) (X.n + 2) X.n (by omega))
  rw [Uh_eq_wl] at hm
  have e := scalar_whisker (X := X) _ _ _ hb
  unfold IsScalarMod
  rw [← e]
  exact hm

/-- The full twist of `n` strands around one strand is `A ^ (2 n)`, up to morphisms through fewer strands. -/
theorem fullTwist_mod_thr (X : TLCat K δ) : letI := kaufBraided A hδ
    IsScalarMod (X := X ⊗ obj δ 1) ((A : K) ^ (2 * X.n)) (fullTwist X (obj δ 1)) := by
  letI := kaufBraided A hδ
  induction X using obj_induction with
  | h0 => rw [unit_fullTwist]; exact (pow_zero (A : K)).symm ▸ IsScalarMod.id
  | hs X ih =>
    have hc := crossing_mod_thr A hδ X
    have h := (IsScalarMod.comp hc ih.whisker).comp hc
    rw [fullTwist_tensor_left, assoc_one_hom, assoc_one_inv]
    erw [Category.id_comp, Category.id_comp, Category.id_comp, Category.comp_id]
    have e : (A : K) * (A : K) ^ (2 * X.n) * (A : K) = (A : K) ^ (2 * (X ⊗ obj δ 1).n) := by
      rw [show (X ⊗ obj δ 1).n = X.n + 1 from rfl]; ring
    rw [e, Category.assoc] at h
    exact h

/-- **The twist on `n` strands** is `A ^ (n (n + 2))`, up to morphisms through fewer strands. -/
theorem tw_mod_thr (X : TLCat K δ) : IsScalarMod ((A : K) ^ (X.n * (X.n + 2))) (tw A hδ X) := by
  letI := kaufBraided A hδ
  induction X using obj_induction with
  | h0 => rw [tw_unit]; exact (show (A : K) ^ (0 * (0 + 2)) = 1 by simp) ▸ IsScalarMod.id
  | hs X ih =>
    have h := (fullTwist_mod_thr A hδ X).comp (ih.whisker.smul ((A : K) ^ 3))
    rw [tw_succ, tensorHom_def, MonoidalLinear.whiskerLeft_smul, MonoidalCategory.whiskerLeft_id, Linear.comp_smul,
      Category.comp_id]
    have e : (A : K) ^ (2 * X.n) * ((A : K) ^ 3 * (A : K) ^ (X.n * (X.n + 2))) =
        (A : K) ^ ((X ⊗ obj δ 1).n * ((X ⊗ obj δ 1).n + 2)) := by
      rw [show (X ⊗ obj δ 1).n = X.n + 1 from rfl]; ring
    rwa [e] at h

end QOU.HeckeTemperleyLieb.TLRect
