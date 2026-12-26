/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LaplaceHeine.LegRec

set_option autoImplicit false

/-!
# The Laplace–Heine asymptotics of the Legendre polynomials: `leg_fold`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

/-- the sum over the antidiagonal, folded at the middle -/
theorem leg_fold (θ : ℝ) (m : ℕ) : legSum θ m =
    ∑ k ∈ range (m / 2 + 1), gc (m - k) * gc k * Real.cos ((m - 2 * k) * θ) +
      ∑ k ∈ range (m - m / 2), gc (m - k) * gc k * Real.cos ((m - 2 * k) * θ) := by
  have h : legSum θ m = ∑ k ∈ range (m + 1), gc (m - k) * gc k * Real.cos ((m - 2 * k) * θ) := by
    rw [legSum, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    refine sum_congr rfl fun k hk => ?_
    have : k ≤ m := by simpa [Nat.lt_succ_iff] using hk
    simp only [Nat.cast_sub this]
    rw [show ((k : ℝ) - (m - k)) * θ = -((m - 2 * k) * θ) by ring, Real.cos_neg]; ring
  rw [h, ← Finset.sum_range_add_sum_Ico _ (show m / 2 + 1 ≤ m + 1 by omega)]
  congr 1
  rw [Finset.sum_Ico_eq_sum_range, ← Finset.sum_range_reflect, show m + 1 - (m / 2 + 1) = m - m / 2 by omega]
  refine sum_congr rfl fun k hk => ?_
  have hk := mem_range.1 hk
  have e : m / 2 + 1 + (m - m / 2 - 1 - k) = m - k := by omega
  rw [e, show m - (m - k) = k by omega, Nat.cast_sub (by omega),
    show ((m : ℝ) - 2 * (m - k)) * θ = -((m - 2 * k) * θ) by ring, Real.cos_neg]
  ring

end

end MathlibExt.LegendreSum
