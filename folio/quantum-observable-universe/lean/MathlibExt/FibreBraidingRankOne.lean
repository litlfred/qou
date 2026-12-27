import MathlibExt.FibreLoopScalar
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.Tactic.LinearCombination

/-!
# A rank-one fibre of a self-dual object has an involutive braiding

Let `C` be braided monoidal, `F : C ⥤ ModuleCat R` monoidal (not braided), and `(η, ε)` a pairing
on `V` with the left snake identity. If `F(V)` is free of rank one then
`F(β_{V,V}) ∘ F(β_{V,V}) = id` (`map_braiding_sq_of_rank_one`), so `F(β_{V,V}) = F(β_{V,V}⁻¹)`
(`map_braiding_hom_eq_inv_of_rank_one`).

Proof: in rank one `F(β_{V,V})` is a scalar `c` and `F(ε)` a scalar `f`, a unit by the snake
identity (`FibreLoopScalar.loop_eq_one_of_rank_one`). The hexagon writes `β_{V,V⊗V}` through two
copies of `β_{V,V}`, and naturality of `β` against `ε` with `β_{V,𝟙} = ρ ∘ λ⁻¹` then reads
`f = c² f` on `F(V)^{⊗3}`.

Any commutative ring; no field.
-/

set_option autoImplicit false

namespace MathlibExt.FibreLoopScalar

open CategoryTheory MonoidalCategory Module BraidedCategory
open Functor.LaxMonoidal Functor.OplaxMonoidal

universe u v w

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  [BraidedCategory C] (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

/-- The hexagon and naturality of `β` against `ε : V ⊗ V ⟶ 𝟙`, as one equation. -/
theorem whiskerLeft_comp_rightUnitor_eq_braid {V : C} (ε : V ⊗ V ⟶ 𝟙_ C) :
    V ◁ ε ≫ (ρ_ V).hom = ((α_ V V V).inv ≫ (β_ V V).hom ▷ V ≫ (α_ V V V).hom ≫
      V ◁ (β_ V V).hom ≫ (α_ V V V).inv) ≫ ε ▷ V ≫ (λ_ V).hom := by
  rw [← braiding_leftUnitor, ← Category.assoc, BraidedCategory.braiding_naturality_right, Category.assoc,
    BraidedCategory.braiding_tensor_right_hom]

/-- The same equation carried to the fibre. -/
theorem fibre_hexagon_cap {V : C} (ε : V ⊗ V ⟶ 𝟙_ C) :
    let B := μ F V V ≫ F.map (β_ V V).hom ≫ δ F V V
    let e' := μ F V V ≫ F.map ε ≫ Functor.OplaxMonoidal.η F
    F.obj V ◁ e' ≫ (ρ_ (F.obj V)).hom = ((α_ _ _ _).inv ≫ B ▷ F.obj V ≫ (α_ _ _ _).hom ≫
      F.obj V ◁ B ≫ (α_ _ _ _).inv) ≫ e' ▷ F.obj V ≫ (λ_ (F.obj V)).hom := by
  intro B e'
  have h := congrArg (fun φ => F.obj V ◁ μ F V V ≫ μ F V (V ⊗ V) ≫ F.map φ) (whiskerLeft_comp_rightUnitor_eq_braid ε)
  simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
    Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_leftUnitor,
    Functor.Monoidal.map_rightUnitor, Functor.Monoidal.map_associator,
    Functor.Monoidal.map_associator_inv] at h
  simp only [B, e', MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc]
  simp only [Category.assoc, Functor.Monoidal.μ_δ_assoc] at h
  have hc : F.obj V ◁ μ F V V ≫ F.obj V ◁ δ F V V = 𝟙 _ := by
    rw [← MonoidalCategory.whiskerLeft_comp, Functor.Monoidal.μ_δ, MonoidalCategory.whiskerLeft_id]
  simp only [reassoc_of% hc] at h
  exact h

/-- **In rank one the transported braiding squares to the identity.** -/
theorem map_braiding_sq_of_rank_one {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C)
    (h : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V)
    (b : Basis (Fin 1) R (F.obj V)) :
    F.map (β_ V V).hom ≫ F.map (β_ V V).hom = 𝟙 _ := by
  set x := b 0
  set B := μ F V V ≫ F.map (β_ V V).hom ≫ δ F V V with hBdef
  set e' := μ F V V ≫ F.map ε ≫ Functor.OplaxMonoidal.η F with he'def
  obtain ⟨c, hc⟩ := MathlibExt.FibreLoopScalar.exists_eq_smul_tmul_of_rank_one b
    (B.hom (TensorProduct.tmul R x x))
  obtain ⟨k, hk⟩ := MathlibExt.FibreLoopScalar.exists_eq_smul_tmul_of_rank_one b
    ((Functor.LaxMonoidal.ε F ≫ F.map η ≫ δ F V V).hom (1 : R))
  have hloop := MathlibExt.FibreLoopScalar.loop_eq_one_of_rank_one b _ _
    (MathlibExt.FibreLoopScalar.snake_transport F η ε h)
  rw [hk, map_smul] at hloop
  set f : R := e'.hom (TensorProduct.tmul R x x) with hfdef
  have hkf : k * f = 1 := hloop
  have hK := congrArg (fun φ : F.obj V ⊗ (F.obj V ⊗ F.obj V) ⟶ F.obj V => φ.hom (TensorProduct.tmul R x (TensorProduct.tmul R x x)))
    (fibre_hexagon_cap F ε)
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply,
    ModuleCat.MonoidalCategory.associator_inv_apply] at hK
  rw [← hBdef, ← he'def] at hK
  rw [ModuleCat.MonoidalCategory.whiskerRight_apply B (F.obj V) (TensorProduct.tmul R x x) x, hc,
    ← TensorProduct.smul_tmul', map_smul, ModuleCat.MonoidalCategory.associator_hom_apply,
    map_smul, ModuleCat.MonoidalCategory.whiskerLeft_apply (F.obj V) B x (TensorProduct.tmul R x x),
    hc, TensorProduct.tmul_smul] at hK
  simp only [map_smul, ModuleCat.MonoidalCategory.associator_inv_apply] at hK
  rw [ModuleCat.MonoidalCategory.whiskerRight_apply e' (F.obj V) (TensorProduct.tmul R x x) x,
    ModuleCat.MonoidalCategory.leftUnitor_hom_apply,
    ModuleCat.MonoidalCategory.whiskerLeft_apply (F.obj V) e' x (TensorProduct.tmul R x x),
    ModuleCat.MonoidalCategory.rightUnitor_hom_apply] at hK
  have hr := congrArg (fun m => b.repr m 0) hK
  simp only [map_smul, Finsupp.smul_apply, smul_eq_mul, x, Basis.repr_self,
    Finsupp.single_eq_same, mul_one] at hr
  have hcc : c * c = 1 := by
    have : k * f = k * (c * (c * f)) := by rw [← hr]
    rw [hkf] at this
    linear_combination (-1 : R) * this + (-(c * c)) * hkf
  have hB2 : B ≫ B = 𝟙 _ := by
    ext t
    obtain ⟨d, rfl⟩ := MathlibExt.FibreLoopScalar.exists_eq_smul_tmul_of_rank_one b t
    simp only [ModuleCat.hom_comp, LinearMap.comp_apply, map_smul, ModuleCat.hom_id,
      LinearMap.id_apply]
    rw [hc, map_smul, hc, smul_smul, smul_smul, mul_assoc, hcc, mul_one]
  have hFB : F.map (β_ V V).hom = δ F V V ≫ B ≫ μ F V V := by
    simp only [hBdef, Category.assoc, Functor.Monoidal.δ_μ_assoc, Functor.Monoidal.δ_μ,
      Category.comp_id]
  rw [hFB]
  simp only [Category.assoc, Functor.Monoidal.μ_δ_assoc, reassoc_of% hB2,
    Functor.Monoidal.δ_μ]

/-- **A rank-one fibre cannot see the chirality of the braiding:** `F(β) = F(β⁻¹)`. -/
theorem map_braiding_hom_eq_inv_of_rank_one {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C)
    (h : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V)
    (b : Basis (Fin 1) R (F.obj V)) :
    F.map (β_ V V).hom = F.map (β_ V V).inv := by
  have h2 := map_braiding_sq_of_rank_one F η ε h b
  have hi : F.map (β_ V V).hom ≫ F.map (β_ V V).inv = 𝟙 _ := by
    rw [← Functor.map_comp, Iso.hom_inv_id, CategoryTheory.Functor.map_id]
  calc F.map (β_ V V).hom = F.map (β_ V V).hom ≫ (F.map (β_ V V).hom ≫ F.map (β_ V V).inv) := by
        rw [hi, Category.comp_id]
    _ = F.map (β_ V V).inv := by rw [← Category.assoc, h2, Category.id_comp]

omit [MonoidalCategory C] in
/-- Over the zero ring a functor to modules identifies all parallel morphisms. -/
theorem map_eq_map_of_subsingleton [Subsingleton R] (G : C ⥤ ModuleCat.{w} R) {X Y : C} (f g : X ⟶ Y) :
    G.map f = G.map g := by
  haveI := Module.subsingleton R (G.obj Y)
  exact ModuleCat.hom_ext (LinearMap.ext fun x => Subsingleton.elim _ _)

end MathlibExt.FibreLoopScalar
