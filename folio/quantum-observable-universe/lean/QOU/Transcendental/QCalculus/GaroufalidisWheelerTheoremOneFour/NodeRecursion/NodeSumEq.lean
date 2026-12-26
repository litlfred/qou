/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.NodeRecursion.NodeSumRel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `nodeSum_eq`

The recursion of the node sums in the shift of the argument.

Archimedean step: T3 `nodeSum_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

variable {a b : ι → ℂ} {q : ℂ}

theorem nodeSum_eq [DecidableEq ι] (h : GenericParam a b q) {t : ℂ} (ht : ∀ n : ℕ, t * q ^ n ≠ 1) (ht' : ∀ n : ℕ, (t * ∏ i, q * a i / b i) * q ^ n ≠ 1) (m : ℕ) :
    nodeSum a b q m t = ratValue (Fintype.card ι) (diffCoef a b q) q t m := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    rw [ratValue]
    split_ifs with h1 h2
    · rw [dual h h1 ht ht', if_pos h2]
    · rw [dual h h1 ht ht', if_neg h2]
    · have h3 := nodeSum_rel h (m - Fintype.card ι) ht
      rw [Finset.sum_range_succ, show m - Fintype.card ι + Fintype.card ι = m by omega, ← Fin.sum_univ_eq_sum_range
        (fun s => diffCoef a b q s (q ^ (m - Fintype.card ι) * t) * nodeSum a b q (m - Fintype.card ι + s) t)] at h3
      have h4 : diffCoef a b q (Fintype.card ι) (q ^ (m - Fintype.card ι) * t) ≠ 0 := by
        rw [diffCoef_top h.q0 h.b0]
        refine mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => neg_ne_zero.2 (div_ne_zero (h.b0 i) h.q0)) (sub_ne_zero.2 fun h5 => ht' (m - Fintype.card ι) ?_)
        rw [h5]; ring
      rw [eq_div_iff h4, eq_neg_iff_add_eq_zero, ← h3, add_comm]
      congr 1
      swap; · ring
      exact Finset.sum_congr rfl fun s _ => by rw [ih _ (by have := s.2; omega)]

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
