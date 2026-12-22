import BraidKnotOctonion.MarkovTraceInstance
import HeckeTemperleyLieb.SeminormalCharBranching
import BraidKnotOctonion.SkewBranchingSum
import HeckeTemperleyLieb.HeckeDirectedSystem

/-!
# Restricting a seminormal character down the Hecke tower

Let `ρ_λ` be the seminormal representation of `H_{n+1}(q)` for `|λ| = n + 1`, over a commutative
ring in which `q` is a unit and generic. For `y ∈ H_{j+1}(q)` with `j ≤ n`, included on the first
strands,

`tr ρ_λ(y) = ∑_{|μ| = j + 1} f^{λ/μ} · tr ρ_μ(y)`,

where `f^{λ/μ}` counts the standard tableaux of the skew shape `λ/μ`, which are the saturated
chains from `μ` to `λ` in Young's lattice (`trace_restrict`). One step of the restriction is the
sum over the corners of `λ`; the counts satisfy the same recursion.

-- Ref: [wenzl1988] §2, Cor. 2.3 (after [hoefsmit1974] §2.3)
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.SeminormalRestriction

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.HeckeDirectedSystem QOU.BraidKnot.YoungTableauStandard

variable {R : Type*} [CommRing R]

/-- One step: the trace of `ρ_λ(ι y)` is the sum of the traces over the corners of `λ`. -/
theorem trace_incl (q qi : R) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q) {m : ℕ}
    {lam : YoungDiagram} (hN : lam.cells.card = m + 2) (y : Hecke R q qi m) :
    (seminormalRepOf q qi hqi hq2 (m + 1) hN (heckeIncl R q qi m y)).trace =
      ∑ c : {c : ℕ × ℕ // IsCornerCell lam c},
        (seminormalRepOf q qi hqi hq2 m (card_eraseCorner_of_card c.1 c.2 hN) y).trace := by
  rw [trace_eq_sum_compress (by omega)]
  exact Finset.sum_congr rfl fun c _ => by
    rw [compress_seminormalRepOf_heckeIncl qi hqi hq2 m hN c.1 c.2]

/-- **Iterated branching.** -/
theorem trace_restrict (q qi : R) (hqi : q * qi = 1) (hq2 : GenericParameter.GenericUnits q)
    (j n : ℕ) (hjn : j ≤ n) (y : Hecke R q qi j) :
    ∀ {lam : YoungDiagram} (hN : lam.cells.card = n + 1),
    (seminormalRepOf q qi hqi hq2 n hN (heckeInclLE R q qi j n hjn y)).trace =
      ∑ μ : {μ : YoungDiagram // μ.cells.card = j + 1},
        (fDimSkew lam μ.1 : R) * (seminormalRepOf q qi hqi hq2 j μ.2 y).trace := by
  induction n, hjn using Nat.le_induction with
  | base =>
    intro lam hN
    rw [heckeInclLE_self, Finset.sum_eq_single ⟨lam, hN⟩]
    · rw [fDimSkew_self, Nat.cast_one, one_mul]
      rfl
    · intro μ _ hne
      rw [fDimSkew_of_not_le, Nat.cast_zero, zero_mul]
      intro hle
      refine hne (Subtype.ext ?_)
      exact YoungDiagram.ext (Finset.eq_of_subset_of_card_le
        (YoungDiagram.cells_subset_iff.2 hle) (by rw [hN, μ.2]))
    · exact fun h => absurd (Finset.mem_univ _) h
  | succ n hjn ih =>
    intro lam hN
    rw [heckeInclLE_succ R q qi j n hjn, AlgHom.comp_apply, trace_incl q qi hqi hq2 hN]
    simp only [ih]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun μ _ => ?_
    rw [← Finset.sum_mul, fDimSkew_branching_corners lam μ.1 (by rw [hN, μ.2]; omega),
      Nat.cast_sum]

end QOU.SchurWeyl.SeminormalRestriction
