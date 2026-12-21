import QOU.Core.FibreRankChirality
import MathlibExt.HeckeBraidingSelfDual
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition

/-!
# The coform forces the standard fibre braiding (Temperley–Lieb premise, bean `qou-evbr`)

Let `Q` be a quantum observable universe over a domain, with free fibre and two-strand chirality
(condition 5), and suppose the crossing of the fundamental object satisfies a Hecke relation
`(B - p)(B + s⁻¹) = 0`, where `-s⁻¹` is the eigenvalue condition 5 puts on the volume form, and
`p⁴ ≠ 1`. Then

* `twistScalar_eq_cube`: `s = p³`;
* `braiding_eq_kauffman`: `B = p + p⁻¹ (ε ≫ η)`;
* `antisymmetriser_eq_zero`: the `q`-antisymmetriser of `H₃(q)`, `q = p²`, is zero on `V^{⊗3}`.

So among Hecke braidings the coform excludes the `GL(1|1)` type (`q⁴ ≠ 1`), and the Markov trace factors
through `TL₃`. The Hecke relation itself is a hypothesis here: it is not one of the axioms.

The two facts used beyond `MathlibExt.HeckeBraidingSelfDual` come from the free fibre: Hom-spaces are
torsion-free (`noZeroSMulDivisors_end`), and the crossing is not a scalar
(`braiding_ne_smul_id`), since a scalar crossing would make `V ⊗ V` factor through `𝟙`, and the
fibre rank is two by `fibreRank_eq_two_of_chiral`.
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory Module

universe u v w

variable {R : Type w} [CommRing R]

section Fibre

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [Preadditive C] [Linear R C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] [F.Faithful] [F.Additive] [F.Linear R]

/-- Morphisms into an object with torsion-free fibre are torsion-free. -/
theorem noZeroSMulDivisors_hom_of_fibre (X Y : C) [NoZeroSMulDivisors R (F.obj Y)] :
    NoZeroSMulDivisors R (X ⟶ Y) := by
  refine ⟨fun {c f} h => ?_⟩
  by_cases hc : c = 0
  · exact Or.inl hc
  refine Or.inr (F.map_injective ?_)
  have h' : c • F.map f = 0 := by rw [← F.map_smul, h, F.map_zero]
  rw [F.map_zero]
  ext x
  have hx : c • (F.map f).hom x = 0 := by
    have := congrArg (fun g => g.hom x) h'
    simpa using this
  simpa using (smul_eq_zero.mp hx).resolve_left hc

/-- The fibre of `V ⊗ V` is free with basis the products of basis vectors. -/
noncomputable def fibreTensorBasis {V : C} {n : ℕ} (b : Basis (Fin n) R (F.obj V)) :
    Basis (Fin n × Fin n) R (F.obj (V ⊗ V)) :=
  (b.tensorProduct b).map (Functor.Monoidal.μIso F V V).toLinearEquiv

/-- `V ⊗ V` does not factor through `𝟙` when the fibre of `V` has rank two. -/
theorem smul_id_ne_factor_unit [Nontrivial R] {V : C} (b : Basis (Fin 2) R (F.obj V))
    (f : V ⊗ V ⟶ 𝟙_ C) (g : 𝟙_ C ⟶ V ⊗ V) (h : f ≫ g = 𝟙 (V ⊗ V)) : False := by
  have hF : F.map f ≫ F.map g = 𝟙 _ := by rw [← F.map_comp, h, F.map_id]
  have hs : Function.Surjective (F.map g).hom := fun y =>
    ⟨(F.map f).hom y, by simpa using congrArg (fun k => k.hom y) hF⟩
  let e : R ≃ₗ[R] F.obj (𝟙_ C) := (Functor.Monoidal.εIso F).toLinearEquiv
  have hle := card_le_of_surjective R
    ((fibreTensorBasis F b).equivFun.toLinearMap ∘ₗ (F.map g).hom ∘ₗ e.toLinearMap ∘ₗ
      (LinearEquiv.funUnique (Fin 1) R R).toLinearMap)
    ((fibreTensorBasis F b).equivFun.surjective.comp
      (hs.comp (e.surjective.comp (LinearEquiv.funUnique (Fin 1) R R).surjective)))
  simp at hle

end Fibre

namespace QuantumObservableUniverse

variable [IsDomain R] (Q : QuantumObservableUniverse.{u, v, w} R)

/-- **A Hecke relation on the fundamental crossing** with eigenvalues `p` and the volume-form
eigenvalue `-s⁻¹` of condition 5. A hypothesis, not an axiom. -/
def HeckeCrossing (p : R) : Prop :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ (β_ Q.fundamentalObj Q.fundamentalObj).hom
    = (p + -Q.twistScalarInv) • (β_ Q.fundamentalObj Q.fundamentalObj).hom
      - (p * -Q.twistScalarInv) • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)

omit [IsDomain R] in
/-- The volume form is an eigenvector of the crossing, of eigenvalue `-s⁻¹`. -/
theorem braiding_volumeForm :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ (Q.exteriorSquareProj ≫ Q.volumeIso.hom)
      = (-Q.twistScalarInv) • (Q.exteriorSquareProj ≫ Q.volumeIso.hom) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  rw [← Category.assoc, Q.exteriorSquare_antisym, Linear.smul_comp]

variable {n : ℕ} (hχ : Q.TwoStrandChiral)
  (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))

include b in
theorem noZeroSMulDivisors_end :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    NoZeroSMulDivisors R (Q.fundamentalObj ⊗ Q.fundamentalObj ⟶
      Q.fundamentalObj ⊗ Q.fundamentalObj) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.fibreMonoidal; letI := Q.fibreFaithful; letI := Q.fibreAdditive
  letI := Q.fibreLinear
  haveI := (fibreTensorBasis Q.fibreFunctor b).noZeroSMulDivisors
  exact noZeroSMulDivisors_hom_of_fibre Q.fibreFunctor _ _

include hχ b in
/-- The fundamental crossing is not a scalar. -/
theorem braiding_ne_smul_id (r : R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    (β_ Q.fundamentalObj Q.fundamentalObj).hom
      ≠ r • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := monoidalLinearOfFaithful R Q.fibreFunctor
  intro h
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  have hrot := MathlibExt.HeckeBraidingSelfDual.rotation (R := R) (a := r) (b := 0)
    Q.coform_snake_left Q.coform_snake_right (by rw [h]; simp [smul_smul])
  rw [zero_smul, zero_add] at hrot
  have h1 : 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)
      = ((r * r) • (Q.exteriorSquareProj ≫ Q.volumeIso.hom)) ≫ Q.coform := by
    calc _ = (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫
          (β_ Q.fundamentalObj Q.fundamentalObj).inv := by simp
      _ = _ := by
        rw [hrot, h]
        simp only [Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.assoc,
          smul_smul]
  exact smul_id_ne_factor_unit Q.fibreFunctor b _ _ h1.symm

include hχ b in
/-- **The twist is the cube of the Hecke eigenvalue**: `s = p³`. -/
theorem twistScalar_eq_cube {p : R} (hH : Q.HeckeCrossing p) : Q.twistScalar = p ^ 3 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := monoidalLinearOfFaithful R Q.fibreFunctor
  haveI := Q.noZeroSMulDivisors_end b
  have h := MathlibExt.HeckeBraidingSelfDual.cube_mul_eq_neg_one Q.coform_snake_left
    Q.coform_snake_right hH Q.braiding_volumeForm (Q.braiding_ne_smul_id hχ b _)
  linear_combination Q.twistScalar * h + p ^ 3 * Q.twistScalar_mul_inv

omit [IsDomain R] in
/-- `p` is a unit, with inverse `p² s⁻¹`. -/
theorem p_mul_inv {p : R} (hs : Q.twistScalar = p ^ 3) :
    p * (p ^ 2 * Q.twistScalarInv) = 1 := by
  linear_combination Q.twistScalar_mul_inv - Q.twistScalarInv * hs

include hχ b in
/-- **The coform forces the Kauffman crossing** `B = p + p⁻¹ (ε ≫ η)`, with `p⁻¹ = p² s⁻¹`. -/
theorem braiding_eq_kauffman {p : R} (hH : Q.HeckeCrossing p) (hp4 : p ^ 4 ≠ 1) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    (β_ Q.fundamentalObj Q.fundamentalObj).hom
      = p • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)
        + (p ^ 2 * Q.twistScalarInv) •
          ((Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := monoidalLinearOfFaithful R Q.fibreFunctor
  haveI := Q.noZeroSMulDivisors_end b
  exact MathlibExt.HeckeBraidingSelfDual.eq_kauffman Q.coform_snake_left Q.coform_snake_right hH
    Q.braiding_volumeForm (Q.braiding_ne_smul_id hχ b _)
    (Q.p_mul_inv (Q.twistScalar_eq_cube hχ b hH)) hp4

include hχ b in
/-- **The `q`-antisymmetriser of `H₃(q)` is zero on `V^{⊗3}`** (`q = p²`, `σ_i = p B_i`): the
representation factors through the Temperley–Lieb quotient. -/
theorem antisymmetriser_eq_zero {p : R} (hH : Q.HeckeCrossing p) (hp4 : p ^ 4 ≠ 1) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    let V := Q.fundamentalObj
    let p' := p ^ 2 * Q.twistScalarInv
    let T₁ : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V := (β_ V V).hom ▷ V
    let T₂ : (V ⊗ V) ⊗ V ⟶ (V ⊗ V) ⊗ V :=
      (α_ V V V).hom ≫ V ◁ (β_ V V).hom ≫ (α_ V V V).inv
    𝟙 _ - p' • (T₁ + T₂) + p' ^ 2 • (T₁ ≫ T₂ + T₂ ≫ T₁) - p' ^ 3 • (T₁ ≫ T₂ ≫ T₁) = 0 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := monoidalLinearOfFaithful R Q.fibreFunctor
  haveI := Q.noZeroSMulDivisors_end b
  exact MathlibExt.HeckeBraidingSelfDual.antisymmetriser_eq_zero Q.coform_snake_left
    Q.coform_snake_right hH Q.braiding_volumeForm (Q.braiding_ne_smul_id hχ b _)
    (Q.p_mul_inv (Q.twistScalar_eq_cube hχ b hH)) hp4 rfl rfl

end QuantumObservableUniverse

end QOU
