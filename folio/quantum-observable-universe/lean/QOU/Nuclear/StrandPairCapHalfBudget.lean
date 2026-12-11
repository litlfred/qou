import QOU.Nuclear.CKMWebPortCapAndModeSum

/-!
# The strand-pair port rule uses half of the density-web budget

`QOU.Nuclear.CKMWebPortCapAndModeSum.ckm_discharges_three_strand_port_cap` proves that both
the 6-port density-web vertex budget and the 3-strand-pair rule `cap3Strand d = min(1, 3/d)`
bound the unordered bond sum by `3A`. For the strand-pair rule this bound is loose by a factor
of two: the same handshake argument gives `3A/2`. The 6-port budget attains `3A`
(`pairwiseHandshakeCap baryonDensityWeb A = 3 * A`). The `3A/2` bound is attained on `K₄`
(all degrees `3`, `cap3Strand 3 = 1`, bond sum `6`).

So production's bond rule (`cap3Strand`) can never use more than half of the bond weight that
the density web's port budget allows. This file states that sharpening; it does not say which
budget a bond draws on (that is open, bean `qou-brng`).
-/

namespace QOU.Nuclear.StrandPairCapHalfBudget

open Finset Matrix QOU.Nuclear.CKMWebPortCapAndModeSum

/-- Under the 3-strand-pair rule (edge weight at most the arithmetic mean of the two vertex caps
times the adjacency), the unordered bond sum is at most `3A/2`. Stated with the halves cleared,
over an ordered commutative ring (owner ruling 2026-12-07: no fractions):
`2 · W_eff i j ≤ Adj i j · (cap_i + cap_j)` gives `2 · Σ_{i<j} W_eff i j ≤ 3A`. -/
theorem unorderedBondSum_le_three_halves
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {A : ℕ}
    (Adj W_eff : Matrix (Fin A) (Fin A) K)
    (hAdjSym : ∀ i j, Adj i j = Adj j i) (hAdjNN : ∀ i j, 0 ≤ Adj i j)
    (hWSym : ∀ i j, W_eff i j = W_eff j i) (hWDiag : ∀ i, W_eff i i = 0)
    (hWDom : ∀ i j, 2 * W_eff i j ≤
        Adj i j * (cap3Strand (∑ k, Adj i k) + cap3Strand (∑ k, Adj j k))) :
    2 * unorderedBondSum W_eff ≤ 3 * (A : K) := by
  let deg : Fin A → K := fun i => ∑ k : Fin A, Adj i k
  have hdegNN : ∀ i, 0 ≤ deg i := fun i => Finset.sum_nonneg fun k _ => hAdjNN i k
  have h2W := siteIncidentSum_eq_two_mul_unorderedBondSum W_eff hWSym hWDiag
  have hdom_sum : 2 * siteIncidentSum W_eff ≤
      ∑ i : Fin A, ∑ j : Fin A, Adj i j * (cap3Strand (deg i) + cap3Strand (deg j)) := by
    unfold siteIncidentSum
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun i _ => by
      rw [Finset.mul_sum]; exact Finset.sum_le_sum fun j _ => hWDom i j
  have hrhs_eq :
      (∑ i : Fin A, ∑ j : Fin A, Adj i j * (cap3Strand (deg i) + cap3Strand (deg j))) =
        2 * ∑ i : Fin A, deg i * cap3Strand (deg i) := by
    have hsplit :
        (∑ i : Fin A, ∑ j : Fin A, Adj i j * (cap3Strand (deg i) + cap3Strand (deg j))) =
          (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg i)) +
          (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg j)) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      ring
    have hfirst :
        (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg i)) =
          ∑ i : Fin A, deg i * cap3Strand (deg i) := by
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [← Finset.sum_mul]
    have hsecond :
        (∑ i : Fin A, ∑ j : Fin A, Adj i j * cap3Strand (deg j)) =
          ∑ j : Fin A, deg j * cap3Strand (deg j) := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      have hsym_sum : (∑ i : Fin A, Adj i j) = deg j := by
        dsimp [deg]
        exact Finset.sum_congr rfl fun i _ => hAdjSym i j
      rw [← Finset.sum_mul, hsym_sum]
    rw [hsplit, hfirst, hsecond]
    ring
  have hcap_sum : (∑ i : Fin A, deg i * cap3Strand (deg i)) ≤ ∑ _i : Fin A, (3 : K) :=
    Finset.sum_le_sum fun i _ => mul_cap3Strand_le_three (hdegNN i)
  have hconst3 : (∑ _i : Fin A, (3 : K)) = 3 * (A : K) := by
    simp [Finset.sum_const, Fintype.card_fin, nsmul_eq_mul, mul_comm]
  linarith

end QOU.Nuclear.StrandPairCapHalfBudget
