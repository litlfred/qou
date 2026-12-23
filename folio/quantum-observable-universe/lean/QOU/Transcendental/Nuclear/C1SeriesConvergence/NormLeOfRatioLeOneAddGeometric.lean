import QOU.Transcendental.Nuclear.C1SeriesConvergence
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs
import QOU.Core.BondCutSymmetryFibreTowerBound

/-!
# `C1SeriesConvergence`, step 7 of 9: `norm_le_of_ratio_le_one_add_geometric`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_le_of_ratio_le_one_add_geometric
-/

namespace QOU.QBeta.C1Series

/-- **A two-step recursion whose ratio is `1 + O(geometric)` has bounded terms.**

If `‖a (k+2)‖ ≤ (1 + Cρᵏ)‖a k‖` for all `k ≥ K`, with `0 ≤ ρ < 1`, then `‖a‖`
is bounded by an explicit constant: the telescoped product `∏(1 + Cρᵏ)` is
controlled by `exp (C ∑ ρᵏ) ≤ exp (C/(1-ρ))`, and the finitely many terms below
the threshold are absorbed into the sum `∑_{j < K+2} ‖a j‖`. -/
theorem norm_le_of_ratio_le_one_add_geometric {a : ℕ → ℂ} {C ρ : ℝ} {K : ℕ}
    (hC : 0 ≤ C) (hρ0 : 0 ≤ ρ) (hρ1 : ρ < 1)
    (h : ∀ k, K ≤ k → ‖a (k + 2)‖ ≤ (1 + C * ρ ^ k) * ‖a k‖) (k : ℕ) :
    ‖a k‖ ≤ (∑ j ∈ Finset.range (K + 2), ‖a j‖) * Real.exp (C * (1 - ρ)⁻¹) := by
  set A : ℝ := ∑ j ∈ Finset.range (K + 2), ‖a j‖ with hA
  have hA0 : 0 ≤ A := Finset.sum_nonneg fun j _ => norm_nonneg _
  -- the sharper, index-dependent bound
  have key : ∀ m : ℕ, ‖a m‖ ≤ A * Real.exp (C * ∑ j ∈ Finset.range m, ρ ^ j) := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      have hexp1 : (1:ℝ) ≤ Real.exp (C * ∑ j ∈ Finset.range m, ρ ^ j) :=
        Real.one_le_exp (by positivity)
      by_cases hm : m < K + 2
      · have : ‖a m‖ ≤ A :=
          Finset.single_le_sum (f := fun j => ‖a j‖) (fun j _ => norm_nonneg _)
            (Finset.mem_range.mpr hm)
        nlinarith [norm_nonneg (a m)]
      · push_neg at hm
        obtain ⟨n, rfl⟩ : ∃ n, m = n + 2 := ⟨m - 2, by omega⟩
        have hnK : K ≤ n := by omega
        have hstep := h n hnK
        have hIH := ih n (by omega)
        have hfac : (0:ℝ) ≤ 1 + C * ρ ^ n := by positivity
        have hle : (1 : ℝ) + C * ρ ^ n ≤ Real.exp (C * ρ ^ n) := by
          have := Real.add_one_le_exp (C * ρ ^ n)
          linarith
        have hsplit : ∑ j ∈ Finset.range (n + 2), ρ ^ j
            = (∑ j ∈ Finset.range n, ρ ^ j) + ρ ^ n + ρ ^ (n + 1) := by
          rw [Finset.sum_range_succ, Finset.sum_range_succ]
        calc ‖a (n + 2)‖
            ≤ (1 + C * ρ ^ n) * ‖a n‖ := hstep
          _ ≤ Real.exp (C * ρ ^ n)
                * (A * Real.exp (C * ∑ j ∈ Finset.range n, ρ ^ j)) := by
              have h1 : (0:ℝ) ≤ Real.exp (C * ρ ^ n) := (Real.exp_pos _).le
              nlinarith [norm_nonneg (a n), Real.exp_pos (C * ρ ^ n)]
          _ = A * Real.exp (C * ((∑ j ∈ Finset.range n, ρ ^ j) + ρ ^ n)) := by
              rw [mul_add, Real.exp_add]; ring
          _ ≤ A * Real.exp (C * ∑ j ∈ Finset.range (n + 2), ρ ^ j) := by
              rw [hsplit]
              have : C * ((∑ j ∈ Finset.range n, ρ ^ j) + ρ ^ n)
                  ≤ C * ((∑ j ∈ Finset.range n, ρ ^ j) + ρ ^ n + ρ ^ (n + 1)) := by
                have : (0:ℝ) ≤ ρ ^ (n + 1) := pow_nonneg hρ0 _
                nlinarith
              exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr this) hA0
  refine (key k).trans (mul_le_mul_of_nonneg_left ?_ hA0)
  exact Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_left (by
      simpa using Hecke.BondCutSymmetryFibreTowerBound.geom_partial_le hρ0 hρ1
        (sub_pos.mpr hρ1).ne'.isUnit k) hC)
end QOU.QBeta.C1Series
