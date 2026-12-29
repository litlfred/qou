/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Small
import BraidKnotOctonion.Topology.PL.Markov.Moves

set_option autoImplicit false

/-!
# The triangle of a Δ-move

* `IsDelta.flat_or_frame` : the triangle of a Δ-move is not flat, or its new vertex is a point of the
  old edge.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

section
variable {E : Type*} [AddCommGroup E] [Module ℝ E] {L L' : PolygonalLink ℝ E} {a b x : E}

/-- **A Δ-move is flat only when it inserts a point of the edge.** -/
theorem PolygonalLink.IsDelta.flat_or_frame (h : IsDelta L L' a b x) :
    x ∈ openSegment ℝ a b ∨ Frame ℝ a b x := by
  by_contra hc
  push_neg at hc
  obtain ⟨h1, h2⟩ := hc
  refine h2 fun u v e => ?_
  by_cases hv : v = 0
  · subst hv
    rw [zero_smul, add_zero] at e
    exact ⟨(eq_zero_or_eq_zero_of_smul_eq_zero e).resolve_right (sub_ne_zero.2 h.ab.symm), rfl⟩
  exfalso
  set l := -u / v with hl
  have hx : x = (1 - l) • a + l • b := by
    have h3 : x - a = l • (b - a) := by
      have h4 : v • (x - a) = v • (l • (b - a)) := by
        rw [smul_smul, hl, mul_div_cancel₀ _ hv, neg_smul]
        exact eq_neg_of_add_eq_zero_right e
      exact smul_right_injective _ hv h4
    rw [← sub_eq_zero] at h3 ⊢
    rw [← h3]; module
  rcases le_or_gt l 0 with h0 | h0
  · -- `a` lies on `[x, b]`
    have : a ∈ segment ℝ x b := by
      have hp : 0 < 1 - l := by linarith
      refine ⟨1 / (1 - l), -l / (1 - l), by positivity, div_nonneg (by linarith) hp.le,
        by rw [← add_div, ← sub_eq_add_neg, div_self hp.ne'], ?_⟩
      rw [hx, smul_add, smul_smul, smul_smul, one_div, inv_mul_cancel₀ hp.ne', one_smul, add_assoc,
        ← add_smul, show (1 - l)⁻¹ * l + -l / (1 - l) = 0 by rw [div_eq_inv_mul]; ring, zero_smul,
        add_zero]
    exact h.ca (h.seg ⟨left_mem_segment ℝ _ _, this⟩).symm
  rcases le_or_gt 1 l with h3 | h3
  · -- `b` lies on `[a, x]`
    have : b ∈ segment ℝ a x := by
      refine ⟨(l - 1) / l, 1 / l, div_nonneg (by linarith) h0.le, by positivity,
        by rw [← add_div, sub_add_cancel, div_self h0.ne'], ?_⟩
      rw [hx, smul_add, smul_smul, smul_smul, one_div, inv_mul_cancel₀ h0.ne', one_smul, ← add_assoc,
        ← add_smul, show (l - 1) / l + l⁻¹ * (1 - l) = 0 by rw [div_eq_inv_mul]; ring, zero_smul,
        zero_add]
    exact h.cb_ne (h.seg ⟨this, right_mem_segment ℝ _ _⟩).symm
  · exact h1 (hx ▸ mem_openSegment_of h0 h3 a b)

end

end QOU.MathlibExt.PL
