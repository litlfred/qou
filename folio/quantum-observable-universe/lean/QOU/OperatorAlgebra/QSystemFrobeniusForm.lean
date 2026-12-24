import QOU.OperatorAlgebra.QSystem

/-!
# The unit of a Frobenius algebra is a non-degenerate form

Let `X` be an algebra in a monoidal category with an adjoint, whose multiplication `μ` and
comultiplication `μ*` satisfy the Frobenius relation. Then `η*` is a Frobenius form: the pairing
`η* μ` has the coevaluation `η μ*` (`isFrobeniusForm_dag_unit`). No speciality and no isometry of
the unit are used. In particular every Q-system has this form (`IsQSystem.isFrobeniusForm`), and so has every
algebra isomorphic to one (`exists_isFrobeniusForm_of_isQSystem_ofIso`). This is the converse of
`haploid_exists_isQSystem`.

Why it holds. With the Frobenius relation, the snake `(1 ⊗ η μ*) (η* μ ⊗ 1)` becomes
`(1 ⊗ η) μ · μ* (η* ⊗ 1)`; the first factor is the right unit law, the second the adjoint of the
left unit law.

Source: S. Carpi, T. Gaudio, L. Giorgetti and R. Hillier, arXiv:2211.12790, Section 3; R. Longo
and J. E. Roberts (1997), Section 6.

## Base ring (§7c)

Any commutative star ring `R`.
-/

open CategoryTheory MonoidalCategory MonObj

namespace QOU.OperatorAlgebra

open DaggerMonoidal

universe v u

variable {R : Type*} {C : Type u} [CommRing R] [StarRing R] [Category.{v} C] [Preadditive C]
  [Linear R C] [MonoidalCategory C] [DaggerMonoidal R C] {X : C} [MonObj X]

/-- **The unit of a Frobenius algebra is a Frobenius form**, with coevaluation `η μ*`. -/
theorem isFrobeniusForm_dag_unit
    (hfrob : X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫ μ ▷ X = μ ≫ dag (μ : X ⊗ X ⟶ X)) :
    IsFrobeniusForm (dag (η : 𝟙_ C ⟶ X)) := by
  refine ⟨η ≫ dag μ, ?_⟩
  have h1 : dag (μ : X ⊗ X ⟶ X) ≫ dag (η : 𝟙_ C ⟶ X) ▷ X = (λ_ X).inv := by
    rw [← dag_whiskerRight, ← dag_comp, one_mul, dag_leftUnitor]
  calc (ρ_ X).inv ≫ X ◁ (η ≫ dag (μ : X ⊗ X ⟶ X)) ≫ (α_ X X X).inv ≫
        (μ ≫ dag (η : 𝟙_ C ⟶ X)) ▷ X ≫ (λ_ X).hom
      = (ρ_ X).inv ≫ X ◁ η ≫ (X ◁ dag (μ : X ⊗ X ⟶ X) ≫ (α_ X X X).inv ≫ μ ▷ X) ≫
          dag (η : 𝟙_ C ⟶ X) ▷ X ≫ (λ_ X).hom := by
        simp only [MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc]
    _ = ((ρ_ X).inv ≫ X ◁ η ≫ μ) ≫ (dag (μ : X ⊗ X ⟶ X) ≫ dag (η : 𝟙_ C ⟶ X) ▷ X) ≫
          (λ_ X).hom := by
        rw [hfrob]; simp only [Category.assoc]
    _ = 𝟙 X := by rw [mul_one, h1]; simp

/-- **A Q-system has a non-degenerate form**: `η*`. -/
theorem IsQSystem.isFrobeniusForm {γ : R} (h : IsQSystem X γ) :
    IsFrobeniusForm (dag (η : 𝟙_ C ⟶ X)) :=
  isFrobeniusForm_dag_unit h.frobenius

omit [MonObj X] in
/-- **An algebra isomorphic to a Q-system has a non-degenerate form.** If the algebra transported
along `e : M ≅ Y` is a Q-system, then `M` has the Frobenius form `e.hom ≫ (η e.hom)*`. -/
theorem exists_isFrobeniusForm_of_isQSystem_ofIso {M Y : C} [MonObj M] (e : M ≅ Y) {γ : R}
    (h : @IsQSystem R C _ _ _ _ _ _ _ Y (MonObj.ofIso e) γ) :
    ∃ ε : M ⟶ 𝟙_ C, IsFrobeniusForm ε := by
  letI : MonObj Y := MonObj.ofIso e
  have hF := h.isFrobeniusForm
  haveI : IsMonHom e.symm.hom :=
    { one_hom := by
        show ((η : 𝟙_ C ⟶ M) ≫ e.hom) ≫ e.inv = η
        simp
      mul_hom := by
        show ((e.inv ⊗ₘ e.inv) ≫ (μ : M ⊗ M ⟶ M) ≫ e.hom) ≫ e.inv = (e.inv ⊗ₘ e.inv) ≫ μ
        simp }
  exact ⟨_, hF.ofIso e.symm⟩

end QOU.OperatorAlgebra
