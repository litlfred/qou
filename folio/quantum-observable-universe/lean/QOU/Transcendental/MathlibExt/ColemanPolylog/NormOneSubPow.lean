/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Ring.Ultra
import Mathlib.Data.Nat.Choose.Dvd
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOneOfNear
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormNatCastPLtOne

/-!
# The `p`-th power map and the disc of one

Archimedean step: T3 `norm_one_sub_pow`

Modulo the maximal ideal `1 - z^p` is `(1 - z)^p`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K]

/-- If `‖z‖ = 1` and `‖1 - z‖ = 1`, then `‖1 - z^p‖ = 1`. -/
theorem norm_one_sub_pow {z : K} (hz : ‖z‖ = 1) (h1 : ‖1 - z‖ = 1) : ‖1 - z ^ p‖ = 1 := by
  obtain ⟨c, hc⟩ : ∃ c : K, ‖c‖ ≤ 1 ∧ (1 - z) ^ p = 1 - z ^ p + p * c := by
    obtain ⟨m, hm⟩ : ∃ m, p = m + 1 := ⟨p - 1, by have := hp.out.pos; omega⟩
    have hd (j : ℕ) (h1 : 1 ≤ j) (h2 : j < p) : ∃ d : ℕ, p.choose j = p * d :=
      hp.out.dvd_choose_self (by omega) h2
    choose! d hd using hd
    by_cases h2 : p = 2
    · refine ⟨z ^ 2 - z, ?_, by rw [h2]; push_cast; ring⟩
      rw [sub_eq_add_neg]
      refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)
      · rw [norm_pow, hz, one_pow]
      · rw [norm_neg, hz]
    · have hodd : Odd p := hp.out.odd_of_ne_two h2
      refine ⟨∑ j ∈ Ico 1 p, (-z) ^ j * (d j : K), ?_, ?_⟩
      · refine IsUltrametricDist.norm_sum_le_of_forall_le_of_nonneg zero_le_one fun j _ => ?_
        rw [norm_mul, norm_pow, norm_neg, hz, one_pow, one_mul]
        exact IsUltrametricDist.norm_natCast_le_one K _
      · rw [sub_eq_neg_add, add_pow, sum_range_succ, range_eq_Ico,
          sum_eq_sum_Ico_succ_bot hp.out.pos, mul_sum]
        have : ∑ j ∈ Ico (0 + 1) p, (-z) ^ j * 1 ^ (p - j) * (p.choose j : K) =
            ∑ j ∈ Ico 1 p, (p : K) * ((-z) ^ j * (d j : K)) := by
          refine sum_congr (by simp) fun j hj => ?_
          have hj := mem_Ico.1 hj
          rw [hd j (by omega) hj.2]; push_cast; ring
        rw [this, hodd.neg_pow]; simp; ring
  have h2 : ‖(p : K) * c‖ < 1 := by
    rw [norm_mul]
    exact (mul_le_of_le_one_right (norm_nonneg _) hc.1).trans_lt norm_natCast_p_lt_one
  refine norm_eq_one_of_near (w := (1 - z) ^ p) ?_ (by rw [norm_pow, h1, one_pow])
  rw [hc.2, sub_add_cancel_left, norm_neg]; exact h2

end MathlibExt.ColemanPolylog
