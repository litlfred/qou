import QOU.Core.FibreBraidingStandard
import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.Core.Z2Witness
import QOU.MassTheory.BridgeAAssembly
import QOU.MassTheory.BridgeAHeckeTypeFromFusion

/-!
# The Hecke relation of Bridge A is independent of the quantum observable universe axioms

Audit: `docs/audits/2026-12-23-bridge-a-locality-and-independence.md` (beans `qou-3ewg`, `qou-xp08`).

Locality of the `n`-body sector holds in every braided category (`BridgeAHeckeNStrand`,
`BridgeAActionSector`). The rest of Bridge A is the Hecke relation: the two-body crossing
`B = β_{V,V}` of the fundamental object has two eigenvalues. Here:

* `braiding_sq_ne`: in the `q`-faithful model, `B² = a B + b` has no solution `a, b`, once
  `q⁴ ≠ 1`. The crossing has the three eigenvalues `q, q⁻¹, -q⁻¹`;
* `qFaithful_not_heckeCrossing`, `qFaithful_chiral`: so that quantum observable universe, which is
  two-strand chiral, has no Hecke crossing, for any second eigenvalue;
* `no_normalForm`: the two-idempotent normal form that `heckeMonodromy_of_factorizable` takes as
  its input fails there for every pair of scalars;
* `exists_chiral_not_hecke`: the case `R = ℚ`, `q = 2`, so the hypotheses are met;
* `braiding_objA_sq`: there the braiding of `A`, the object on which the Lagrangian acts, is an
  involution. So the Lagrangian's own sector does not determine the crossing of `V`;
* `z2_heckeCrossing`: the `ℤ/2` model does have a Hecke crossing (at `p = 1`; it is not chiral).
  So the Lean structure neither proves nor refutes the relation;

The premise that is missing is in `BridgeAHeckePremise`. `BridgeALoopValue` derives it when the loop
value `δ` of the fundamental object is not `±2`; this model has `δ² = 4`.

The fibre computations (`braiding_objVf_sq_ne`, `braiding_objA_involutive`) sit with the model
in `QFaithfulObservableUniverseWitness`; this file states the consequences in the category.

Ring-first; no measured value.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory

universe w

namespace QOU.MassTheory.BridgeAHeckeIndependence

section QFaithful

open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat QOU.FreeFin

variable {R : Type w} [CommRing R] (u : Rˣ)

/-- **The crossing of the `q`-faithful model satisfies no quadratic relation** when `q⁴ ≠ 1`.
The computation on the fibre is `braiding_objVf_sq_ne`. -/
theorem braiding_sq_ne (h4 : (u : R) ^ 4 ≠ 1) (a b : R) :
    (β_ (objVf (R := R) u) (objVf u)).hom ≫ (β_ (objVf u) (objVf u)).hom ≠
      a • (β_ (objVf u) (objVf u)).hom + b • 𝟙 (objVf u ⊗ objVf u) :=
  braiding_objVf_sq_ne u h4 a b

/-- **No normal form.** No scalars `c`, `q'` put the two-body crossing of the `q`-faithful model in
the form `c q' Π₊ - c q'⁻¹ Π₋` that `heckeMonodromy_of_factorizable` takes as input. -/
theorem no_normalForm (h4 : (u : R) ^ 4 ≠ 1) (c q' : Rˣ) :
    ¬ BridgeAAssembly.LeveltDeligneNormalForm (K := R)
      (BridgeAHeckeTypeFromFusion.braidEnd (objVf (R := R) u)) c q' := by
  intro h
  have hq := BridgeAAssembly.eigen_quad_of_normalForm h
  refine braiding_sq_ne u h4 ((c : R) * q' - c * ↑q'⁻¹) ((c : R) * q' * (c * ↑q'⁻¹)) ?_
  set B : End (objVf (R := R) u ⊗ objVf u) := BridgeAHeckeTypeFromFusion.braidEnd (objVf u)
  have hB : B * B = ((c : R) * q' - c * ↑q'⁻¹) • B + ((c : R) * q' * (c * ↑q'⁻¹)) • 1 := by
    simp only [Algebra.algebraMap_eq_smul_one, sub_mul, mul_add, mul_smul_comm, smul_mul_assoc,
      mul_one, one_mul, smul_sub] at hq
    generalize (c : R) * ↑q' = x at hq ⊢
    generalize (c : R) * ↑q'⁻¹ = y at hq ⊢
    rw [sub_smul, mul_comm x y, ← smul_smul, ← sub_eq_zero, ← hq]
    abel
  exact congrArg End.asHom hB

variable [IsNoetherianRing R] (q qinv : R) (hq : q * qinv = 1) (hcasimir : IsUnit (q - qinv))
  (hsix : IsUnit (6 : R)) (hgeneric : ∀ k : ℕ, 2 ≤ k → q ^ k ≠ 1)

/-- **A quantum observable universe with no Hecke crossing**, for any eigenvalue `p`. -/
theorem qFaithful_not_heckeCrossing (p : R) :
    ¬ (qFaithfulQOU R q qinv hq hcasimir hsix hgeneric).HeckeCrossing p := by
  intro h
  let u : Rˣ := ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩
  refine braiding_sq_ne u (hgeneric 4 (by omega)) (p + -qinv) (-(p * -qinv)) ?_
  rw [neg_smul, ← sub_eq_add_neg]
  exact h

/-- That universe is two-strand chiral (condition 5). -/
theorem qFaithful_chiral :
    (qFaithfulQOU R q qinv hq hcasimir hsix hgeneric).TwoStrandChiral := by
  let Q := qFaithfulQOU R q qinv hq hcasimir hsix hgeneric
  let u : Rˣ := ⟨q, qinv, hq, mul_comm q qinv ▸ hq⟩
  letI := Q.catInst; letI := Q.monInst; letI := Q.braidedInst; letI := Q.fibreFaithful
  intro h
  have h' : (β_ (objVf (R := R) u) (objVf u)).hom = (β_ (objVf u) (objVf u)).inv :=
    Q.fibreFunctor.map_injective h
  refine braiding_not_symmetric_on_Vf u (hgeneric 2 le_rfl) ?_
  nth_rewrite 2 [h']
  exact Iso.hom_inv_id _

omit [IsNoetherianRing R] in
/-- **The action's own object does not see the crossing of `V`.** In the `q`-faithful model the
braiding of the object `A` on which the Lagrangian acts is an involution, although that of the
fundamental object is not (`braiding_not_symmetric_on_Vf`). -/
theorem braiding_objA_sq :
    (β_ (objA (R := R) u) (objA u)).hom ≫ (β_ (objA u) (objA u)).hom = 𝟙 (objA u ⊗ objA u) :=
  braiding_objA_involutive u

/-- **Non-vacuity**: over `ℚ`, at `q = 2`, there is a two-strand chiral quantum observable universe
with no Hecke crossing. -/
theorem exists_chiral_not_hecke :
    ∃ Q : QuantumObservableUniverse.{1, 0, 0} ℚ, Q.TwoStrandChiral ∧ ∀ p, ¬ Q.HeckeCrossing p := by
  have hq : (2 : ℚ) * (1 / 2) = 1 := by norm_num
  have hc : IsUnit ((2 : ℚ) - 1 / 2) := by norm_num
  have h6 : IsUnit (6 : ℚ) := by norm_num
  have hg : ∀ k : ℕ, 2 ≤ k → (2 : ℚ) ^ k ≠ 1 := fun k hk =>
    (one_lt_pow₀ (by norm_num) (by omega)).ne'
  exact ⟨_, qFaithful_chiral 2 (1 / 2) hq hc h6 hg, qFaithful_not_heckeCrossing 2 (1 / 2) hq hc h6 hg⟩

end QFaithful

/-- **A quantum observable universe with a Hecke crossing**: the `ℤ/2` model, at `p = 1`. -/
theorem z2_heckeCrossing {R : Type w} [CommRing R] [Nontrivial R] [IsNoetherianRing R]
    (h2 : IsUnit (2 : R)) : (QOU.Z2Witness.z2QOU h2).HeckeCrossing 1 := by
  let Q := QOU.Z2Witness.z2QOU h2
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  show (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ (β_ Q.fundamentalObj Q.fundamentalObj).hom
    = ((1 : R) + -1) • (β_ Q.fundamentalObj Q.fundamentalObj).hom
      - ((1 : R) * -1) • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)
  rw [add_neg_cancel, zero_smul, one_mul, neg_one_smul, sub_neg_eq_add, zero_add]
  exact SymmetricCategory.symmetry (C := QOU.Z2Witness.Cat R) _ _

end QOU.MassTheory.BridgeAHeckeIndependence
