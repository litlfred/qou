import QOU.Transcendental.BraidKnotOctonion.PLPush.AbsPushCoefSubLe
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 5 of 23: `pushCoef_sub_smul_le`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pushCoef_sub_smul_le
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


/-- Moving against `w` raises the push coefficient by at most `δ · gauge S w`. -/
lemma pushCoef_sub_smul_le (p w : E) {δ : ℝ} (hδ : 0 ≤ δ) :
    pushCoef S (p - δ • w) ≤ pushCoef S p + δ * gauge S w := by
  have hsub := gauge_sub_le hc h0 p (p - δ • w)
  rw [sub_sub_cancel, gauge_smul_of_nonneg hδ, smul_eq_mul] at hsub
  have hg := mul_nonneg hδ (gauge_nonneg (s := S) w)
  unfold pushCoef
  apply max_le
  · exact add_nonneg (le_max_left _ _) hg
  · linarith [le_max_right 0 (1 - gauge S p)]


end Body
end QOU.MathlibExt.PL
