/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.CasimirRoots.SemisimpleRootVectors
import MathlibExt.CartanCriterion
import MathlibExt.LocalizationDerivation
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.RingTheory.TensorProduct.Basic

/-!
# The Casimir connection of a semisimple Lie algebra

`casimir_connection_flat` is Theorem 2.2 of Toledano Laredo, for every Lie algebra with trivial radical over a field of characteristic
zero and every module. The connection itself is defined over a commutative ring. Its flatness follows from `nabla_commute`, which needs
no field; the field enters through the root vectors, see `SemisimpleRootVectors`.

-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Theorem 2.2.
-/

set_option autoImplicit false

open Finset LieAlgebra LieModule Module TensorProduct

namespace CasimirRoots

section Ring

variable {R V L : Type*} [CommRing R] [AddCommGroup V] [Module R V] {n : ℕ}

/-- A linear form on `V` as a polynomial in the coordinates of a basis. -/
noncomputable def linPoly (b : Basis (Fin n) R V) : Dual R V →ₗ[R] MvPolynomial (Fin n) R where
  toFun v := ∑ j, v (b j) • MvPolynomial.X j
  map_add' v w := by simp only [LinearMap.add_apply, add_smul, sum_add_distrib]
  map_smul' c v := by simp only [LinearMap.smul_apply, smul_eq_mul, mul_smul, smul_sum, RingHom.id_apply]

/-- The rational functions on `V` whose denominators are products of the linear forms in `P`: the functions on the complement of their
hyperplanes. -/
abbrev RegularFunctions (b : Basis (Fin n) R V) (P : Finset (Dual R V)) := Localization.Away (∏ v ∈ P, linPoly b v)

/-- A linear form as a function on the complement. -/
noncomputable def rootFun (b : Basis (Fin n) R V) (P : Finset (Dual R V)) : Dual R V →ₗ[R] RegularFunctions b P :=
  (IsScalarTower.toAlgHom R (MvPolynomial (Fin n) R) (RegularFunctions b P)).toLinearMap ∘ₗ linPoly b

/-- The partial derivatives exist on the functions on the complement. -/
theorem exists_partial (b : Basis (Fin n) R V) (P : Finset (Dual R V)) : ∃ D : Fin n → Derivation R (RegularFunctions b P) (RegularFunctions b P),
    ∀ i (f : MvPolynomial (Fin n) R), D i (algebraMap _ (RegularFunctions b P) f) = algebraMap _ _ (MvPolynomial.pderiv i f) := by
  choose D hD using fun i : Fin n => LocalizationDerivation.exists_derivation (B := RegularFunctions b P) (Submonoid.powers (∏ v ∈ P, linPoly b v)) (MvPolynomial.pderiv (R := R) i)
  exact ⟨D, hD⟩

variable [LieRing L] [LieAlgebra R L] {S ι : Type*} [CommRing S] [Algebra R S]
  (M : Type*) [AddCommGroup M] [Module R M] [LieRingModule L M] [LieModule R L M]

/-- The operator `∇ᵢ = ∂ᵢ - h ∑ (∂ᵢ v / v) (x v x (-v) + x (-v) x v)` on `S ⊗ M`, the functions with values in a module `M`. The sum is
over `v ∈ P`, `z v` is `v` as a function, and `D i` is `∂ᵢ`. -/
noncomputable def casimirOp (P : Finset V) (x : V → L) (z : V → S) (D : ι → Derivation R S S) (h : R) (i : ι) : End R (S ⊗[R] M) :=
  LinearMap.rTensor M (D i : S →ₗ[R] S) - h • ∑ v ∈ P, TensorProduct.map (LinearMap.mulLeft R (D i (z v) * Ring.inverse (z v)))
    (toEnd R L M (x v) * toEnd R L M (x (-v)) + toEnd R L M (x (-v)) * toEnd R L M (x v))

/-- The sum over all roots `Φ` with the constant `h` is the sum over the positive roots `P` with the constant `2h`. -/
theorem casimirOp_roots [DecidableEq V] {Φ P : Finset V} (h0 : ∀ v ∈ Φ, -v ∈ Φ) (h1 : P ⊆ Φ) (h2 : ∀ v ∈ Φ, v ∈ P ∨ -v ∈ P) (h3 : ∀ v ∈ P, -v ∉ P)
    (x : V → L) (z : V →ₗ[R] S) (D : ι → Derivation R S S) (h : R) (i : ι) : casimirOp M Φ x z D h i = casimirOp M P x z D (2 * h) i := by
  have hΦ : Φ = P ∪ P.image Neg.neg := ext fun v => by
    rw [mem_union, mem_image]
    exact ⟨fun hv => (h2 v hv).imp id fun h => ⟨-v, h, neg_neg v⟩, by rintro (hv | ⟨w, hw, rfl⟩); exacts [h1 hv, h0 _ (h1 hw)]⟩
  have hdis : Disjoint P (P.image Neg.neg) := disjoint_left.2 fun v hv h4 => by
    obtain ⟨w, hw, rfl⟩ := mem_image.1 h4
    exact h3 w hw hv
  have hinv : ∀ s : S, Ring.inverse (-s) = -Ring.inverse s := fun s => by
    by_cases hs : IsUnit s
    · obtain ⟨u, rfl⟩ := hs
      rw [← Units.val_neg, Ring.inverse_unit, Ring.inverse_unit, inv_neg, Units.val_neg]
    · rw [Ring.inverse_non_unit _ hs, Ring.inverse_non_unit _ fun h => hs (by simpa using h.neg), neg_zero]
  unfold casimirOp
  rw [hΦ, sum_union hdis, sum_image fun _ _ _ _ e => neg_injective e, mul_comm, mul_smul, two_smul]
  congr 3
  refine sum_congr rfl fun v _ => ?_
  rw [map_neg, map_neg, hinv, neg_mul_neg, neg_neg, add_comm]

end Ring

variable {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L] [FiniteDimensional K L]
  {H : LieSubalgebra K L} [H.IsCartanSubalgebra] [IsTriangularizable K H L]

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open LieAlgebra.IsKilling in
/-- The connection is flat over every ring of functions on which the roots are invertible and the derivations commute. -/
theorem casimirOp_commute [IsKilling K L] [DecidableEq (Dual K H)] {S ι M : Type*} [CommRing S] [Algebra K S] [AddCommGroup M] [Module K M] [LieRingModule L M]
    [LieModule K L M] {Φ P : Finset (Dual K H)} {x : Dual K H → L} (hΦ : ∀ v, v ∈ Φ ↔ ∃ α : Weight K H L, α.IsNonZero ∧ α.toLinear = v)
    (h1 : P ⊆ Φ) (h2 : ∀ v ∈ Φ, v ∈ P ∨ -v ∈ P) (h3 : ∀ v ∈ P, -v ∉ P) (hx0 : ∀ v ∉ Φ, x v = 0) (hx : ∀ v ∈ Φ, x v ∈ rootSpace H v)
    (hκ : ∀ v ∈ Φ, killingForm K L (x v) (x (-v)) = 1) {z : Dual K H →ₗ[K] S} (hunit : ∀ v ∈ P, IsUnit (z v))
    {D : ι → Derivation K S S} (hDD : ∀ i j s, D i (D j s) = D j (D i s)) (h : K) (i j : ι) :
    Commute (casimirOp M P x z D h i) (casimirOp M P x z D h j) := by
  let σ : S →+* End K (S ⊗[K] M) := ((Module.End.rTensorAlgHom K S M).comp (Algebra.lmul K S)).toRingHom
  let ρ : L →ₗ⁅K⁆ End K (S ⊗[K] M) := (Module.End.lTensorAlgHom K M S).toLieHom.comp (toEnd K L M)
  let d : ι → End K (S ⊗[K] M) := fun i => LinearMap.rTensor M (D i : S →ₗ[K] S)
  have hRL : ∀ (A : End K S) (B : End K M), Commute (LinearMap.rTensor M A) (LinearMap.lTensor S B) := fun A B =>
    (LinearMap.rTensor_comp_lTensor _ A B).trans (LinearMap.lTensor_comp_rTensor _ A B).symm
  have hT : ∀ i, casimirOp M P x z D h i = nabla σ P d D z (fun v => Ring.inverse (z v)) (fun v => ρ (x v)) (algebraMap K _ h) i := fun i => by
    refine congrArg (d i - ·) ?_
    rw [← Algebra.smul_def]
    refine congrArg (h • ·) (sum_congr rfl fun v _ => ?_)
    rw [← LinearMap.rTensor_comp_lTensor]
    refine congrArg (fun Y : End K (S ⊗[K] M) => LinearMap.rTensor M (LinearMap.mulLeft K (D i (z v) * Ring.inverse (z v))) * Y) ?_
    exact ((Module.End.lTensorAlgHom K M S).map_add _ _).trans
      (congrArg₂ (· + ·) ((Module.End.lTensorAlgHom K M S).map_mul _ _) ((Module.End.lTensorAlgHom K M S).map_mul _ _))
  rw [hT, hT]
  refine nabla_commute (k := K) (rootVectors_of_isKilling ρ hΦ hx0 hx hκ) (isPositive_of_isKilling hΦ h1 h2 h3)
    (fun r s hr hs => (smul_eq_zero.1 hs).resolve_left hr) (fun v hv => Ring.inverse_mul_cancel _ (hunit v hv)) hDD
    (fun i s => ?_) (fun i j => ?_) (fun s v => hRL _ _) (fun i v => hRL _ _) (fun i => Algebra.commutes _ _) (fun s => Algebra.commutes _ _)
    (fun v => Algebra.commutes _ _) i j
  · change LinearMap.rTensor M _ * LinearMap.rTensor M _ = LinearMap.rTensor M _ * LinearMap.rTensor M _ + LinearMap.rTensor M _
    rw [← LinearMap.rTensor_mul, ← LinearMap.rTensor_mul, ← LinearMap.rTensor_add]
    refine congrArg (LinearMap.rTensor M) (LinearMap.ext fun a => ?_)
    change D i (s * a) = s * D i a + D i s * a
    rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul, mul_comm a]
  · change LinearMap.rTensor M _ * LinearMap.rTensor M _ = LinearMap.rTensor M _ * LinearMap.rTensor M _
    rw [← LinearMap.rTensor_mul, ← LinearMap.rTensor_mul]
    exact congrArg (LinearMap.rTensor M) (LinearMap.ext fun a => hDD i j a)

variable {n : ℕ}

/-- **The Casimir connection of a semisimple Lie algebra is flat.** Let `L` have trivial radical, for example let `L` be simple, `H` a
Cartan subalgebra with coordinates, `Φ` the roots, `P` a choice of positive roots, and `x v` root vectors with `(x v, x (-v)) = 1`. On the functions on
the regular part of `H` with values in any `L`-module `M`, the operators
`∇ᵢ = ∂ᵢ - h ∑ (∂ᵢ v / v) (x v x (-v) + x (-v) x v)`, the sum over `v ∈ P`, commute with each other, for every `h`.

The source takes a simple complex Lie algebra with any invariant form. Such a form is a multiple of the Killing form, so another choice
only changes `h`. Root vectors and positive roots as in the hypotheses exist: `exists_rootVectors`. So do the `∂ᵢ`: `exists_partial`.
The second form of the connection in the source, with `h / 2` and the sum over all roots, is `casimirOp_roots`. For other rings of
functions, such as the holomorphic ones, use `casimirOp_commute`.

Cited result: arxiv-math-0009181v3#theorem:2.2 -/
theorem casimir_connection_flat [HasTrivialRadical K L] [DecidableEq (Dual K H)] {M : Type*} [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
    {Φ P : Finset (Dual K H)} {x : Dual K H → L} (hΦ : ∀ v, v ∈ Φ ↔ ∃ α : Weight K H L, α.IsNonZero ∧ α.toLinear = v)
    (h1 : P ⊆ Φ) (h2 : ∀ v ∈ Φ, v ∈ P ∨ -v ∈ P) (h3 : ∀ v ∈ P, -v ∉ P) (hx0 : ∀ v ∉ Φ, x v = 0) (hx : ∀ v ∈ Φ, x v ∈ rootSpace H v)
    (hκ : ∀ v ∈ Φ, killingForm K L (x v) (x (-v)) = 1) (b : Basis (Fin n) K H)
    {D : Fin n → Derivation K (RegularFunctions b P) (RegularFunctions b P)}
    (hD : ∀ i (f : MvPolynomial (Fin n) K), D i (algebraMap _ (RegularFunctions b P) f) = algebraMap _ _ (MvPolynomial.pderiv i f)) (h : K) (i j : Fin n) :
    Commute (casimirOp M P x (rootFun b P) D h i) (casimirOp M P x (rootFun b P) D h j) := by
  have : IsKilling K L := CartanCriterion.isKilling_of_hasTrivialRadical L
  have hunit : ∀ v ∈ P, IsUnit (rootFun b P v) := fun v hv =>
    isUnit_of_dvd_unit (map_dvd (algebraMap (MvPolynomial (Fin n) K) (RegularFunctions b P)) (dvd_prod_of_mem (fun v => linPoly b v) hv))
      (IsLocalization.Away.algebraMap_isUnit (S := RegularFunctions b P) (∏ v ∈ P, linPoly b v))
  have hDD : ∀ i j s, D i (D j s) = D j (D i s) := fun i j s => by
    have h5 : ⁅MvPolynomial.pderiv (R := K) i, MvPolynomial.pderiv j⁆ = 0 := MvPolynomial.derivation_ext fun k => by
      rw [Derivation.commutator_apply, MvPolynomial.pderiv_X, MvPolynomial.pderiv_X]
      simp only [Pi.single_apply]
      split_ifs <;> simp
    have h6 : ⁅D i, D j⁆ = 0 := LocalizationDerivation.derivation_ext (Submonoid.powers (∏ v ∈ P, linPoly b v)) fun f => by
      rw [Derivation.commutator_apply, hD, hD, hD, hD, ← map_sub, ← Derivation.commutator_apply, h5]
      simp
    have := DFunLike.congr_fun h6 s
    rw [Derivation.commutator_apply] at this
    exact sub_eq_zero.1 this
  exact casimirOp_commute hΦ h1 h2 h3 hx0 hx hκ hunit hDD h i j

end CasimirRoots
