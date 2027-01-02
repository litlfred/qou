import QOU.Transcendental.Observations.QCltMarkovJonesRoot.NuASq
import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# `QCltMarkovJonesRoot`, step 10 of 15: `nuA_eig`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesRoot` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nuA_eig
-/


namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

section Root

open Real


/-- **The `A_{k−1}` eigen-relation**: `Σ_{x ∼ a} ν_x² = 2cos(π/k) ν_a²`. -/
theorem nuA_eig {k : ℕ} (hk : 2 ≤ k) (a : Fin (k - 1)) :
    ∑ x ∈ univ.filter (adjFin a), nuA k x ^ 2 = 2 * Real.cos (π / k) * nuA k a ^ 2 := by
  simp only [nuA_sq]
  rw [Finset.sum_filter]
  have hsplit : ∀ x : Fin (k - 1), (if adjFin a x then sk k (x.val + 1) else 0) =
      (if x.val = a.val + 1 then sk k (x.val + 1) else 0) +
        (if x.val + 1 = a.val then sk k (x.val + 1) else 0) := by
    intro x
    have h : adjFin a x ↔ x.val = a.val + 1 ∨ x.val + 1 = a.val := by unfold adjFin; omega
    rw [if_congr h rfl rfl]
    split_ifs <;> first | (exfalso; omega) | simp
  rw [sum_congr rfl fun x _ => hsplit x, sum_add_distrib,
    Fin.sum_univ_eq_sum_range (fun j => if j = a.val + 1 then sk k (j + 1) else 0),
    Fin.sum_univ_eq_sum_range (fun j => if j + 1 = a.val then sk k (j + 1) else 0),
    sum_ite_eq' (range (k - 1)) (a.val + 1) (fun j => sk k (j + 1))]
  have hup : (if a.val + 1 ∈ range (k - 1) then sk k (a.val + 1 + 1) else 0) =
      sk k (a.val + 2) := by
    split_ifs with h
    · rfl
    · have : a.val + 2 = k := by rw [mem_range] at h; omega
      rw [this, sk_self (by omega)]
  have hdown : ∑ j ∈ range (k - 1), (if j + 1 = a.val then sk k (j + 1) else 0) = sk k a.val := by
    rcases Nat.eq_zero_or_pos a.val with h0 | h0
    · rw [h0, sk_zero]
      exact sum_eq_zero fun j _ => if_neg (by omega)
    · rw [sum_congr rfl fun j _ => show (if j + 1 = a.val then sk k (j + 1) else 0) =
          (if j = a.val - 1 then sk k (j + 1) else 0) from by
            congr 1; exact propext ⟨fun h => by omega, fun h => by omega⟩]
      rw [sum_ite_eq' (range (k - 1)) (a.val - 1) (fun j => sk k (j + 1)),
        if_pos (mem_range.2 (by omega))]
      congr 1; omega
  rw [hup, hdown, add_comm, sk_rec]


end Root
end QOU.Observations.QCltMarkovJonesRoot
