import QOU.OperatorAlgebra.DaggerConvolution

/-!
# The Frobenius relation of a special algebra

Let `X` be an algebra with a Frobenius form `ε` and coevaluation `i`, in a monoidal category with an
adjoint. `bend i : X ⟶ X ⊗ X` is the multiplication with one leg bent by `i`.

* `frobenius_of_bend`: the Frobenius relation for `μ` and `μ*` follows once `bend i` commutes with
  `μ*`, because `μ` is recovered from `bend i` by the pairing.
* `bend_defect`: if `μ μ* = γ`, the failure `D` of `bend i` to commute with `μ*` satisfies
  `D D* = z ⋆ 1 - γ z`, where `z = (bend i) (bend i)*`.
* `IsFrobeniusForm.ofIso`, `IsHaploid.ofIso`: both properties pass to an isomorphic algebra;
  `IsHaploid.transport` for the algebra structure `MonObj.ofIso` transported along the isomorphism.
-/

open CategoryTheory MonoidalCategory MonObj
namespace QOU.OperatorAlgebra
open DaggerMonoidal
universe v u
variable {R : Type*} {C : Type u} [CommRing R] [StarRing R] [Category.{v} C] [Preadditive C]
  [Linear R C] [MonoidalCategory C] [DaggerMonoidal R C] {X : C} [MonObj X]

omit [CommRing R] [StarRing R] [Preadditive C] [Linear R C] [DaggerMonoidal R C] in
/-- The multiplication with one leg bent by `i`. -/
def bend (i : 𝟙_ C ⟶ X ⊗ X) : X ⟶ X ⊗ X :=
  (λ_ X).inv ≫ i ▷ X ≫ (α_ X X X).hom ≫ X ◁ μ

omit [Preadditive C] in
theorem bend_mul (i : 𝟙_ C ⟶ X ⊗ X) :
    bend i ▷ X ≫ (α_ X X X).hom ≫ X ◁ μ = μ ≫ bend i := by
  have h := mul_assoc X
  calc _ = (λ_ X).inv ▷ X ≫ i ▷ X ▷ X ≫ (α_ X X X).hom ▷ X ≫ (α_ X (X ⊗ X) X).hom ≫
        X ◁ (μ ▷ X ≫ μ) := by simp only [bend]; monoidal
    _ = (λ_ X).inv ▷ X ≫ (α_ (𝟙_ C) X X).hom ≫ (i ▷ (X ⊗ X) ≫ (X ⊗ X) ◁ μ) ≫
        (α_ X X X).hom ≫ X ◁ μ := by rw [h]; monoidal
    _ = _ := by rw [← whisker_exchange]; simp only [bend]; monoidal

omit [Preadditive C] in
theorem mul_eq_bend {ε : X ⟶ 𝟙_ C} {i : 𝟙_ C ⟶ X ⊗ X}
    (hi : (ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom = 𝟙 X) :
    X ◁ bend i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom = μ := by
  calc _ = ((ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom) ▷ X ≫ μ := by
        calc _ = X ◁ (λ_ X).inv ≫ X ◁ i ▷ X ≫ X ◁ (α_ X X X).hom ≫ (α_ X X (X ⊗ X)).inv ≫
              ((X ⊗ X) ◁ μ ≫ (μ ≫ ε) ▷ X) ≫ (λ_ X).hom := by simp only [bend]; monoidal
          _ = _ := by rw [whisker_exchange]; monoidal
    _ = μ := by rw [hi]; simp

/-- If `bend i` commutes with `μ*` then the Frobenius relation holds. -/
theorem frobenius_of_bend {ε : X ⟶ 𝟙_ C} {i : 𝟙_ C ⟶ X ⊗ X}
    (hi : (ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom = 𝟙 X)
    (h : dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom = bend i ≫ X ◁ dag (μ : X ⊗ X ⟶ X)) :
    X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫ μ ▷ X = μ ≫ dag (μ : X ⊗ X ⟶ X) := by
  have hm := mul_eq_bend hi
  calc _ = X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫
        (X ◁ bend i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom) ▷ X := by rw [hm]
    _ = X ◁ (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom) ≫ (α_ X X (X ⊗ X)).inv ≫
        (μ ≫ ε) ▷ (X ⊗ X) ≫ (λ_ (X ⊗ X)).hom := by monoidal
    _ = (X ◁ bend i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom) ≫ dag (μ : X ⊗ X ⟶ X) := by
        rw [h]
        calc _ = X ◁ bend i ≫ (α_ X X X).inv ≫ ((X ⊗ X) ◁ dag (μ : X ⊗ X ⟶ X) ≫
              (μ ≫ ε) ▷ (X ⊗ X)) ≫ (λ_ (X ⊗ X)).hom := by monoidal
          _ = _ := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [hm]

/-- The square of the failure of `bend i` to commute with `μ*`, for a special algebra. -/
theorem bend_defect [MonoidalPreadditive C] [MonoidalLinear R C] {γ : R} (hγ : star γ = γ)
    (h1 : dag (μ : X ⊗ X ⟶ X) ≫ μ = γ • 𝟙 X) (i : 𝟙_ C ⟶ X ⊗ X) :
    (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom - bend i ≫ X ◁ dag (μ : X ⊗ X ⟶ X)) ≫
      dag (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom -
        bend i ≫ X ◁ dag (μ : X ⊗ X ⟶ X)) =
      conv (bend i ≫ dag (bend i)) (𝟙 X) - γ • (bend i ≫ dag (bend i)) := by
  have hsub : ∀ {Y Z : C} (f g : Y ⟶ Z), dag (f - g) = dag f - dag g := by
    intro Y Z f g
    have h2 := dag_add (f - g) g
    rw [sub_add_cancel] at h2
    rw [h2, add_sub_cancel_right]
  have hb : dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom ≫ X ◁ μ = γ • bend i := by
    rw [bend_mul, reassoc_of% h1, Linear.smul_comp, Category.id_comp]
  have hb' := congrArg dag hb
  simp only [dag_comp, dag_dag, dag_whiskerLeft, dag_whiskerRight, dag_associator, dag_smul, hγ,
    Category.assoc] at hb'
  have hm : X ◁ dag (μ : X ⊗ X ⟶ X) ≫ X ◁ μ = γ • 𝟙 _ := by
    rw [← MonoidalCategory.whiskerLeft_comp, h1, MonoidalLinear.whiskerLeft_smul,
      MonoidalCategory.whiskerLeft_id]
  have e1 : (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom) ≫ dag (bend i ≫ X ◁ dag μ) =
      γ • (bend i ≫ dag (bend i)) := by
    calc _ = (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom ≫ X ◁ μ) ≫ dag (bend i) := by
          simp only [dag_comp, dag_dag, dag_whiskerLeft, Category.assoc]
      _ = _ := by rw [hb, Linear.smul_comp]
  have e2 : (bend i ≫ X ◁ dag (μ : X ⊗ X ⟶ X)) ≫
      dag (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom) =
      γ • (bend i ≫ dag (bend i)) := by
    simp only [dag_comp, dag_dag, dag_whiskerRight, dag_associator, Category.assoc, hb',
      Linear.comp_smul]
  have e3 : (bend i ≫ X ◁ dag (μ : X ⊗ X ⟶ X)) ≫ dag (bend i ≫ X ◁ dag μ) =
      γ • (bend i ≫ dag (bend i)) := by
    calc _ = bend i ≫ (X ◁ dag (μ : X ⊗ X ⟶ X) ≫ X ◁ μ) ≫ dag (bend i) := by
          simp only [dag_comp, dag_dag, dag_whiskerLeft, Category.assoc]
      _ = _ := by rw [hm, Linear.smul_comp, Linear.comp_smul, Category.id_comp]
  have e4 : (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom) ≫
      dag (dag (μ : X ⊗ X ⟶ X) ≫ bend i ▷ X ≫ (α_ X X X).hom) =
      conv (bend i ≫ dag (bend i)) (𝟙 X) := by
    simp only [dag_comp, dag_dag, dag_whiskerRight, dag_associator, conv, tensorHom_id,
      comp_whiskerRight, Category.assoc, Iso.hom_inv_id_assoc]
  rw [hsub, Preadditive.sub_comp, Preadditive.comp_sub, Preadditive.comp_sub, e1, e2, e3, e4]
  abel

section Transport
variable {Y : C} [MonObj Y] (e : X ≅ Y) [IsMonHom e.hom]

omit [Preadditive C] in
/-- A Frobenius form passes to an isomorphic algebra. -/
theorem IsFrobeniusForm.ofIso {ε : X ⟶ 𝟙_ C} (h : IsFrobeniusForm ε) :
    IsFrobeniusForm (e.inv ≫ ε) := by
  obtain ⟨i, hi⟩ := h
  refine ⟨i ≫ (e.hom ⊗ₘ e.hom), ?_⟩
  have h1 : (e.hom ⊗ₘ e.hom) ≫ (μ : Y ⊗ Y ⟶ Y) ≫ e.inv = μ := by
    rw [← IsMonHom.mul_hom_assoc, Iso.hom_inv_id, Category.comp_id]
  calc _ = (ρ_ Y).inv ≫ e.inv ▷ 𝟙_ C ≫ X ◁ i ≫ (α_ X X X).inv ≫
        (((e.hom ⊗ₘ e.hom) ≫ (μ : Y ⊗ Y ⟶ Y) ≫ e.inv) ≫ ε) ▷ X ≫ (λ_ X).hom ≫ e.hom := by
        have h2 : e.inv ▷ 𝟙_ C ≫ X ◁ i ≫ (α_ X X X).inv ≫ (e.hom ⊗ₘ e.hom) ▷ X =
            Y ◁ (i ≫ (e.hom ▷ X)) ≫ (α_ Y Y X).inv := by
          simp only [tensorHom_def', comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
            Category.assoc, ← whisker_exchange_assoc, ← associator_inv_naturality_middle_assoc,
            ← associator_inv_naturality_left]
          rw [← comp_whiskerRight_assoc]
          simp
        simp only [comp_whiskerRight, Category.assoc] at h2 ⊢
        rw [reassoc_of% h2]
        simp only [tensorHom_def, MonoidalCategory.whiskerLeft_comp, Category.assoc,
          associator_inv_naturality_right_assoc, whisker_exchange_assoc, leftUnitor_naturality]
    _ = e.inv ≫ ((ρ_ X).inv ≫ X ◁ i ≫ (α_ X X X).inv ≫ (μ ≫ ε) ▷ X ≫ (λ_ X).hom) ≫ e.hom := by
        rw [h1]; simp only [Category.assoc, rightUnitor_inv_naturality_assoc]
    _ = 𝟙 Y := by rw [hi]; simp

include e in
omit [StarRing R] [DaggerMonoidal R C] in
theorem IsHaploid.ofIso (h : IsHaploid R X) : IsHaploid R Y := by
  refine ⟨fun h0 => h.unit_ne_zero ?_, fun f => ?_⟩
  · rw [← cancel_mono e.hom, IsMonHom.one_hom, h0, Limits.zero_comp]
  · obtain ⟨r, hr⟩ := h.exists_smul (f ≫ e.inv)
    refine ⟨r, ?_⟩
    rw [← IsMonHom.one_hom e.hom, ← Linear.smul_comp, ← hr, Category.assoc, Iso.inv_hom_id,
      Category.comp_id]

end Transport

omit [StarRing R] [DaggerMonoidal R C] in
/-- Haploidy passes to the algebra transported along an isomorphism (`MonObj.ofIso`). -/
theorem IsHaploid.transport {Y : C} (e : X ≅ Y) (h : IsHaploid R X) :
    letI := MonObj.ofIso e; IsHaploid R Y := by
  letI : MonObj Y := MonObj.ofIso e
  haveI : IsMonHom e.hom :=
    { one_hom := by
        show (η : 𝟙_ C ⟶ X) ≫ e.hom = (η : 𝟙_ C ⟶ X) ≫ e.hom
        rfl
      mul_hom := by
        show (μ : X ⊗ X ⟶ X) ≫ e.hom = (e.hom ⊗ₘ e.hom) ≫ (e.inv ⊗ₘ e.inv) ≫ μ ≫ e.hom
        simp }
  exact h.ofIso e

end QOU.OperatorAlgebra
