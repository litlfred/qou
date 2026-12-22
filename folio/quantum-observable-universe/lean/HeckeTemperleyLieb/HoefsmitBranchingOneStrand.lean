import HeckeTemperleyLieb.SeminormalCornerTrace
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
# The Hoefsmit module branches over a one-strand factor

Block `prop:hecke-branching-trace-decomposition` (bean `qou-ihyq`). The block decomposes the
trace of `ρ_λ(β₁ · I · β₂)` for `β₁ ∈ H_n(q)` on the first strands and `β₂ ∈ H_m(q)` on the
last ones, assuming a *branched basis*: a basis indexed by `Σ p, T_μ(p) × T_ν(p)` in which
`ρ_λ(β₁)` is block diagonal with blocks `ρ_μ(β₁) ⊗ 1` and `ρ_λ(β₂)` with blocks `1 ⊗ ρ_ν(β₂)`
(the hypotheses `h₁`, `h₂`).

Here those hypotheses are proved for the Hoefsmit seminormal module of `λ` when the second factor
has one strand (`m = 1`). The blocks are the removable corners `c` of `λ`, with
`T_μ(c) = SYT(λ ∖ c)` and `T_ν(c)` a point: reorder `SYT λ` by the cell holding the top entry
(`branchEquiv`, the Greene–Nijenhuis–Wilf branching bijection), and then

* `seminormal_heckeIncl_branched` (`h₁`): the seminormal matrix of `ι y`, for `y` in the Hecke
  algebra of the first `|λ| − 1` strands, is block diagonal with block `ρ_{λ∖c}(y) ⊗ 1` at `c`.
  Off the diagonal it vanishes because `ι y` preserves the cell of the top entry
  (`seminormalRepOf_heckeIncl_mem_blockSubalgebra`); on the block of `c` it is the seminormal
  matrix of `λ ∖ c` (`compress_seminormalRepOf_heckeIncl`).
* `scalar_branched` (`h₂`): the one-strand Hecke algebra is the scalars, and a scalar `r` acts
  with blocks `1 ⊗ r`.

Ring-first: over a commutative ring at a generic parameter `q` with inverse `qi`, as the
seminormal representation is (`seminormalRepOf`).
-/

namespace QOU.SchurWeyl
namespace HoefsmitBranching

open QOU.Mathlib QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.SeminormalRep
open Matrix
open scoped Kronecker

variable {K : Type*} [CommRing K] {μ : YoungDiagram}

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

/-- **`h₁` for the Hoefsmit module, one-strand second factor.** In the branched basis the
seminormal matrix of `ι y` is block diagonal, with block `ρ_{λ∖c}(y) ⊗ 1` at the corner `c`. -/
theorem seminormal_heckeIncl_branched {q : K} (qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : Hecke K q qi m) :
    (seminormalRepOf q qi hqi hq2 (m + 1) hN (heckeIncl K q qi m y)).submatrix
        (branchedBasis (μ := μ) (by omega)).symm (branchedBasis (μ := μ) (by omega)).symm
      = blockDiagonal' fun c : Corner μ =>
          seminormalRepOf q qi hqi hq2 m (card_eraseCorner_of_card c.1 c.2 hN) y
            ⊗ₖ (1 : Matrix Unit Unit K) := by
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
branched basis a scalar `r` is block diagonal with blocks `1 ⊗ r`. -/
theorem scalar_branched (hμ : 0 < μ.cells.card) (r : K) :
    ((r • 1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) K)).submatrix
        (branchedBasis (μ := μ) hμ).symm (branchedBasis (μ := μ) hμ).symm
      = blockDiagonal' fun c : Corner μ =>
          (1 : Matrix (StandardYoungTableau (eraseCorner μ c.1 c.2))
            (StandardYoungTableau (eraseCorner μ c.1 c.2)) K) ⊗ₖ (r • 1 : Matrix Unit Unit K) := by
  ext ⟨c, S, u⟩ ⟨c', S', u'⟩
  rw [submatrix_apply]
  by_cases hcc : c = c'
  · subst hcc
    rw [blockDiagonal'_apply_eq, kronecker_apply]
    by_cases hSS : S = S'
    · subst hSS
      simp
    · have hne : (branchedBasis (μ := μ) hμ).symm ⟨c, S, u⟩
          ≠ (branchedBasis (μ := μ) hμ).symm ⟨c, S', u'⟩ := by
        intro h
        have := (branchedBasis (μ := μ) hμ).symm.injective h
        simp only [Sigma.mk.inj_iff, heq_eq_eq, Prod.mk.injEq, true_and] at this
        exact hSS this.1
      simp [one_apply_ne hne, one_apply_ne hSS]
  · rw [blockDiagonal'_apply_ne _ _ _ hcc]
    have hne : (branchedBasis (μ := μ) hμ).symm ⟨c, S, u⟩
        ≠ (branchedBasis (μ := μ) hμ).symm ⟨c', S', u'⟩ := by
      intro h
      have := (branchedBasis (μ := μ) hμ).symm.injective h
      simp only [Sigma.mk.inj_iff] at this
      exact hcc this.1
    simp [one_apply_ne hne]

end HoefsmitBranching
end QOU.SchurWeyl
