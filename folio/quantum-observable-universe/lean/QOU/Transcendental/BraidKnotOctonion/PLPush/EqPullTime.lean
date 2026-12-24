import QOU.Transcendental.BraidKnotOctonion.PLPush.RootFunMono
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 7 of 23: `eq_pullTime`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_pullTime
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}


section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0

/-- Any root agrees with the pull time when `gauge S w < 1`. -/
lemma eq_pullTime {w y : E} (hw : gauge S w < 1) {t : ℝ} (ht : t = pushCoef S (y - t • w)) :
    t = pullTime S w y := by
  obtain ⟨-, hτ⟩ := pullTime_spec hc h0 w y
  set τ := pullTime S w y
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · have := root_fun_mono hc h0 y w hlt.le
    have hpos : 0 < (1 - gauge S w) * (τ - t) := mul_pos (by linarith) (by linarith)
    linarith
  · have := root_fun_mono hc h0 y w hlt.le
    have hpos : 0 < (1 - gauge S w) * (t - τ) := mul_pos (by linarith) (by linarith)
    linarith


end Body2
end QOU.MathlibExt.PL
