/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.SeminormalCornerTrace

/-!
# Branching of seminormal characters

G3.4c (bean `qou-gl343`), identification step D, seminormal half.

For `|λ| = m + 2` and `y ∈ H_{m+1}(q)`,

`χ^λ(ι y) = Σ_{c corner of λ} χ^{λ ∖ c}(y)`  (`trace_seminormalRep_heckeIncl`).

The proof splits `SYT λ` by the cell holding the top entry (`branchEquiv`) and reads each block
off `compress_seminormalRep_heckeIncl`.  It is the same decomposition
`trace_heckeIncl_mul_lastGen_corner` uses, without the last generator.

## Base ring (§7c)

Any commutative ring, `q · qi = 1` and `GenericUnits q` (inherited from `seminormalRepOf`).
-/

namespace QOU.SchurWeyl

variable {K : Type*} [CommRing K]
namespace SeminormalRep

open QOU.Mathlib QOU.SchurWeyl.TableauCells QOU.SchurWeyl.HeckeInclusion

variable {μ : YoungDiagram}

/-- **The End form has the matrix form's character**: the trace of `seminormalRepEndOf x` on
`SYT μ → K` is the trace of the entry table `seminormalRepOf x`. -/
theorem trace_seminormalRepEnd {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1)
    (x : Hecke K q qi n) :
    LinearMap.trace K (StandardYoungTableau μ → K) (seminormalRepEndOf q qi hqi hq2 n hN x)
      = (seminormalRepOf q qi hqi hq2 n hN x).trace := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K (StandardYoungTableau μ)),
    LinearMap.toMatrix_eq_toMatrix']
  congr 1
  exact LinearMap.toMatrixAlgEquiv'.apply_symm_apply (seminormalRepOf q qi hqi hq2 n hN x)

/-- The matrix form of the branching rule, the step the End statement reads off. -/
private theorem trace_seminormalRep_heckeIncl_entries {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : Hecke K q qi m) :
    (seminormalRepOf q qi hqi hq2 (m + 1) hN (heckeIncl K q qi m y)).trace
      = ∑ c : {c : ℕ × ℕ // IsCornerCell μ c},
          (seminormalRepOf q qi hqi hq2 m (card_eraseCorner_of_card c.1 c.2 hN) y).trace := by
  have hμ : 0 < μ.cells.card := by omega
  rw [Matrix.trace, ← Equiv.sum_comp (branchEquiv (μ := μ) hμ), Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Matrix.trace]
  refine Finset.sum_congr rfl fun S _ => ?_
  have hcomp := compress_seminormalRepOf_heckeIncl qi hqi hq2 m hN c.1 c.2
    (card_eraseCorner_of_card c.1 c.2 hN) y
  exact congrArg (fun M => M S S) hcomp


/-- **Branching of seminormal characters**, over `Module.End`:
`χ^λ(ι y) = Σ_{c corner of λ} χ^{λ ∖ c}(y)`, each character the trace of the seminormal
representation on the tableau space. -/
theorem trace_seminormalRep_heckeIncl {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : Hecke K q qi m) :
    LinearMap.trace K (StandardYoungTableau μ → K)
        (seminormalRepEndOf q qi hqi hq2 (m + 1) hN (heckeIncl K q qi m y))
      = ∑ c : {c : ℕ × ℕ // IsCornerCell μ c},
          LinearMap.trace K (StandardYoungTableau (eraseCorner μ c.1 c.2) → K)
            (seminormalRepEndOf q qi hqi hq2 m (card_eraseCorner_of_card c.1 c.2 hN) y) := by
  simp only [trace_seminormalRepEnd]
  exact trace_seminormalRep_heckeIncl_entries hqi hq2 hN y

/-- **The Markov corner term as one End trace**: the trace of `ρ(ι y · σ_{m+1})` on the
tableau space is the trace of the entry table of `ρ(ι y)` times that of the last generator. -/
theorem trace_seminormalRepEnd_heckeIncl_mul_last {q qi : K} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : Hecke K q qi m) :
    LinearMap.trace K (StandardYoungTableau μ → K)
        (seminormalRepEndOf q qi hqi hq2 (m + 1) hN
          (heckeIncl K q qi m y * Hecke.σ K q qi (m + 1) (Fin.last m)))
      = ((seminormalRepOf q qi hqi hq2 (m + 1) hN (heckeIncl K q qi m y))
          * genMat q (m + 1) (by omega) hN.ge).trace := by
  rw [trace_seminormalRepEnd, map_mul, seminormalRepOf_σ]
  rfl

end SeminormalRep
end QOU.SchurWeyl
