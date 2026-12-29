import QOU.OperatorAlgebra.QSystemFrobeniusForm
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# The conjugate equations of a Q-system, and its two traces

For an object `X` of a monoidal category with an adjoint, a solution of the conjugate equations with
conjugate `Y` is a pair `r : 1 → Y ⊗ X`, `r̄ : 1 → X ⊗ Y` whose zig-zags are identities
(`IsConjSol`): `r` and `r̄*` are the coevaluation and evaluation of an exact pairing.

* `IsQSystem.isConjSol`: the coevaluation `i = η μ*` of a Q-system solves the conjugate equations
  with `Y = X` and `r = r̄ = i`; this uses only the Frobenius relation and the unit laws.
* `IsConjSol.exists_iso`: any two solutions for the same `X` differ by an isomorphism `J` of the
  conjugates, `r₂ = r₁ (J ⊗ 1)` and `r̄₂* = (1 ⊗ J⁻¹) r̄₁*` (uniqueness of duals).
* `IsQSystem.trace_left_eq_right`: on a haploid Q-system whose constant `γ` is a unit, the left and
  right traces of `End(X)` agree: `i* (a ⊗ 1) i = i* (1 ⊗ a) i`. Why: `μ (a ⊗ 1) μ*` is a map of
  right modules and `μ (1 ⊗ a) μ*` one of left modules, so by haploidy both are scalars `c`, `c'`;
  associativity of the convolution gives `c' γ = c γ`.

These are the algebraic inputs of standardness (`QOU.Transcendental.OperatorAlgebra.HaploidStandard`).

Source: R. Longo and J. E. Roberts, K-Theory 11 (1997) 103–159, Sections 2 and 6; S. Carpi,
T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790, Definition 2.17 and Remark 2.18.

## Base ring (§7c)

Any commutative star ring `R`.
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {R : Type*} {C : Type u} [CommRing R] [StarRing R] [Category.{v} C] [Preadditive C]
  [Linear R C] [MonoidalCategory C] [DaggerMonoidal R C]

/-- `(r, r̄)` solves the conjugate equations for `X` with conjugate `Y`: `r` and `r̄*` are the
coevaluation and evaluation of an exact pairing of `Y` with `X`. -/
def IsConjSol {X Y : C} (r : 𝟙_ C ⟶ Y ⊗ X) (rb : 𝟙_ C ⟶ X ⊗ Y) : Prop :=
  X ◁ r ≫ (α_ X Y X).inv ≫ dag rb ▷ X = (ρ_ X).hom ≫ (λ_ X).inv ∧
    r ▷ Y ≫ (α_ Y X Y).hom ≫ Y ◁ dag rb = (λ_ Y).hom ≫ (ρ_ Y).inv

/-- The exact pairing of a solution of the conjugate equations. -/
def IsConjSol.pairing {X Y : C} {r : 𝟙_ C ⟶ Y ⊗ X} {rb : 𝟙_ C ⟶ X ⊗ Y} (h : IsConjSol r rb) :
    ExactPairing Y X where
  coevaluation' := r
  evaluation' := dag rb
  coevaluation_evaluation' := h.1
  evaluation_coevaluation' := h.2

/-- **Solutions are unique up to an isomorphism of the conjugates.** -/
theorem IsConjSol.exists_iso {X Y₁ Y₂ : C} {r₁ : 𝟙_ C ⟶ Y₁ ⊗ X} {rb₁ : 𝟙_ C ⟶ X ⊗ Y₁}
    {r₂ : 𝟙_ C ⟶ Y₂ ⊗ X} {rb₂ : 𝟙_ C ⟶ X ⊗ Y₂} (h₁ : IsConjSol r₁ rb₁) (h₂ : IsConjSol r₂ rb₂) :
    ∃ J : Y₁ ≅ Y₂, r₁ ≫ J.hom ▷ X = r₂ ∧ X ◁ J.inv ≫ dag rb₁ = dag rb₂ := by
  letI p₁ := h₁.pairing
  letI p₂ := h₂.pairing
  refine ⟨leftDualIso p₁ p₂, ?_, ?_⟩
  · have := @coevaluation_comp_leftAdjointMate C _ _ X X (@HasLeftDual.mk _ _ _ X Y₂ p₂)
      (@HasLeftDual.mk _ _ _ X Y₁ p₁) (𝟙 X)
    simp only [MonoidalCategory.whiskerLeft_id, Category.comp_id] at this; exact this
  · have := @leftAdjointMate_comp_evaluation C _ _ X X (@HasLeftDual.mk _ _ _ X Y₁ p₁)
      (@HasLeftDual.mk _ _ _ X Y₂ p₂) (𝟙 X)
    simp only [id_whiskerRight, Category.id_comp] at this; exact this

variable {X : C} [MonObj X]

/-- **The coevaluation `η μ*` of a Q-system solves the conjugate equations**, with `r = r̄`. -/
theorem IsQSystem.isConjSol {γ : R} (h : IsQSystem X γ) :
    IsConjSol (η ≫ dag (μ : X ⊗ X ⟶ X)) (η ≫ dag (μ : X ⊗ X ⟶ X)) := by
  have hd : dag (η ≫ dag (μ : X ⊗ X ⟶ X)) = μ ≫ dag (η : 𝟙_ C ⟶ X) := by
    rw [dag_comp, dag_dag]
  have h1 : dag (μ : X ⊗ X ⟶ X) ≫ dag (η : 𝟙_ C ⟶ X) ▷ X = (λ_ X).inv := by
    rw [← dag_whiskerRight, ← dag_comp, one_mul, dag_leftUnitor]
  have s1 : X ◁ (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ (α_ X X X).inv ≫
      dag (η ≫ dag (μ : X ⊗ X ⟶ X)) ▷ X = (ρ_ X).hom ≫ (λ_ X).inv := by
    rw [hd]
    calc X ◁ (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ (α_ X X X).inv ≫ (μ ≫ dag (η : 𝟙_ C ⟶ X)) ▷ X
        = X ◁ η ≫ (X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫ μ ▷ X) ≫
            dag (η : 𝟙_ C ⟶ X) ▷ X := by
          simp only [MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc]
      _ = (X ◁ η ≫ μ) ≫ (dag (μ : X ⊗ X ⟶ X) ≫ dag (η : 𝟙_ C ⟶ X) ▷ X) := by
          rw [h.frobenius]; simp only [Category.assoc]
      _ = (ρ_ X).hom ≫ (λ_ X).inv := by rw [mul_one, h1]
  refine ⟨s1, ?_⟩
  have ha : dag (α_ X X X).inv = (α_ X X X).hom := by rw [← dag_associator, dag_dag]
  have hl : dag (λ_ X).inv = (λ_ X).hom := by rw [← dag_leftUnitor, dag_dag]
  have h2 := congrArg dag s1
  simpa only [dag_comp, dag_dag, dag_whiskerLeft, dag_whiskerRight, ha, hl, dag_rightUnitor,
    Category.assoc] using h2

variable [MonoidalPreadditive C] [MonoidalLinear R C]

omit [StarRing R] [DaggerMonoidal R C] in
/-- On a haploid algebra a map of right modules `X → X` is a scalar. -/
theorem IsHaploid.eq_smul_of_rightModule (hX : IsHaploid R X) {f : X ⟶ X}
    (hf : μ ≫ f = f ▷ X ≫ μ) : ∃ c : R, f = c • 𝟙 X := by
  obtain ⟨c, hc⟩ := hX.exists_smul (η ≫ f)
  refine ⟨c, ?_⟩
  have hu : (λ_ X).inv ≫ η ▷ X ≫ μ = 𝟙 X := by rw [one_mul, Iso.inv_hom_id]
  calc f = ((λ_ X).inv ≫ η ▷ X ≫ μ) ≫ f := by rw [hu, Category.id_comp]
    _ = (λ_ X).inv ≫ (η ≫ f) ▷ X ≫ μ := by
        rw [Category.assoc, Category.assoc, hf, comp_whiskerRight, Category.assoc]
    _ = c • 𝟙 X := by
        rw [hc, MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul, hu]

omit [StarRing R] [DaggerMonoidal R C] in
/-- On a haploid algebra a map of left modules `X → X` is a scalar. -/
theorem IsHaploid.eq_smul_of_leftModule (hX : IsHaploid R X) {f : X ⟶ X}
    (hf : μ ≫ f = X ◁ f ≫ μ) : ∃ c : R, f = c • 𝟙 X := by
  obtain ⟨c, hc⟩ := hX.exists_smul (η ≫ f)
  refine ⟨c, ?_⟩
  have hu : (ρ_ X).inv ≫ X ◁ η ≫ μ = 𝟙 X := by rw [mul_one, Iso.inv_hom_id]
  calc f = ((ρ_ X).inv ≫ X ◁ η ≫ μ) ≫ f := by rw [hu, Category.id_comp]
    _ = (ρ_ X).inv ≫ X ◁ (η ≫ f) ≫ μ := by
        rw [Category.assoc, Category.assoc, hf, MonoidalCategory.whiskerLeft_comp, Category.assoc]
    _ = c • 𝟙 X := by
        rw [hc, MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, hu]

/-- **The left and right traces of a haploid Q-system agree**: `i* (a ⊗ 1) i = i* (1 ⊗ a) i` for
the coevaluation `i = η μ*` and every `a : X → X`, when `γ` is a unit. -/
theorem IsQSystem.trace_left_eq_right {γ : R} (h : IsQSystem X γ) (hγ : IsUnit γ)
    (hX : IsHaploid R X) (a : X ⟶ X) :
    (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ a ▷ X ≫ dag (η ≫ dag (μ : X ⊗ X ⟶ X)) =
      (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ X ◁ a ≫ dag (η ≫ dag (μ : X ⊗ X ⟶ X)) := by
  have hd : dag (η ≫ dag (μ : X ⊗ X ⟶ X)) = μ ≫ dag (η : 𝟙_ C ⟶ X) := by
    rw [dag_comp, dag_dag]
  -- `a ⋆ 1` is a map of right modules
  have hR : μ ≫ conv a (𝟙 X) = conv a (𝟙 X) ▷ X ≫ μ := by
    have hf := h.frobenius'
    calc μ ≫ conv a (𝟙 X) = (μ ≫ dag (μ : X ⊗ X ⟶ X)) ≫ a ▷ X ≫ μ := by
          simp only [conv, tensorHom_id, Category.assoc]
      _ = dag (μ : X ⊗ X ⟶ X) ▷ X ≫ (α_ X X X).hom ≫ (X ◁ μ ≫ a ▷ X) ≫ μ := by
          rw [← hf]; simp only [Category.assoc]
      _ = dag (μ : X ⊗ X ⟶ X) ▷ X ≫ ((α_ X X X).hom ≫ a ▷ (X ⊗ X)) ≫ X ◁ μ ≫ μ := by
          rw [whisker_exchange]; simp only [Category.assoc]
      _ = dag (μ : X ⊗ X ⟶ X) ▷ X ≫ (a ▷ X) ▷ X ≫ ((α_ X X X).hom ≫ X ◁ μ ≫ μ) := by
          rw [whiskerRight_tensor]; simp only [Category.assoc, Iso.hom_inv_id_assoc]
      _ = conv a (𝟙 X) ▷ X ≫ μ := by
          rw [← MonObj.mul_assoc X]
          simp only [conv, tensorHom_id, comp_whiskerRight, Category.assoc]
  -- `1 ⋆ a` is a map of left modules
  have hL : μ ≫ conv (𝟙 X) a = X ◁ conv (𝟙 X) a ≫ μ := by
    have hf := h.frobenius
    calc μ ≫ conv (𝟙 X) a = (μ ≫ dag (μ : X ⊗ X ⟶ X)) ≫ X ◁ a ≫ μ := by
          simp only [conv, id_tensorHom, Category.assoc]
      _ = X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫ (μ ▷ X ≫ X ◁ a) ≫ μ := by
          rw [← hf]; simp only [Category.assoc]
      _ = X ◁ dag (μ : X ⊗ X ⟶ X) ≫ ((α_ X X X).inv ≫ (X ⊗ X) ◁ a) ≫ μ ▷ X ≫ μ := by
          rw [← whisker_exchange]; simp only [Category.assoc]
      _ = X ◁ dag (μ : X ⊗ X ⟶ X) ≫ X ◁ X ◁ a ≫ ((α_ X X X).inv ≫ μ ▷ X ≫ μ) := by
          rw [tensor_whiskerLeft]; simp only [Category.assoc, Iso.inv_hom_id_assoc]
      _ = X ◁ conv (𝟙 X) a ≫ μ := by
          rw [MonObj.mul_assoc X, Iso.inv_hom_id_assoc]
          simp only [conv, id_tensorHom, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  obtain ⟨c, hc⟩ := hX.eq_smul_of_rightModule hR
  obtain ⟨c', hc'⟩ := hX.eq_smul_of_leftModule hL
  have h11 : conv (𝟙 X) (𝟙 X) = γ • 𝟙 X := by
    rw [conv, id_tensorHom_id, Category.id_comp, h.special]
  -- associativity of `⋆` gives `c' γ = c γ`
  have hcc : (c' * γ) • 𝟙 (𝟙_ C) = (c * γ) • 𝟙 (𝟙_ C) := by
    have e := conv_assoc (𝟙 X) a (𝟙 X)
    rw [hc, hc', conv_smul, conv_smul_right, h11, smul_smul, smul_smul] at e
    have e2 := congrArg (fun f => η ≫ f ≫ dag (η : 𝟙_ C ⟶ X)) e
    simp only [Linear.smul_comp, Linear.comp_smul, Category.id_comp, h.unit] at e2
    exact e2
  have hcc' : c • 𝟙 (𝟙_ C) = c' • 𝟙 (𝟙_ C) := by
    obtain ⟨u, hu⟩ := hγ
    have := congrArg (fun f => ((u⁻¹ : Rˣ) : R) • f) hcc
    simp only [smul_smul] at this
    have e : ∀ x : R, ((u⁻¹ : Rˣ) : R) * (x * u) = x := fun x => by
      rw [mul_comm x, ← _root_.mul_assoc, Units.inv_mul, _root_.one_mul]
    rw [← hu, e, e] at this
    exact this.symm
  calc (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ a ▷ X ≫ dag (η ≫ dag (μ : X ⊗ X ⟶ X))
      = η ≫ conv a (𝟙 X) ≫ dag (η : 𝟙_ C ⟶ X) := by
        rw [hd]; simp only [conv, tensorHom_id, Category.assoc]
    _ = c • 𝟙 (𝟙_ C) := by
        rw [hc, Linear.smul_comp, Linear.comp_smul, Category.id_comp, h.unit]
    _ = c' • 𝟙 (𝟙_ C) := hcc'
    _ = η ≫ conv (𝟙 X) a ≫ dag (η : 𝟙_ C ⟶ X) := by
        rw [hc', Linear.smul_comp, Linear.comp_smul, Category.id_comp, h.unit]
    _ = (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ X ◁ a ≫ dag (η ≫ dag (μ : X ⊗ X ⟶ X)) := by
        rw [hd]; simp only [conv, id_tensorHom, Category.assoc]

end QOU.OperatorAlgebra
