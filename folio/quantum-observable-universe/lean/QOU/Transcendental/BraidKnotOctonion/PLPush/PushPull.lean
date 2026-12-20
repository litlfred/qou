import QOU.Transcendental.BraidKnotOctonion.PLPush.PullTimePush
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 13 of 23: `push_pull`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 push_pull
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


lemma push_pull (w y : E) : push S w (y - pullTime S w y • w) = y := by
  obtain ⟨-, hτ⟩ := pullTime_spec hc h0 w y
  simp only [push]
  rw [← hτ, sub_add_cancel]

/-- **The push is a homeomorphism** when `gauge S w < 1`. -/
noncomputable def pushHomeomorph {w : E} (hw : gauge S w < 1) : E ≃ₜ E where
  toFun := push S w
  invFun y := y - pullTime S w y • w
  left_inv x := by
    simp only
    rw [pullTime_push hc h0 hw]
    simp [push]
  right_inv := push_pull hc h0 w
  continuous_toFun := continuous_push hc h0 w
  continuous_invFun := by
    obtain ⟨C, hC0, hC⟩ := exists_gauge_le_norm h0
    have hκ : 0 < 1 - gauge S w := by linarith
    have hτ : Continuous (pullTime S w) := by
      refine Metric.continuous_iff.mpr fun y ε hε => ?_
      refine ⟨ε * (1 - gauge S w) / (C + 1), by positivity, fun y' hy' => ?_⟩
      have := pullTime_dist_le hc h0 hC0 hC w w y' y
      rw [sub_self, norm_zero, add_zero, ← dist_eq_norm] at this
      rw [Real.dist_eq]
      have hC1 : 0 < C + 1 := by linarith
      have : (1 - gauge S w) * |pullTime S w y' - pullTime S w y| <
          (1 - gauge S w) * ε := by
        calc _ ≤ C * dist y' y := this
          _ ≤ (C + 1) * dist y' y := by nlinarith [dist_nonneg (x := y') (y := y)]
          _ < (C + 1) * (ε * (1 - gauge S w) / (C + 1)) := by
              exact mul_lt_mul_of_pos_left hy' hC1
          _ = (1 - gauge S w) * ε := by field_simp
      exact lt_of_mul_lt_mul_left this hκ.le
    exact continuous_id.sub (hτ.smul continuous_const)


end Body2
end QOU.MathlibExt.PL
