/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Order.Antidiag.Finsupp
import Mathlib.LinearAlgebra.Trace
import Mathlib.LinearAlgebra.Finsupp.Supported


/-!
# Molien series for a diagonal action (graded character of the symmetric powers)

Tier A (`MathlibExt`) staging file; no `QOU.*` import and no physical input; generic over a
commutative ring.  For `ζ : σ → R` acting on `R[σ]` by scaling the generators:

* `diagAction_monomial`: each monomial is an eigenvector with eigenvalue `ζ^d`;
* `trace_diagAction_piece`: the trace on the degree-`n` piece is `∑_{|d|=n} ζ^d`;
* `sum_antidiag_eq_coeff_prod`: that sum is the `n`-th coefficient of `∏ 1/(1-ζ_i t)`.

Together these give the Molien series `∑_n tr(ζ | Sym^n) tᴺ = ∏ 1/(1-ζ_i t)` for diagonal elements.
Averaging over a finite group of such elements (with `|G|` invertible) gives invariant dimensions
via Mathlib's `FDRep.average_char_eq_finrank_invariants`; the non-diagonal case is not built.
-/

set_option autoImplicit false
namespace MolienDiagonal
open MvPolynomial PowerSeries Finset
open scoped TensorProduct

variable {σ : Type*} [Fintype σ] [DecidableEq σ] {R : Type*} [CommRing R]

/-- Diagonal scaling of the generators. -/
noncomputable def diagAction (ζ : σ → R) : MvPolynomial σ R →ₐ[R] MvPolynomial σ R :=
  aeval (fun i => MvPolynomial.C (ζ i) * X i)

theorem diagAction_monomial (ζ : σ → R) (d : σ →₀ ℕ) :
    diagAction ζ (monomial d 1) = (∏ i, ζ i ^ d i) • monomial d 1 := by
  rw [diagAction, aeval_monomial, Finsupp.prod_fintype _ _ (by simp)]
  simp only [map_one, one_mul, mul_pow, Finset.prod_mul_distrib, ← map_pow, ← map_prod]
  rw [monomial_eq, Finsupp.prod_fintype _ _ (by simp)]
  rw [MvPolynomial.smul_eq_C_mul, map_prod]; simp [map_pow]

/-- Molien coefficient identity: `∑_{|d|=n} ζ^d` is the `n`-th coefficient of `∏ 1/(1-ζ_i t)`. -/
theorem sum_antidiag_eq_coeff_prod (ζ : σ → R) (n : ℕ) :
    ∑ l ∈ finsuppAntidiag (Finset.univ : Finset σ) n, ∏ i, ζ i ^ l i =
      coeff n (∏ i, PowerSeries.mk fun m => ζ i ^ m) := by
  rw [PowerSeries.coeff_prod]
  simp [coeff_mk]


/-- The degree-`n` piece of the polynomial ring. -/
abbrev piece (R : Type*) [CommRing R] (σ : Type*) (n : ℕ) : Submodule R (MvPolynomial σ R) :=
  weightedHomogeneousSubmodule R (fun _ : σ => (1 : ℕ)) n

theorem mem_piece_iff (n : ℕ) (p : MvPolynomial σ R) :
    p ∈ piece R σ n ↔ ∀ d ∈ p.support, Finsupp.weight (fun _ : σ => (1 : ℕ)) d = n := by
  rw [piece, mem_weightedHomogeneousSubmodule]
  exact ⟨fun h d hd => h (mem_support_iff.mp hd), fun h d hd => h d (mem_support_iff.mpr hd)⟩

theorem diagAction_mem_piece (ζ : σ → R) (n : ℕ) (p : MvPolynomial σ R) (hp : p ∈ piece R σ n) :
    diagAction ζ p ∈ piece R σ n := by
  have e : diagAction ζ p = ∑ d ∈ p.support, diagAction ζ (monomial d (coeff d p)) := by
    conv_lhs => rw [p.as_sum]
    rw [map_sum]
  rw [e]
  refine Submodule.sum_mem _ fun d hd => ?_
  have h1 : Finsupp.weight (fun _ : σ => (1 : ℕ)) d = n := (mem_piece_iff n p).mp hp d hd
  have h2 : monomial d (coeff d p) = coeff d p • monomial d (1 : R) := by simp [smul_monomial]
  rw [h2, map_smul, diagAction_monomial, smul_smul]
  refine Submodule.smul_mem _ _ ?_
  rw [piece, mem_weightedHomogeneousSubmodule]
  exact isWeightedHomogeneous_monomial _ _ _ h1


/-- Exponent vectors of total degree `n`. -/
def T (σ : Type*) (n : ℕ) : Set (σ →₀ ℕ) := {d | Finsupp.weight (fun _ : σ => (1 : ℕ)) d = n}

theorem piece_eq_supported (n : ℕ) :
    piece R σ n = Finsupp.supported R R (T σ n) :=
  weightedHomogeneousSubmodule_eq_finsupp_supported R _ n

theorem T_eq_antidiag (n : ℕ) : T σ n = ↑(finsuppAntidiag (Finset.univ : Finset σ) n) := by
  ext d
  simp only [T, Set.mem_setOf_eq, Finset.mem_coe, mem_finsuppAntidiag]
  rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (by simp)]
  simp

/-- Basis of the degree-`n` piece by exponent vectors. -/
noncomputable def pieceBasis (n : ℕ) : Module.Basis (T σ n) R (piece R σ n) :=
  Finsupp.basisSingleOne.map
    (((LinearEquiv.ofEq _ _ (piece_eq_supported (R := R) n)).trans
      (Finsupp.supportedEquivFinsupp (M := R) (R := R) (T σ n))).symm)

theorem pieceBasis_coe (n : ℕ) (j : T σ n) :
    ((pieceBasis (R := R) n j : piece R σ n) : MvPolynomial σ R) = monomial j.1 1 := by
  simp only [pieceBasis, Module.Basis.map_apply, LinearEquiv.symm_trans_apply, Finsupp.coe_basisSingleOne]
  show (((Finsupp.supportedEquivFinsupp (M := R) (R := R) (T σ n)).symm (Finsupp.single j 1) :
    Finsupp.supported R R (T σ n)) : (σ →₀ ℕ) →₀ R) = _
  rw [Finsupp.supportedEquivFinsupp_symm_single]
  exact (MvPolynomial.single_eq_monomial _ _)


/-- **Trace of a diagonal element on the degree-`n` piece** (Molien coefficient, diagonal case):
`tr(ζ | Sym^n) = ∑_{|d|=n} ζ^d`. -/
theorem trace_diagAction_piece (ζ : σ → R) (n : ℕ) :
    LinearMap.trace R (piece R σ n)
        ((diagAction ζ).toLinearMap.restrict (diagAction_mem_piece ζ n)) =
      ∑ l ∈ finsuppAntidiag (Finset.univ : Finset σ) n, ∏ i, ζ i ^ l i := by
  haveI : Fintype (T σ n) := by
    rw [T_eq_antidiag]; infer_instance
  have hdiag : ∀ j : T σ n, (diagAction ζ).toLinearMap.restrict (diagAction_mem_piece ζ n)
      (pieceBasis (R := R) n j) = (∏ i, ζ i ^ j.1 i) • pieceBasis (R := R) n j := by
    intro j
    apply Subtype.ext
    simp only [LinearMap.restrict_coe_apply, AlgHom.toLinearMap_apply, Submodule.coe_smul]
    rw [pieceBasis_coe, diagAction_monomial]
  -- basis-free: the diagonal map is `∑ c_j • (coord_j ⊗ b_j)`, and the trace of `φ ⊗ m` is `φ m`
  have hf : (diagAction ζ).toLinearMap.restrict (diagAction_mem_piece ζ n) =
      ∑ j : T σ n, (∏ i, ζ i ^ j.1 i) •
        dualTensorHom R (piece R σ n) (piece R σ n)
          ((pieceBasis (R := R) n).coord j ⊗ₜ pieceBasis (R := R) n j) := by
    refine (pieceBasis (R := R) n).ext fun k => ?_
    rw [hdiag k, LinearMap.coeFn_sum, Finset.sum_apply]
    simp only [LinearMap.smul_apply, dualTensorHom_apply, Module.Basis.coord_apply,
      Module.Basis.repr_self, Finsupp.single_apply, ite_smul, one_smul, zero_smul, smul_ite,
      smul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  have htr : ∀ j : T σ n, LinearMap.trace R (piece R σ n)
      (dualTensorHom R (piece R σ n) (piece R σ n)
        ((pieceBasis (R := R) n).coord j ⊗ₜ pieceBasis (R := R) n j)) = 1 := by
    intro j
    rw [← LinearMap.comp_apply, LinearMap.trace_eq_contract_of_basis (pieceBasis (R := R) n),
      contractLeft_apply, Module.Basis.coord_apply, Module.Basis.repr_self,
      Finsupp.single_eq_same]
  rw [hf, map_sum]
  simp only [map_smul, htr, smul_eq_mul, mul_one]
  rw [← Finset.sum_coe_sort (finsuppAntidiag (Finset.univ : Finset σ) n)]
  exact Fintype.sum_equiv (Equiv.setCongr (T_eq_antidiag n)) _ _ (fun _ => rfl)

end MolienDiagonal
