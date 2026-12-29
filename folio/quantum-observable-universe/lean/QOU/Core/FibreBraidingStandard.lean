import QOU.Core.FibreRankChirality
import MathlibExt.HeckeBraidingSelfDual
import MathlibExt.FibreTorsionFree

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The coform forces the standard fibre braiding (Temperley–Lieb premise, bean `qou-evbr`)

Let `Q` be a quantum observable universe over a commutative ring, with free fibre and two-strand
chirality (condition 5), and suppose the crossing of the fundamental object satisfies a Hecke
relation `(B - p)(B + s⁻¹) = 0`, where `-s⁻¹` is the eigenvalue condition 5 puts on the volume form,
and `p⁴ - 1` is not a zero divisor. Then

* `twistScalar_eq_cube`: `s = p³`;
* `braiding_eq_kauffman`: `B = p + p⁻¹ (ε ≫ η)`;
* `antisymmetriser_eq_zero`: the `q`-antisymmetriser of `H₃(q)`, `q = p²`, is zero on `V^{⊗3}`.

So among Hecke braidings the coform excludes the `GL(1|1)` type, and the
Markov trace factors through `TL₃`. The Hecke relation itself is a hypothesis here: it is not one of the axioms.

The two facts used beyond `MathlibExt.HeckeBraidingSelfDual` come from the free fibre
(`MathlibExt.FibreTorsionFree`): a scalar that is not a zero divisor cancels on two-strand
endomorphisms (`eq_zero_of_smul_end_eq_zero`), and the crossing is not a scalar, not even after
multiplication by some `u ≠ 0` (`eq_zero_of_smul_braiding_sub`), since then `V ⊗ V` would factor
through `𝟙` up to `u`, and the fibre rank is two by `fibreRank_eq_two_of_chiral`.
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory Module
open MathlibExt.FibreTorsionFree

universe u v w

variable {R : Type w} [CommRing R]

namespace QuantumObservableUniverse

variable (Q : QuantumObservableUniverse.{u, v, w} R)

/-- **A Hecke relation on the fundamental crossing** with eigenvalues `p` and the volume-form
eigenvalue `-s⁻¹` of condition 5. A hypothesis, not an axiom. -/
def HeckeCrossing (p : R) : Prop :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ (β_ Q.fundamentalObj Q.fundamentalObj).hom
    = (p + -Q.twistScalarInv) • (β_ Q.fundamentalObj Q.fundamentalObj).hom
      - (p * -Q.twistScalarInv) • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)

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
/-- A scalar that is not a zero divisor cancels on two-strand endomorphisms. -/
theorem eq_zero_of_smul_end_eq_zero {c : R} (hc : c ∈ nonZeroDivisors R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    ∀ X : Q.fundamentalObj ⊗ Q.fundamentalObj ⟶ Q.fundamentalObj ⊗ Q.fundamentalObj,
      c • X = 0 → X = 0 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.fibreMonoidal; letI := Q.fibreFaithful; letI := Q.fibreAdditive
  letI := Q.fibreLinear
  exact fun X h => eq_zero_of_smul_eq_zero_of_fibre Q.fibreFunctor (fibreTensorBasis Q.fibreFunctor b) hc h

include hχ b in
/-- The fundamental crossing is not a scalar, not even after multiplication by some `u ≠ 0`. -/
theorem eq_zero_of_smul_braiding_sub (r : R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    ∀ u : R, u • ((β_ Q.fundamentalObj Q.fundamentalObj).hom
      - r • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)) = 0 → u = 0 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  haveI := Q.nontrivial_of_chiral hχ
  intro u h
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  exact eq_zero_of_smul_id_eq_smul_factor_unit Q.fibreFunctor b _ _
    (MathlibExt.HeckeBraidingSelfDual.smul_id_eq_of_smul_sub_eq_zero Q.coform_snake_left
      Q.coform_snake_right h)

include hχ b in
/-- The fundamental crossing is not a scalar. -/
theorem braiding_ne_smul_id (r : R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    (β_ Q.fundamentalObj Q.fundamentalObj).hom
      ≠ r • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj) := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  haveI := Q.nontrivial_of_chiral hχ
  exact fun h => one_ne_zero (Q.eq_zero_of_smul_braiding_sub hχ b r 1 (by rw [h, sub_self, smul_zero]))

include hχ b in
/-- **The twist is the cube of the Hecke eigenvalue**: `s = p³`. -/
theorem twistScalar_eq_cube {p : R} (hH : Q.HeckeCrossing p) : Q.twistScalar = p ^ 3 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  have h := MathlibExt.HeckeBraidingSelfDual.cube_mul_eq_neg_one Q.coform_snake_left
    Q.coform_snake_right hH Q.braiding_volumeForm (Q.eq_zero_of_smul_braiding_sub hχ b _)
  linear_combination Q.twistScalar * h + p ^ 3 * Q.twistScalar_mul_inv

/-- `p` is a unit, with inverse `p² s⁻¹`. -/
theorem p_mul_inv {p : R} (hs : Q.twistScalar = p ^ 3) :
    p * (p ^ 2 * Q.twistScalarInv) = 1 := by
  linear_combination Q.twistScalar_mul_inv - Q.twistScalarInv * hs

include hχ b in
/-- **The coform forces the Kauffman crossing** `B = p + p⁻¹ (ε ≫ η)`, with `p⁻¹ = p² s⁻¹`. -/
theorem braiding_eq_kauffman {p : R} (hH : Q.HeckeCrossing p) (hp4 : p ^ 4 - 1 ∈ nonZeroDivisors R) :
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
  haveI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  exact MathlibExt.HeckeBraidingSelfDual.eq_kauffman Q.coform_snake_left Q.coform_snake_right hH
    Q.braiding_volumeForm (Q.eq_zero_of_smul_braiding_sub hχ b _)
    (Q.p_mul_inv (Q.twistScalar_eq_cube hχ b hH)) (Q.eq_zero_of_smul_end_eq_zero b hp4)

include hχ b in
/-- **The `q`-antisymmetriser of `H₃(q)` is zero on `V^{⊗3}`** (`q = p²`, `σ_i = p B_i`): the
representation factors through the Temperley–Lieb quotient. -/
theorem antisymmetriser_eq_zero {p : R} (hH : Q.HeckeCrossing p) (hp4 : p ^ 4 - 1 ∈ nonZeroDivisors R) :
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
  haveI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  exact MathlibExt.HeckeBraidingSelfDual.antisymmetriser_eq_zero Q.coform_snake_left
    Q.coform_snake_right hH Q.braiding_volumeForm (Q.eq_zero_of_smul_braiding_sub hχ b _)
    (Q.p_mul_inv (Q.twistScalar_eq_cube hχ b hH)) (Q.eq_zero_of_smul_end_eq_zero b hp4) rfl rfl

end QuantumObservableUniverse

end QOU
