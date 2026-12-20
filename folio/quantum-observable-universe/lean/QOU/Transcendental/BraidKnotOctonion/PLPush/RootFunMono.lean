import QOU.Transcendental.BraidKnotOctonion.PLPush.PushCoefSubSmulLe
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 6 of 23: `root_fun_mono`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 root_fun_mono
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


/-- The root function `t ↦ t - pushCoef S (y - t • w)` grows at rate at least `1 - gauge S w`. -/
lemma root_fun_mono (y w : E) {t t' : ℝ} (h : t ≤ t') :
    (1 - gauge S w) * (t' - t) ≤
      (t' - pushCoef S (y - t' • w)) - (t - pushCoef S (y - t • w)) := by
  have := pushCoef_sub_smul_le hc h0 (y - t • w) w (sub_nonneg.mpr h)
  rw [sub_sub, ← add_smul, add_sub_cancel] at this
  nlinarith

end Body


end QOU.MathlibExt.PL
