import HeckeTemperleyLieb.SeminormalCornerTrace

/-!
# The Hoefsmit module branches over a one-strand factor

Block `prop:hecke-branching-trace-decomposition` (bean `qou-ihyq`). The block decomposes the
trace of `ρ_λ(β₁ · I · β₂)` for `β₁ ∈ H_n(q)` on the first strands and `β₂ ∈ H_m(q)` on the
last ones, assuming a *branched basis*: a basis indexed by `Σ p, T_μ(p) × T_ν(p)` in which
`ρ_λ(β₁)` is block diagonal with blocks `ρ_μ(β₁) ⊗ 1` and `ρ_λ(β₂)` with blocks `1 ⊗ ρ_ν(β₂)`
(the hypotheses `h₁`, `h₂`).

This file builds the branched basis for the Hoefsmit seminormal module of `λ` when the second
factor has one strand (`m = 1`): the blocks are the removable corners `c` of `λ`, with
`T_μ(c) = SYT(λ ∖ c)` and `T_ν(c)` a point, and the basis is `SYT λ` reordered by the cell holding
the top entry (`branchEquiv`, the Greene–Nijenhuis–Wilf branching bijection). The block's Lean
sibling proves the two hypotheses in it:

* `seminormal_heckeIncl_branched` (`h₁`): the seminormal matrix of `ι y`, for `y` in the Hecke
  algebra of the first `|λ| − 1` strands, is block diagonal with block `ρ_{λ∖c}(y) ⊗ 1` at `c`.
  Off the diagonal it vanishes because `ι y` preserves the cell of the top entry
  (`seminormalRepOf_heckeIncl_mem_blockSubalgebra`); on the block of `c` it is the seminormal
  matrix of `λ ∖ c` (`compress_seminormalRepOf_heckeIncl`).
* `seminormal_scalar_branched` (`h₂`): the one-strand Hecke algebra is the scalars, and a scalar
  `r` acts with blocks `1 ⊗ r`.

Ring-first: over a commutative ring at a generic parameter `q` with inverse `qi`, as the
seminormal representation is (`seminormalRepOf`). Coordinates stay in the block sibling; this
file is the basis change alone.
-/

namespace QOU.SchurWeyl
namespace HoefsmitBranching

open QOU.Mathlib QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.SeminormalRep

variable {μ : YoungDiagram}

/-- The corners of `μ`, the blocks of the branched basis. -/
abbrev Corner (μ : YoungDiagram) : Type := {c : ℕ × ℕ // IsCornerCell μ c}

/-- The branched basis for a one-strand second factor: `SYT μ ≃ Σ_c SYT(μ ∖ c) × point`. -/
noncomputable def branchedBasis (hμ : 0 < μ.cells.card) :
    StandardYoungTableau μ ≃
      Σ c : Corner μ, StandardYoungTableau (eraseCorner μ c.1 c.2) × Unit :=
  (branchEquiv (μ := μ) hμ).symm.trans
    (Equiv.sigmaCongrRight fun _ => (Equiv.prodPUnit _).symm)

theorem branchedBasis_symm_apply (hμ : 0 < μ.cells.card) (c : Corner μ)
    (S : StandardYoungTableau (eraseCorner μ c.1 c.2)) (u : Unit) :
    (branchedBasis hμ).symm ⟨c, S, u⟩ = insertMax c.1 c.2 S := rfl

end HoefsmitBranching
end QOU.SchurWeyl
