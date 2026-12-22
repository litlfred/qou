import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The index where `x qᵏ` crosses `1` (beans `qou-rgmv`, `qou-lpl9`)

For `x > 1` and `0 < q < 1` the sequence `x qᵏ` starts above `1` and tends to `0`, so there
is a last index `K` with `x qᴷ > 1`. Taking logarithms places `log x` between
`K (-log q)` and `(K+1) (-log q)`.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-/

namespace QOU.Archimedean
open Filter Topology

/-- The last index `K` with `x qᴷ > 1`, and its position on the logarithmic scale. -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
theorem exists_resonance_crossing {x q : ℝ} (hx : 1 < x) (hq0 : 0 < q) (hq1 : q < 1) :
    ∃ K : ℕ, 1 < x * q ^ K ∧ x * q ^ (K + 1) ≤ 1 ∧
      K * -Real.log q < Real.log x ∧ Real.log x ≤ (K + 1) * -Real.log q := by
  have hx0 : 0 < x := by linarith
  have hex : ∃ k : ℕ, x * q ^ k ≤ 1 := by
    have ht := (tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1).const_mul x
    rw [mul_zero] at ht
    obtain ⟨k, hk⟩ := (ht.eventually (gt_mem_nhds one_pos)).exists
    exact ⟨k, hk.le⟩
  -- walk down from an index where `x qᴺ ≤ 1` to the first one
  have step : ∀ N : ℕ, x * q ^ N ≤ 1 → ∃ K : ℕ, 1 < x * q ^ K ∧ x * q ^ (K + 1) ≤ 1 := by
    intro N
    induction N with
    | zero => intro h; rw [pow_zero, mul_one] at h; linarith
    | succ N ih => exact fun h => (le_or_gt (x * q ^ N) 1).elim ih fun h' => ⟨N, h', h⟩
  obtain ⟨N, hN⟩ := hex
  obtain ⟨K, h1, h2⟩ := step N hN
  have logx : ∀ k : ℕ, Real.log (x * q ^ k) = Real.log x + k * Real.log q := fun k => by
    rw [Real.log_mul hx0.ne' (pow_pos hq0 k).ne', Real.log_pow]
  refine ⟨K, h1, h2, ?_, ?_⟩
  · have h := Real.log_pos h1
    rw [logx] at h
    linarith
  · have h := Real.log_nonpos (mul_pos hx0 (pow_pos hq0 _)).le h2
    rw [logx, Nat.cast_add, Nat.cast_one] at h
    linarith

end QOU.Archimedean
