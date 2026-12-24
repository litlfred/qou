import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Convergence from a bound on the steps

If the steps of a sequence of complex numbers are bounded by the steps of a convergent real sequence, it converges.

Archimedean step: T3 `exists_tendsto_of_step_le`: comparison of series in the complete field `ℂ`.
-/

set_option autoImplicit false

open Filter Topology

/-- A sequence whose steps are bounded by the terms of a convergent multiple zeta value converges. -/
theorem exists_tendsto_of_step_le {f : ℕ → ℂ} {g : ℕ → ℝ} {c : ℝ} (hg : Tendsto g atTop (𝓝 c))
    (h : ∀ k, ‖f (k + 1) - f k‖ ≤ g (k + 1) - g k) : ∃ v, Tendsto f atTop (𝓝 v) := by
  have hs : Summable fun k => g (k + 1) - g k := by
    refine summable_of_sum_range_le (c := c - g 0) (fun k => (norm_nonneg _).trans (h k)) fun n => ?_
    rw [Finset.sum_range_sub]
    have hm : Monotone g := monotone_nat_of_le_succ fun k => sub_nonneg.1 ((norm_nonneg _).trans (h k))
    exact sub_le_sub_right (hm.ge_of_tendsto hg n) _
  have hs' := (Summable.of_norm_bounded hs h).hasSum.tendsto_sum_nat
  refine ⟨_, (hs'.add_const (f 0)).congr fun n => ?_⟩
  rw [Finset.sum_range_sub, sub_add_cancel]
