/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StrictOfLocallyInjective
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Topology.Order.IntermediateValue

/-!
# A continuous function on an interval that is locally injective is strictly monotone

Archimedean step: T1 `mul_pos_of_locally`
-/

set_option autoImplicit false

open Set Filter Topology

namespace MathlibExt.LocallyInjective

/-- Two functions with increments of the same sign near every point have total increments of the
same sign. -/
theorem mul_pos_of_locally {M N : ℝ → ℝ} (hM : ContinuousOn M (Icc 0 1))
    (hN : ContinuousOn N (Icc 0 1))
    (h : ∀ c ∈ Ico (0 : ℝ) 1, ∃ U ∈ 𝓝 c, ∀ x ∈ U ∩ Ico 0 1, ∀ y ∈ U ∩ Ico 0 1, x ≠ y →
      0 < (M x - M y) * (N x - N y)) : 0 < (M 1 - M 0) * (N 1 - N 0) := by
  have hM' := strict_of_locally_injective hM fun c hc => by
    obtain ⟨U, hU, h1⟩ := h c hc
    refine ⟨U, hU, fun x hx y hy e => ?_⟩
    by_contra hne
    have := h1 x hx y hy hne
    rw [e, sub_self, zero_mul] at this
    exact lt_irrefl _ this
  have hN' := strict_of_locally_injective hN fun c hc => by
    obtain ⟨U, hU, h1⟩ := h c hc
    refine ⟨U, hU, fun x hx y hy e => ?_⟩
    by_contra hne
    have := h1 x hx y hy hne
    rw [e, sub_self, mul_zero] at this
    exact lt_irrefl _ this
  obtain ⟨x, hx, h0, hp⟩ : ∃ x ∈ Ico (0 : ℝ) 1, 0 < x ∧ 0 < (M x - M 0) * (N x - N 0) := by
    obtain ⟨U, hU, h1⟩ := h 0 ⟨le_rfl, zero_lt_one⟩
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hU
    have h2 : 0 < min (ε / 2) (1 / 2) := lt_min (by linarith) (by norm_num)
    have h3 : min (ε / 2) (1 / 2) ∈ Ico (0 : ℝ) 1 :=
      ⟨h2.le, (min_le_right _ _).trans_lt (by norm_num)⟩
    refine ⟨_, h3, h2, h1 _ ⟨hb ?_, h3⟩ 0 ⟨mem_of_mem_nhds hU, le_rfl, zero_lt_one⟩ h2.ne'⟩
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos h2]
    exact (min_le_left _ _).trans_lt (by linarith)
  have z : (0 : ℝ) ∈ Ico (0 : ℝ) 1 := ⟨le_rfl, zero_lt_one⟩
  rcases hM' with ⟨a, b⟩ | ⟨a, b⟩ <;> rcases hN' with ⟨a', b'⟩ | ⟨a', b'⟩
  · exact mul_pos (sub_pos.2 b) (sub_pos.2 b')
  · exact absurd hp (mul_neg_of_pos_of_neg (sub_pos.2 (a z hx h0)) (sub_neg.2 (a' z hx h0))).not_gt
  · exact absurd hp (mul_neg_of_neg_of_pos (sub_neg.2 (a z hx h0)) (sub_pos.2 (a' z hx h0))).not_gt
  · exact mul_pos_of_neg_of_neg (sub_neg.2 b) (sub_neg.2 b')

end MathlibExt.LocallyInjective
