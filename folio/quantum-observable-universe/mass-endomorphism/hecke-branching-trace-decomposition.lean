import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Kronecker
import HeckeTemperleyLieb.HoefsmitBranchingOneStrand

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
  rw [Matrix.trace_mul_cycle, hcomm, Matrix.trace_mul_comm, trace_mul_blockDiagonal']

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

/-- **The branching hypotheses discharged for a one-strand second factor.** For the Hoefsmit
seminormal module of `λ` at a generic parameter and the inclusion `H_{|λ|-1}(q) ⊗ H_1(q) ↪
H_{|λ|}(q)`, `h₁` and `h₂` hold in the branched basis indexed by the corners `c` of `λ`
(`QOU.SchurWeyl.HoefsmitBranching`), so for `y` on the first `|λ| − 1` strands, a scalar `r`
(the one-strand Hecke algebra) and every interface operator `M_I`:
`tr(ρ_λ(ι y) M_I r) = Σ_c tr(A_c(I) · (ρ_{λ∖c}(y) ⊗ r))`, and `tr M_I = Σ_c tr A_c(I)`. -/
theorem hecke_branching_trace_decomposition_one_strand {K : Type*} [CommRing K]
    {μ : YoungDiagram} {q : K} (qi : K) (hqi : q * qi = 1)
    (hq2 : QOU.SchurWeyl.GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : QOU.SchurWeyl.Hecke K q qi m) (r : K)
    (M_I : Matrix (Σ c : QOU.SchurWeyl.HoefsmitBranching.Corner μ,
        QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.eraseCorner μ c.1 c.2) × Unit)
      (Σ c : QOU.SchurWeyl.HoefsmitBranching.Corner μ,
        QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.eraseCorner μ c.1 c.2) × Unit) K) :
    let e := QOU.SchurWeyl.HoefsmitBranching.branchedBasis (μ := μ) (by omega)
    let ρ := fun c : QOU.SchurWeyl.HoefsmitBranching.Corner μ =>
      QOU.SchurWeyl.SeminormalRep.seminormalRepOf q qi hqi hq2 m
        (QOU.SchurWeyl.SeminormalRep.card_eraseCorner_of_card c.1 c.2 hN) y
    (((QOU.SchurWeyl.SeminormalRep.seminormalRepOf q qi hqi hq2 (m + 1) hN
          (QOU.SchurWeyl.HeckeInclusion.heckeIncl K q qi m y)).submatrix e.symm e.symm)
        * M_I * ((r • 1 : Matrix (QOU.Mathlib.StandardYoungTableau μ)
          (QOU.Mathlib.StandardYoungTableau μ) K).submatrix e.symm e.symm)).trace
      = ∑ c, (blockDiag' M_I c * (ρ c ⊗ₖ (r • 1 : Matrix Unit Unit K))).trace ∧
      M_I.trace = ∑ c, (blockDiag' M_I c).trace :=
  hecke_branching_trace_decomposition _ (fun _ => (r • 1 : Matrix Unit Unit K)) _ M_I _
    (QOU.SchurWeyl.HoefsmitBranching.seminormal_heckeIncl_branched qi hqi hq2 hN y)
    (QOU.SchurWeyl.HoefsmitBranching.scalar_branched _ r)

end BranchingDerived

end QOU.MassEndomorphism
