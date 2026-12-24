/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreHalfSum.AbelBound

set_option autoImplicit false

/-!
# Sums of the coefficients of `(1 - x) ^ (-1/2)` on the unit circle: `exists_sum`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {w : ℂ}

/-- the partial sums converge on the closed disc, except at `1` -/
theorem exists_sum (hw : ‖w‖ ≤ 1) (h1 : w ≠ 1) :
    ∃ s : ℂ, Tendsto (fun N => ∑ k ∈ range N, ((gc k : ℝ) : ℂ) * w ^ k) atTop (𝓝 s) := by
  have p : 0 < ‖1 - w‖ := norm_pos_iff.2 (sub_ne_zero.2 h1.symm)
  refine cauchySeq_tendsto_of_complete (cauchySeq_of_le_tendsto_0 (fun K => 2 * (2 * (gc K : ℝ) / ‖1 - w‖)) ?_ ?_)
  · have : ∀ n m K, K ≤ n → n ≤ m → dist (∑ k ∈ range n, ((gc k : ℝ) : ℂ) * w ^ k) (∑ k ∈ range m, ((gc k : ℝ) : ℂ) * w ^ k) ≤
        2 * (gc K : ℝ) / ‖1 - w‖ := by
      intro n m K h h'
      rw [dist_comm, dist_eq_norm, ← sum_Ico_eq_sub _ h']
      refine (abel_bound hw h1 (fun k _ _ => gc_succ_le k) fun k => (gc_pos (R := ℝ) k).le).trans ?_
      have := gc_anti (R := ℝ) h
      gcongr
    intro n m K hn hm
    have q : 0 ≤ 2 * (gc K : ℝ) / ‖1 - w‖ := by have := gc_pos (R := ℝ) K; positivity
    rcases le_total n m with h | h
    · linarith [this n m K hn h]
    · rw [dist_comm]; linarith [this m n K hm h]
  · have := ((tendsto_gc.const_mul 2).div_const ‖1 - w‖).const_mul 2
    simpa using this

end

end MathlibExt.LegendreSum
