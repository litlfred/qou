import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
# `prop:hecke-branching-trace-decomposition` — Hecke branching trace decomposition

For the inclusion `H_n(q) ⊗ H_m(q) ↪ H_{n+m}(q)`, the character
`χ^λ(β_1 · I · β_2)` of an interface element decomposes as a sum over
`(μ ⊢ n, ν ⊢ m)` of traces of operator-valued matrix coefficients
`A^λ_{μ,ν}(I) ∈ End(V_μ ⊗ V_ν)^{⊕ c^λ_{μν}}`, with multiplicities
given by Littlewood–Richardson coefficients.

Provable from Wenzl 1988 (semisimplicity of `H_n(q)` in the
Wenzl-positivity regime `q^{1/2} + q^{-1/2} > 2`) + the standard
branching rule for the Iwahori–Hecke inclusion (Halverson–Ram 1998,
Hoefsmit 1974). The substrate parameter `q_0 ≈ 1.11` is comfortably
inside the regime.

Mathlib does not yet carry the Hoefsmit seminormal basis or the
Hecke-algebra branching infrastructure, so the formalization is
class-axiomatised per AGENTS.md §3b.

## Re-encoded 2026-09-04 (bean `qou-tmmt`) — §3b-cond item 5

This module's own docstring used to argue that it satisfied §3b-cond, in these
words: *"the class carries the genuine hypothesis (the decomposition equation),
and the downstream restatement derives it — it is **not** a `: True`
placeholder."* The second clause is right and the first is the defect. Item 5
does not ask that the class field be non-trivial; it asks that the class
axiomatise the **hypotheses** and the theorem **derive** the claim. A class
whose field is the block's conclusion, consumed by `exact h.decomposition …`,
is a self-assuming projection however substantive that field looks.

What was missing is that **the trace identity is not an independent
assumption** — it follows from the branching itself. The branching rule says
`V_λ ↓ (H_n ⊗ H_m) ≅ ⊕_{(μ,ν)} (V_μ ⊗ V_ν)^{⊕ c^λ_{μν}}`, so `ρ_λ(β₁ · I · β₂)`
has a matrix in a basis indexed by pairs *(block, position within block)*.
Summing a diagonal over such an index set is summing over blocks and then
within each block. That is `Fintype.sum_sigma`, and it needs no hypothesis
about the operator at all — not even block-diagonality, since a trace reads
only the diagonal.

So the class now carries the branching data and the two identifications that
say what `interfaceTrace` and `blockTrace` *are* in that basis, and
`branch_trace` derives the decomposition. The physical content is unchanged and
the conditional status is unchanged; what changed is that the sum rule is now
proved rather than assumed alongside the thing it follows from.
-/

namespace QOU.MassEndomorphism

open Finset

/-- Abstract carrier data for the Hecke branching trace decomposition at
    parameter `q`.

    Because Mathlib lacks the Hoefsmit seminormal basis and the
    Hecke-character infrastructure, the branched representation is modelled
    abstractly:

    * `blockIndex lam` is the finite index set of `(μ ⊢ n, ν ⊢ m)` pairs
      contributing to `λ`, carrying the Littlewood–Richardson multiplicities
      `c^λ_{μν}` (a pair occurring with multiplicity `c` appears `c` times);
    * `blockDim lam p` is `dim (V_μ ⊗ V_ν)` for that block;
    * `branchedMatrix lam I β₁ β₂` is the matrix of `ρ_λ(β₁ · I · β₂)` in the
      branched basis, indexed by `(block, position within block)`;
    * `interfaceTrace` and `blockTrace` are the named scalars of the
      proposition, tied to that matrix by `interfaceTrace_eq` / `blockTrace_eq`.

    The conjectural content is the branching itself — that such a basis exists
    and that the named scalars are read off it. The **sum rule is not a field**:
    it is derived in `branch_trace`. -/
class HeckeBranchingTraceDecomposition (q : ℝ)
    (Λ Elt : Type*) where
  /-- The finite set of `(μ ⊢ n, ν ⊢ m)` block indices feeding `λ`,
      with Littlewood–Richardson multiplicities. -/
  blockIndex : Λ → Type*
  /-- Each block index set is finite (finitely many partitions). Declared as an
      instance binder so the sigma-indexed matrix type below elaborates. -/
  [blockFintype : ∀ lam : Λ, Fintype (blockIndex lam)]
  /-- `dim (V_μ ⊗ V_ν)` for the block `p`. -/
  blockDim : (lam : Λ) → blockIndex lam → ℕ
  /-- **H1 — the branching.** The matrix of `ρ_λ(β₁ · I · β₂)` in a basis
      indexed by `(block, position within block)`. Its existence *is* the
      branching rule; nothing here derives it. -/
  branchedMatrix : (lam : Λ) → Elt → Elt → Elt →
    Matrix (Σ p : blockIndex lam, Fin (blockDim lam p))
      (Σ p : blockIndex lam, Fin (blockDim lam p)) ℝ
  /-- Left-hand side: `tr_{V_λ}(ρ_λ(β₁ · I · β₂))`. -/
  interfaceTrace : Λ → Elt → Elt → Elt → ℝ
  /-- Per-block summand `tr_{V_μ⊗V_ν}(A^λ_{μ,ν}(I)·(ρ_μ(β₁)⊗ρ_ν(β₂)))`. -/
  blockTrace : (lam : Λ) → Elt → Elt → Elt → blockIndex lam → ℝ
  /-- **H2 — the interface trace is that matrix's trace.** Trace is
      basis-independent, so this identifies the named scalar with the branched
      picture. -/
  interfaceTrace_eq : ∀ (lam : Λ) (I beta1 beta2 : Elt),
    interfaceTrace lam I beta1 beta2 =
      Matrix.trace (branchedMatrix lam I beta1 beta2)
  /-- **H3 — the block trace is the diagonal sum over that block.** -/
  blockTrace_eq : ∀ (lam : Λ) (I beta1 beta2 : Elt) (p : blockIndex lam),
    blockTrace lam I beta1 beta2 p =
      ∑ i : Fin (blockDim lam p),
        branchedMatrix lam I beta1 beta2 ⟨p, i⟩ ⟨p, i⟩

attribute [instance] HeckeBranchingTraceDecomposition.blockFintype

/-- **Branching trace decomposition** (`prop:hecke-branching-trace-decomposition`),
    conditional on the class per §3b-cond.  For any `λ` and any interface
    element `I` with braid factors `β₁, β₂`, the interface trace decomposes
    as the sum of the operator-valued block traces over `(μ ⊢ n, ν ⊢ m)`.

    **Derived, not assumed.** The proof is: rewrite both sides into the branched
    basis by H2 and H3, then split a sum over `Σ p, Fin (blockDim p)` into a sum
    over blocks of sums within blocks. No hypothesis about the operator is used
    — a trace reads only the diagonal, so block-diagonality is not needed
    either. -/
theorem branch_trace {q : ℝ} {Λ Elt : Type*}
    [h : HeckeBranchingTraceDecomposition q Λ Elt]
    (lam : Λ) (I beta1 beta2 : Elt) :
    h.interfaceTrace lam I beta1 beta2 =
      ∑ p : h.blockIndex lam, h.blockTrace lam I beta1 beta2 p := by
  -- Ref: [wenzl1988] semisimplicity of H_n(q) in the Wenzl-positivity regime
  -- Ref: [ram1991] Ram's Frobenius character formula for Hecke algebras
  --   (the explicit Murnaghan–Nakayama-type rule for tr A^λ_{μν})
  -- Ref: [hoefsmit1974] Hoefsmit seminormal basis
  rw [h.interfaceTrace_eq lam I beta1 beta2]
  simp only [h.blockTrace_eq lam I beta1 beta2, Matrix.trace, Matrix.diag]
  exact Fintype.sum_sigma _

/-- **Corollary (the case used downstream).** Taking `β₁ = β₂ = Iid`
    (the algebra identity) recovers the scalar form
    `χ^λ(I) = Σ_{μ,ν} tr A^λ_{μ,ν}(I)` consumed by the operator-valued
    Frobenius budget (`rem:operator-valued-magnitude-budget`). -/
theorem branch_trace_character {q : ℝ} {Λ Elt : Type*}
    [h : HeckeBranchingTraceDecomposition q Λ Elt]
    (lam : Λ) (Iid I : Elt) :
    h.interfaceTrace lam I Iid Iid =
      ∑ p : h.blockIndex lam, h.blockTrace lam I Iid Iid p :=
  branch_trace lam I Iid Iid

/-! ## The decomposition derived from the branching rule (generic ring)

The class above takes `blockTrace` to *be* the diagonal-block sum of the branched matrix, so
`branch_trace` is a reindexing of a sum.  The content of the proposition is the step after
that: the diagonal block of `ρ_λ(β₁ I β₂)` has the trace of `A^λ_{μν}(I) · (ρ_μ(β₁) ⊗ ρ_ν(β₂))`.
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

end BranchingDerived

end QOU.MassEndomorphism
