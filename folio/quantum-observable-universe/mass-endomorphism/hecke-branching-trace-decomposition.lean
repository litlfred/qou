import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Kronecker
import HeckeTemperleyLieb.HoefsmitBranchingOneStrand
import BraidKnotOctonion.HeckeBranchedMatrix

/-!
# `prop:hecke-branching-trace-decomposition` — Hecke branching trace decomposition

For the inclusion `H_n(q) ⊗ H_m(q) ↪ H_{n+m}(q)`, the character
`χ^λ(β_1 · I · β_2)` of an interface element decomposes as a sum over
`(μ ⊢ n, ν ⊢ m)` of traces of operator-valued matrix coefficients
`A^λ_{μ,ν}(I) ∈ End(V_μ ⊗ V_ν)^{⊕ c^λ_{μν}}`, with multiplicities
given by Littlewood–Richardson coefficients.

The decomposition is proved below over any commutative ring from the branching
rule, which enters as the two blockwise-action hypotheses `h₁`, `h₂`
(cited: Halverson–Ram 1998, Thm. 2.4; bean `qou-ihyq` tracks their Lean
instantiation for the Hoefsmit module at generic `q`).
-/

namespace QOU.MassEndomorphism

open Finset

/-! ## The decomposition derived from the branching rule (generic ring)

The content of the proposition is that the diagonal block of `ρ_λ(β₁ I β₂)` has the trace of `A^λ_{μν}(I) · (ρ_μ(β₁) ⊗ ρ_ν(β₂))`.
`branch_trace_of_branching` derives it, over any commutative ring, from the branching rule
alone:

* the branched basis of `V_λ` is indexed by `Σ p, T_μ(p) × T_ν(p)`, with `p` running over the
  blocks `(μ, ν, copy)` (each `(μ, ν)` repeated `c^λ_{μν}` times);
* in it `ρ_λ(β₁)` is block diagonal with blocks `ρ_μ(β₁) ⊗ 1` and `ρ_λ(β₂)` is block diagonal
  with blocks `1 ⊗ ρ_ν(β₂)` (`H_n ⊗ H_m` acts factorwise on each copy of `V_μ ⊠ V_ν`);
* `A^λ_{μν}(I)` is the diagonal block of `ρ_λ(I)` at `p`.

Cited result (the hypotheses `h₁`, `h₂`): `Res^{H_{n+m}}_{H_n ⊗ H_m} V_λ ≅ ⊕ (V_μ ⊠ V_ν)^{c^λ_{μν}}`
at generic `q` [halverson_ram_1998, (2.3), Thm. 2.4], [geckpfeiffer2000] (Tits deformation).
The proof is cyclicity of the trace and the mixed-product rule for Kronecker products; no other
input. -/

section BranchingDerived

open Matrix
open scoped Kronecker

variable {R : Type*} [CommRing R]

/-- **Trace against a block-diagonal operator.** For any `X` on `Σ p, d p` and block-diagonal
`D = diag(C_p)`, `tr(X D) = Σ_p tr(X_pp C_p)`; only the diagonal blocks of `X` contribute. -/
theorem trace_mul_blockDiagonal' {ι : Type*} [Fintype ι] [DecidableEq ι]
    {d : ι → Type*} [∀ p, Fintype (d p)] [∀ p, DecidableEq (d p)]
    (X : Matrix (Σ p, d p) (Σ p, d p) R) (C : ∀ p, Matrix (d p) (d p) R) :
    (X * blockDiagonal' C).trace = ∑ p, (blockDiag' X p * C p).trace := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_eq_single p]
  · refine Finset.sum_congr rfl fun j _ => ?_
    rw [blockDiagonal'_apply_eq]; rfl
  · intro p' _ hp'
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [blockDiagonal'_apply_ne _ _ _ hp', mul_zero]
  · intro h; exact absurd (Finset.mem_univ p) h

/-- **`prop:hecke-branching-trace-decomposition`, derived from the branching rule.**
Let the branched basis of `V_λ` be indexed by `Σ p, Tμ p × Tν p`.  If `ρ_λ(β₁)` and
`ρ_λ(β₂)` are block diagonal there with blocks `ρ_μ(β₁) ⊗ 1` and `1 ⊗ ρ_ν(β₂)` (the branching
rule, cited), then for every interface operator `M_I = ρ_λ(I)`,

    tr ρ_λ(β₁ I β₂) = tr(M₁ M_I M₂) = Σ_p tr(A_p(I) · (ρ_μ(β₁) ⊗ ρ_ν(β₂))),

with `A_p(I)` the diagonal block of `M_I` at `p`. -/
theorem branch_trace_of_branching {ι : Type*} [Fintype ι] [DecidableEq ι]
    {Tμ Tν : ι → Type*} [∀ p, Fintype (Tμ p)] [∀ p, DecidableEq (Tμ p)]
    [∀ p, Fintype (Tν p)] [∀ p, DecidableEq (Tν p)]
    (ρμ : ∀ p, Matrix (Tμ p) (Tμ p) R) (ρν : ∀ p, Matrix (Tν p) (Tν p) R)
    (M₁ M_I M₂ : Matrix (Σ p, Tμ p × Tν p) (Σ p, Tμ p × Tν p) R)
    (h₁ : M₁ = blockDiagonal' fun p => ρμ p ⊗ₖ (1 : Matrix (Tν p) (Tν p) R))
    (h₂ : M₂ = blockDiagonal' fun p => (1 : Matrix (Tμ p) (Tμ p) R) ⊗ₖ ρν p) :
    (M₁ * M_I * M₂).trace = ∑ p, (blockDiag' M_I p * (ρμ p ⊗ₖ ρν p)).trace := by
  have hcomm : M₂ * M₁ = blockDiagonal' fun p => ρμ p ⊗ₖ ρν p := by
    rw [h₁, h₂, ← blockDiagonal'_mul]
    congr 1
    funext p
    rw [← mul_kronecker_mul, one_mul, mul_one]
  rw [trace_mul_cycle, hcomm, trace_mul_comm, trace_mul_blockDiagonal']

/-- **`prop:hecke-branching-trace-decomposition`, bundled.** Under the branching hypotheses
`h₁`, `h₂` (in the branched basis `ρ_λ(β₁)` has blocks `ρ_μ(β₁) ⊗ 1` and `ρ_λ(β₂)` has blocks
`1 ⊗ ρ_ν(β₂)`), for every interface operator `M_I = ρ_λ(I)`:

1. `tr(M₁ M_I M₂) = Σ_p tr(A_p(I) · (ρ_μ(β₁) ⊗ ρ_ν(β₂)))`, with `A_p(I)` the diagonal block of
   `M_I` at `p`;
2. (the corollary, `β₁ = β₂ = 1`) `tr M_I = Σ_p tr A_p(I)`. -/
theorem hecke_branching_trace_decomposition {ι : Type*} [Fintype ι] [DecidableEq ι]
    {Tμ Tν : ι → Type*} [∀ p, Fintype (Tμ p)] [∀ p, DecidableEq (Tμ p)]
    [∀ p, Fintype (Tν p)] [∀ p, DecidableEq (Tν p)]
    (ρμ : ∀ p, Matrix (Tμ p) (Tμ p) R) (ρν : ∀ p, Matrix (Tν p) (Tν p) R)
    (M₁ M_I M₂ : Matrix (Σ p, Tμ p × Tν p) (Σ p, Tμ p × Tν p) R)
    (h₁ : M₁ = blockDiagonal' fun p => ρμ p ⊗ₖ (1 : Matrix (Tν p) (Tν p) R))
    (h₂ : M₂ = blockDiagonal' fun p => (1 : Matrix (Tμ p) (Tμ p) R) ⊗ₖ ρν p) :
    (M₁ * M_I * M₂).trace = ∑ p, (blockDiag' M_I p * (ρμ p ⊗ₖ ρν p)).trace ∧
      M_I.trace = ∑ p, (blockDiag' M_I p).trace := by
  refine ⟨branch_trace_of_branching ρμ ρν M₁ M_I M₂ h₁ h₂, ?_⟩
  have h := trace_mul_blockDiagonal' M_I (fun p => (1 : Matrix (Tμ p × Tν p) (Tμ p × Tν p) R))
  have h1 : (blockDiagonal' fun p => (1 : Matrix (Tμ p × Tν p) (Tμ p × Tν p) R)) = 1 :=
    blockDiagonal'_one
  simpa only [h1, mul_one] using h

/-! ## The branched basis for a one-strand second factor

For the Hoefsmit seminormal module of `λ` at a generic parameter and the inclusion
`H_{|λ|-1}(q) ⊗ H_1(q) ↪ H_{|λ|}(q)`, both hypotheses hold in the branched basis indexed by the
corners `c` of `λ` (`QOU.SchurWeyl.HoefsmitBranching.branchedBasis`). -/

section OneStrand

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeInclusion
  QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HoefsmitBranching

variable {K : Type*} [CommRing K] {μ : YoungDiagram}

/-- **`h₁` for the Hoefsmit module, one-strand second factor.** In the branched basis the
seminormal matrix of `ι y` is block diagonal, with block `ρ_{λ∖c}(y) ⊗ 1` at the corner `c`:
off the diagonal it vanishes because `ι y` preserves the cell of the top entry, and on the block
of `c` it is the seminormal matrix of `λ ∖ c`. -/
theorem seminormal_heckeIncl_branched {q : K} (qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : Hecke K q qi m) :
    (seminormalRepOf q qi hqi hq2 (m + 1) hN (heckeIncl K q qi m y)).submatrix
        (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm
      = blockDiagonal' fun c : Corner μ =>
          seminormalRepOf q qi hqi hq2 m (card_eraseCorner_of_card c.1 c.2 hN) y ⊗ₖ 1 := by
  have hblock := seminormalRepOf_heckeIncl_mem_blockSubalgebra (μ := μ) qi hqi hq2 m hN y
  ext ⟨c, S, u⟩ ⟨c', S', u'⟩
  rw [submatrix_apply, branchedBasis_symm_apply, branchedBasis_symm_apply]
  by_cases hcc : c = c'
  · subst hcc
    rw [blockDiagonal'_apply_eq, kronecker_apply, one_apply_eq, mul_one]
    have hcomp := compress_seminormalRepOf_heckeIncl qi hqi hq2 m hN c.1 c.2
      (card_eraseCorner_of_card c.1 c.2 hN) y
    exact congrArg (fun M => M S S') hcomp
  · rw [blockDiagonal'_apply_ne _ _ _ hcc]
    apply hblock
    rw [← hN, cellOf_insertMax_top, cellOf_insertMax_top]
    exact fun h => hcc (Subtype.ext h)

/-- **`h₂` for a one-strand second factor.** The one-strand Hecke algebra is the scalars; in the
branched basis the seminormal matrix of a scalar `r` is block diagonal with blocks `1 ⊗ r`. -/
theorem seminormal_scalar_branched {q : K} (qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2) (r : K) :
    (seminormalRepOf q qi hqi hq2 (m + 1) hN (algebraMap K _ r)).submatrix
        (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm
      = blockDiagonal' fun c : Corner μ =>
          (1 : Matrix (StandardYoungTableau (eraseCorner μ c.1 c.2))
            (StandardYoungTableau (eraseCorner μ c.1 c.2)) K) ⊗ₖ of fun (_ _ : Unit) => r := by
  rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]
  ext ⟨c, S, u⟩ ⟨c', S', u'⟩
  rw [submatrix_apply]
  by_cases hcc : c = c'
  · subst hcc
    rw [blockDiagonal'_apply_eq, kronecker_apply, of_apply]
    by_cases hSS : S = S'
    · subst hSS
      simp
    · have hne : (branchedBasis (μ := μ) (by omega)).symm ⟨c, S, u⟩
          ≠ (branchedBasis (μ := μ) (by omega)).symm ⟨c, S', u'⟩ := by
        intro h
        have := (branchedBasis (μ := μ) (by omega)).symm.injective h
        simp only [Sigma.mk.inj_iff, heq_eq_eq, Prod.mk.injEq, true_and] at this
        exact hSS this.1
      simp [one_apply_ne hne, one_apply_ne hSS]
  · rw [blockDiagonal'_apply_ne _ _ _ hcc]
    have hne : (branchedBasis (μ := μ) (by omega)).symm ⟨c, S, u⟩
        ≠ (branchedBasis (μ := μ) (by omega)).symm ⟨c', S', u'⟩ := by
      intro h
      have := (branchedBasis (μ := μ) (by omega)).symm.injective h
      simp only [Sigma.mk.inj_iff] at this
      exact hcc this.1
    simp [one_apply_ne hne]

/-- **`prop:hecke-branching-trace-decomposition` for a one-strand second factor, unconditional.**
For `y` on the first `|λ| − 1` strands, a scalar `r` (the one-strand Hecke algebra) and every
interface element `I`, with `A_c(I)` the diagonal block of `ρ_λ(I)` at the corner `c` in the
branched basis:
`tr ρ_λ(ι y) ρ_λ(I) ρ_λ(r) = Σ_c tr(A_c(I) · (ρ_{λ∖c}(y) ⊗ r))`, and `χ^λ(I) = Σ_c tr A_c(I)`. -/
theorem hecke_branching_trace_decomposition_one_strand {q : K} (qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : Hecke K q qi m) (r : K) (I : Hecke K q qi (m + 1)) :
    ((seminormalRepOf q qi hqi hq2 (m + 1) hN (heckeIncl K q qi m y)).submatrix
          (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm
        * (seminormalRepOf q qi hqi hq2 (m + 1) hN I).submatrix
          (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm
        * (seminormalRepOf q qi hqi hq2 (m + 1) hN (algebraMap K _ r)).submatrix
          (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm).trace
      = ∑ c : Corner μ, (blockDiag' ((seminormalRepOf q qi hqi hq2 (m + 1) hN I).submatrix
            (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm) c
          * (seminormalRepOf q qi hqi hq2 m (card_eraseCorner_of_card c.1 c.2 hN) y
            ⊗ₖ of fun (_ _ : Unit) => r)).trace ∧
      ((seminormalRepOf q qi hqi hq2 (m + 1) hN I).submatrix
          (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm).trace
        = ∑ c : Corner μ, (blockDiag' ((seminormalRepOf q qi hqi hq2 (m + 1) hN I).submatrix
            (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm) c).trace :=
  hecke_branching_trace_decomposition _ (fun _ => of fun (_ _ : Unit) => r) _ _ _
    (seminormal_heckeIncl_branched qi hqi hq2 hN y) (seminormal_scalar_branched qi hqi hq2 hN r)

end OneStrand

/-! ## The branched basis for every split of the strands

For a second factor with any number of strands, both hypotheses hold in the branched
coordinates of `QOU.SchurWeyl.HeckeBranched.branchedCoord`: there the left block acts by
`ρ_μ(x) ⊗ 1` and the right block by `1 ⊗ ρ_{μ'}(y)`, with each pair `(μ, μ')` repeated
`c^ν_{μμ'}` times (`HeckeBranched.finrank_M_eq_lrCoeff`). This is Halverson–Ram's
Theorem 2.4 for every split; over any field, `q ≠ 0` not a root of unity. -/

section General

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.HeckeBranched QOU.SchurWeyl.HeckeParabolic
open QOU.SchurWeyl.SeminormalRep (seminormalRep)

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
  (m m' : ℕ) (nu : Nat.Partition (m + 1 + m' + 1))

/-- An operator on `V_ν` read in the branched coordinates. -/
noncomputable def branchedMatrix (X : Module.End K (StandardYoungTableau (partitionShape nu) → K)) :
    Matrix (Σ p : Block q hq hq2 m m' nu, TL q hq hq2 m m' nu p × TR q hq hq2 m m' nu p)
      (Σ p : Block q hq hq2 m m' nu, TL q hq hq2 m m' nu p × TR q hq hq2 m m' nu p) K :=
  LinearMap.toMatrix' ((branchedCoord q hq hq2 m m' nu).symm.toLinearMap ∘ₗ X
    ∘ₗ (branchedCoord q hq hq2 m m' nu).toLinearMap)

/-- **`prop:hecke-branching-trace-decomposition` for every split of the strands,
unconditional.** For `x` on the first `m + 1` strands, `y` on the last `m' + 1` and every
interface element `I` of `H_{M+1}(q)`, with `A_p(I)` the diagonal block of `ρ_ν(I)` at the
block `p = (μ, μ', k)`, `k < c^ν_{μμ'}`:

1. `tr ρ_ν(x · I · y) = Σ_p tr(A_p(I) · (ρ_μ(x) ⊗ ρ_{μ'}(y)))`;
2. `χ^ν(I) = Σ_p tr A_p(I)`. -/
theorem hecke_branching_trace_decomposition_general (x : Hecke K q q⁻¹ m)
    (y : Hecke K q q⁻¹ m') (I : Hecke K q q⁻¹ (m + 1 + m')) :
    LinearMap.trace K _ (rhoEnd q hq hq2 m m' nu
        (blockIncl q q⁻¹ 0 (by omega) x * I
          * blockIncl q q⁻¹ (m + 1) (by omega) y))
      = ∑ p, (Matrix.blockDiag' (branchedMatrix q hq hq2 m m' nu (rhoEnd q hq hq2 m m' nu I)) p
          * (seminormalRep q hq hq2 m (partitionShape_card_succ p.1.1) x
            ⊗ₖ seminormalRep q hq hq2 m' (partitionShape_card_succ p.1.2) y)).trace ∧
    LinearMap.trace K _ (rhoEnd q hq hq2 m m' nu I)
      = ∑ p, (Matrix.blockDiag'
          (branchedMatrix q hq hq2 m m' nu (rhoEnd q hq hq2 m m' nu I)) p).trace := by
  set Φ := branchedCoord q hq hq2 m m' nu
  have htr : ∀ X : Module.End K (StandardYoungTableau (partitionShape nu) → K),
      LinearMap.trace K _ X = (branchedMatrix q hq hq2 m m' nu X).trace := by
    intro X
    have hc : ((Φ.symm : _ →ₗ[K] _) ∘ₗ X ∘ₗ (Φ : _ →ₗ[K] _)) = Φ.symm.conj X := by
      rw [LinearEquiv.conj_apply, LinearEquiv.symm_symm]; rfl
    simp only [branchedMatrix]
    rw [← LinearMap.toMatrix_eq_toMatrix', ← LinearMap.trace_eq_matrix_trace, hc,
      LinearMap.trace_conj']
  have hmul : ∀ X Y : Module.End K (StandardYoungTableau (partitionShape nu) → K),
      branchedMatrix q hq hq2 m m' nu (X * Y)
        = branchedMatrix q hq hq2 m m' nu X * branchedMatrix q hq hq2 m m' nu Y := by
    intro X Y
    simp only [branchedMatrix]
    rw [← LinearMap.toMatrix'_mul]
    congr 1
    refine LinearMap.ext fun v => ?_
    simp [Module.End.mul_apply]
  obtain ⟨h1, h2⟩ := hecke_branching_trace_decomposition
    (fun p : Block q hq hq2 m m' nu => seminormalRep q hq hq2 m (partitionShape_card_succ p.1.1) x)
    (fun p => seminormalRep q hq hq2 m' (partitionShape_card_succ p.1.2) y)
    (branchedMatrix q hq hq2 m m' nu (leftRep q hq hq2 m m' nu x))
    (branchedMatrix q hq hq2 m m' nu (rhoEnd q hq hq2 m m' nu I))
    (branchedMatrix q hq hq2 m m' nu (rightRep q hq hq2 m m' nu y))
    (toMatrix_left q hq hq2 m m' nu x) (toMatrix_right q hq hq2 m m' nu y)
  refine ⟨?_, by rw [htr]; exact h2⟩
  rw [htr, map_mul, map_mul, hmul, hmul]
  exact h1

end General

end BranchingDerived

end QOU.MassEndomorphism
