import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Mass.LinearChainBondCount — the θ_λ multiplicity as the linear-chain bond count

The atomic braid is a **linear chain** of `A` nucleon blocks (braid recipe: blocks
joined by inter-nucleon crossings at generators `3k−1`). Two combinatorial facts,
proved here, fix the θ_λ body-order multiplicity `M_n = (n−1)` with **no fit**:

- a linear `n`-chain has exactly `(n−1)` inter-nucleon bonds (`chainBonds`);
- summing the bond count over all consecutive `n`-sub-clusters of an `A`-chain,
  `Σ_{k<A} (A−k)·k`, equals `C(A+1,3) = (A−1)·A·(A+1)/6`
  (`linear_chain_cluster_measure`, stated `×6` to stay in `ℕ`).

Only the **combinatorial multiplicity** is formalised here. The binding *magnitude*
`B(K)=m_e·Σ(n−1)·Vol_n(K)` (which reproduces ³H to 0.16%) is empirical — it multiplies
these counts by hyperbolic link volumes + `m_e`, and is **not** a Lean claim.
-/

namespace QOU.Mass

open Finset

/-- The number of inter-nucleon bonds in a linear chain of `n` nucleons is `n−1`. -/
def chainBonds (n : ℕ) : ℕ := n - 1

@[simp] theorem chainBonds_two : chainBonds 2 = 1 := rfl
@[simp] theorem chainBonds_three : chainBonds 3 = 2 := rfl

/-- **Aggregate cluster measure of the linear `A`-chain.**  Summing the bond count
    `(n−1)` over the `(A−n+1)` consecutive `n`-sub-clusters, for `n = 2..A`, equals
    `C(A+1,3)`.  Reindexed by `k = n−1` this is `Σ_{k<A} (A−k)·k`; stated `×6` to
    avoid `ℕ` division.  (E.g. `A=4`: `0+3+4+3 = 10 = C(5,3)`.) -/
theorem linear_chain_cluster_measure (A : ℕ) :
    6 * ∑ k ∈ Finset.range A, (A - k) * k = (A - 1) * A * (A + 1) := by
  induction A with
  | zero => simp
  | succ n ih =>
      -- rewrite (n+1−k) = (n−k)+1 on range (n+1), then split the sum
      have hcong :
          ∑ k ∈ Finset.range (n + 1), (n + 1 - k) * k
            = (∑ k ∈ Finset.range (n + 1), (n - k) * k)
              + ∑ k ∈ Finset.range (n + 1), k := by
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl (fun k hk => ?_)
        rw [Finset.mem_range] at hk
        rw [Nat.succ_sub (Nat.lt_succ_iff.mp hk), Nat.succ_mul]
      -- the (n−k) sum loses its top (k = n) term since (n−n) = 0
      have hpeel :
          ∑ k ∈ Finset.range (n + 1), (n - k) * k
            = ∑ k ∈ Finset.range n, (n - k) * k := by
        rw [Finset.sum_range_succ, Nat.sub_self, Nat.zero_mul, add_zero]
      -- 6·Σ_{k<n+1} k = 3·(n+1)·n  (Gauss, ×3)
      have hsix : 6 * ∑ k ∈ Finset.range (n + 1), k = 3 * ((n + 1) * n) := by
        have hg := Finset.sum_range_id_mul_two (n + 1)   -- (Σ)*2 = (n+1)*(n+1−1)
        rw [Nat.add_sub_cancel] at hg                    -- (n+1−1) → n
        calc 6 * ∑ k ∈ Finset.range (n + 1), k
            = 3 * ((∑ k ∈ Finset.range (n + 1), k) * 2) := by ring
          _ = 3 * ((n + 1) * n) := by rw [hg]
      rw [hcong, hpeel, Nat.mul_add, ih, hsix, Nat.add_sub_cancel]
      -- goal: (n−1)·n·(n+1) + 3·((n+1)·n) = n·(n+1)·(n+2)
      rcases n with _ | m
      · rfl
      · simp only [Nat.add_sub_cancel]   -- (m+1)−1 → m
        ring

/-- The consecutive `n`-sub-clusters of an `A`-chain, by their first block `i`: the
blocks `i, …, i + n - 1` all lie in `0, …, A - 1`. -/
def subClusters (A n : ℕ) : Finset ℕ := (Finset.range A).filter (fun i => i + n ≤ A)

/-- The bonds inside the sub-cluster starting at `i`: the bonds `j — j + 1` of the chain
with both ends in `i, …, i + n - 1`. -/
def subClusterBonds (i n : ℕ) : Finset ℕ := (Finset.Ico i (i + n)).filter (fun j => j + 1 < i + n)

/-- An `A`-chain has `A - n + 1` consecutive `n`-sub-clusters. -/
theorem card_subClusters {A n : ℕ} (hn : 1 ≤ n) (hA : n ≤ A) :
    (subClusters A n).card = A - n + 1 := by
  have h : subClusters A n = Finset.range (A - n + 1) := by
    ext i; simp only [subClusters, Finset.mem_filter, Finset.mem_range]; omega
  rw [h, Finset.card_range]

/-- Each consecutive `n`-sub-cluster has `n - 1` bonds. -/
theorem card_subClusterBonds (i n : ℕ) : (subClusterBonds i n).card = chainBonds n := by
  have h : subClusterBonds i n = Finset.Ico i (i + (n - 1)) := by
    ext j; simp only [subClusterBonds, Finset.mem_filter, Finset.mem_Ico]; omega
  rw [h, Nat.card_Ico, chainBonds]; omega

/-- **All parts of `prop:linear-chain-bond-count`**: the number of consecutive
`n`-sub-clusters, the bonds of each, and the bond-weighted sum, which is `C(A+1, 3)`,
six times which is `(A-1)A(A+1)`. -/
theorem linear_chain_bond_count (A : ℕ) :
    (∀ n, 1 ≤ n → n ≤ A → (subClusters A n).card = A - n + 1) ∧
    (∀ i n, (subClusterBonds i n).card = n - 1) ∧
    ∑ n ∈ Finset.Icc 2 A, (A - n + 1) * (n - 1) = (A + 1).choose 3 ∧
    6 * (A + 1).choose 3 = (A - 1) * A * (A + 1) := by
  have hsum : ∑ n ∈ Finset.Icc 2 A, (A - n + 1) * (n - 1) = ∑ k ∈ Finset.range A, (A - k) * k := by
    have hsub : (Finset.Icc 1 (A - 1)).image (· + 1) = Finset.Icc 2 A := by
      ext n; simp only [Finset.mem_image, Finset.mem_Icc]
      constructor
      · rintro ⟨k, hk, rfl⟩; omega
      · intro hn; exact ⟨n - 1, by omega, by omega⟩
    rw [← hsub, Finset.sum_image (fun a _ b _ h => Nat.succ_injective h)]
    have hss : Finset.Icc 1 (A - 1) ⊆ Finset.range A := by
      intro k hk; simp only [Finset.mem_Icc] at hk; simp only [Finset.mem_range]; omega
    rw [← Finset.sum_subset hss]
    · refine Finset.sum_congr rfl fun k hk => ?_
      simp only [Finset.mem_Icc] at hk
      have e : A - (k + 1) + 1 = A - k := by omega
      show (A - (k + 1) + 1) * (k + 1 - 1) = _
      rw [e, Nat.add_sub_cancel]
    · intro k hk hk'
      simp only [Finset.mem_range] at hk
      simp only [Finset.mem_Icc] at hk'
      have e : k = 0 := by omega
      rw [e, Nat.mul_zero]
  have hch : 6 * (A + 1).choose 3 = (A - 1) * A * (A + 1) := by
    have h := Nat.descFactorial_eq_factorial_mul_choose (A + 1) 3
    simp only [Nat.descFactorial, Nat.factorial] at h
    rcases A with _ | m
    · rfl
    · simp only [Nat.add_sub_cancel] at h ⊢
      have e : m + 1 + 1 - 2 = m := by omega
      rw [e] at h
      norm_num at h
      rw [← h]; ring
  refine ⟨fun n h1 h2 => card_subClusters h1 h2, card_subClusterBonds, ?_, hch⟩
  have h6 := linear_chain_cluster_measure A
  rw [← hsum, ← hch] at h6
  exact Nat.eq_of_mul_eq_mul_left (by norm_num) h6

/-- The `A = 2` (deuteron) chain: one bond. -/
example : chainBonds 2 = 1 := rfl

/-- Sanity: the aggregate measure at `A = 4` is `C(5,3) = 10` (×6 = 60). -/
example : 6 * ∑ k ∈ Finset.range 4, (4 - k) * k = 60 := by
  rw [linear_chain_cluster_measure]

end QOU.Mass
