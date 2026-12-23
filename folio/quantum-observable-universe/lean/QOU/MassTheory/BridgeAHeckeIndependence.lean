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
* `heckeCrossing_iff_span`: over a domain, for a chiral free fibre, a Hecke crossing with
  `p⁴ ≠ 1` is the same thing as `B = a + b (ε ≫ η)` with `a⁴ ≠ 1`. That is the missing premise.

Ring-first; no measured value.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct Module

universe u v w

namespace QOU.MassTheory.BridgeAHeckeIndependence

section QFaithful

open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat QOU.FreeFin

variable {R : Type w} [CommRing R] (u : Rˣ)

/-- The crossing of the fundamental object, as a linear map on `R² ⊗ R²`. -/
noncomputable def crossL : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] (Fin 2 → R) ⊗[R] (Fin 2 → R) :=
  (β_ (objVf (R := R) u) (objVf u)).hom.hom.hom

theorem crossL_eb (i j : Fin 2) :
    crossL u (eb i ⊗ₜ[R] eb j) =
      ((u ^ lorentzForm (wtV i) (wtV j) : Rˣ) : R) • (eb j ⊗ₜ[R] eb i) :=
  braidRaw_eb_tmul u wtV wtV i j

/-- The coordinate `x_i y_j` of `x ⊗ y`. -/
noncomputable def coord (i j : Fin 2) : (Fin 2 → R) ⊗[R] (Fin 2 → R) →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map (LinearMap.proj i) (LinearMap.proj j)

@[simp] theorem coord_tmul (i j : Fin 2) (x y : Fin 2 → R) :
    coord i j (x ⊗ₜ[R] y) = x i * y j := rfl

/-- **The crossing of the `q`-faithful model satisfies no quadratic relation** when `q⁴ ≠ 1`. -/
theorem braiding_sq_ne (h4 : (u : R) ^ 4 ≠ 1) (a b : R) :
    (β_ (objVf (R := R) u) (objVf u)).hom ≫ (β_ (objVf u) (objVf u)).hom ≠
      a • (β_ (objVf u) (objVf u)).hom + b • 𝟙 (objVf u ⊗ objVf u) := by
  intro h
  have hL : ∀ t, crossL u (crossL u t) = a • crossL u t + b • t := fun t =>
    congrArg (fun φ : (objVf (R := R) u ⊗ objVf u) ⟶ (objVf u ⊗ objVf u) => φ.hom.hom t) h
  have w00 : lorentzForm (wtV 0) (wtV 0) = 1 := rfl
  have w01 : lorentzForm (wtV 0) (wtV 1) = -1 := rfl
  have w10 : lorentzForm (wtV 1) (wtV 0) = -1 := rfl
  have e00 := congrArg (coord 0 0) (hL (eb 0 ⊗ₜ[R] eb 0))
  have e01 := congrArg (coord 0 1) (hL (eb 0 ⊗ₜ[R] eb 1))
  have e10 := congrArg (coord 1 0) (hL (eb 0 ⊗ₜ[R] eb 1))
  simp only [crossL_eb, map_smul, map_add, w00, w01, w10, zpow_one, zpow_neg, coord_tmul,
    smul_eq_mul] at e00 e01 e10
  simp [eb] at e00 e01 e10
  -- `e10 : a = 0`, `e01 : q⁻¹ q⁻¹ = b`, `e00 : q q = a q + b`
  have hu : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  apply h4
  have ha : a = 0 := by linear_combination -(u : R) * e10 - a * hu
  have hb : (u : R) * u = ↑u⁻¹ * ↑u⁻¹ := by
    rw [e00, ha, e01]; ring
  calc (u : R) ^ 4 = (u * u) * (u * u) := by ring
    _ = (↑u⁻¹ * ↑u⁻¹) * (u * u) := by rw [← hb]
    _ = (u * ↑u⁻¹) * (u * ↑u⁻¹) := by ring
    _ = 1 := by rw [hu, one_mul]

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
  exact hB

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
    (β_ (objA (R := R) u) (objA u)).hom ≫ (β_ (objA u) (objA u)).hom = 𝟙 (objA u ⊗ objA u) := by
  apply CartanCat.Hom.ext
  rw [CartanCat.comp_hom, CartanCat.braiding_hom_hom, braidRaw_objA_eq_comm]
  apply ModuleCat.hom_ext
  refine LinearMap.ext fun t => ?_
  exact (TensorProduct.comm R (F4 R) (F4 R)).symm_apply_apply t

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

/-! ## The missing premise, exactly -/

section Exact

variable {R : Type w} [CommRing R] (Q : QuantumObservableUniverse.{u, v, w} R)

/-- The crossing lies in the span of the identity and the cup-cap, with coefficients `a`, `b`. -/
def CrossingInSpan (a b : R) : Prop :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  (β_ Q.fundamentalObj Q.fundamentalObj).hom
    = a • 𝟙 (Q.fundamentalObj ⊗ Q.fundamentalObj)
      + b • ((Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform)

/-- **The premise suffices**, over any commutative ring. -/
theorem heckeCrossing_of_span {a b : R} (h : CrossingInSpan Q a b) : Q.HeckeCrossing a := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst
  have hv := Q.braiding_volumeForm
  set B := (β_ Q.fundamentalObj Q.fundamentalObj).hom
  set E := (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform
  have hBE : B ≫ E = (-Q.twistScalarInv) • E := by
    show B ≫ (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform = _
    rw [← Category.assoc, hv, Linear.smul_comp]
  have hB : B = a • 𝟙 _ + b • E := h
  have hE : b • E = B - a • 𝟙 _ := by rw [hB]; abel
  show B ≫ B = (a + -Q.twistScalarInv) • B - (a * -Q.twistScalarInv) • 𝟙 _
  calc B ≫ B = B ≫ (a • 𝟙 _ + b • E) := by rw [← hB]
    _ = a • B + (-Q.twistScalarInv) • (b • E) := by
        rw [Preadditive.comp_add, Linear.comp_smul, Linear.comp_smul, Category.comp_id, hBE,
          smul_comm b]
    _ = _ := by rw [hE, smul_sub, smul_smul, add_smul, mul_comm a]; abel

/-- **The premise is necessary and sufficient.** Over a domain, for a two-strand chiral universe
with free fibre: a Hecke crossing with `p⁴ ≠ 1` exists iff the crossing is a combination
`a + b (ε ≫ η)` of the identity and the cup-cap with `a⁴ ≠ 1`. -/
theorem heckeCrossing_iff_span [IsDomain R] (hχ : Q.TwoStrandChiral) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    (∃ p, p ^ 4 ≠ 1 ∧ Q.HeckeCrossing p) ↔ ∃ x y, x ^ 4 ≠ 1 ∧ CrossingInSpan Q x y :=
  ⟨fun ⟨p, hp, hH⟩ => ⟨p, _, hp, Q.braiding_eq_kauffman hχ b hH hp⟩,
    fun ⟨x, _, hx, h⟩ => ⟨x, hx, heckeCrossing_of_span Q h⟩⟩

end Exact

end QOU.MassTheory.BridgeAHeckeIndependence
