import QOU.Transcendental.BraidKnotOctonion.PLPush.PushZero
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 23 of 23: `push_smul_of_gauge_eq_one`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 push_smul_of_gauge_eq_one
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}


/-- **The push maps `[0, a]` affinely onto `[w, a]`** when `gauge S a = 1`. -/
lemma push_smul_of_gauge_eq_one (w : E) {a : E} (ha : gauge S a = 1) {r : ℝ} (hr0 : 0 ≤ r)
    (hr1 : r ≤ 1) : push S w (r • a) = r • a + (1 - r) • w := by
  simp only [push, pushCoef, gauge_smul_of_nonneg hr0, smul_eq_mul, ha, mul_one]
  rw [max_eq_right (by linarith : (0 : ℝ) ≤ 1 - r)]


end QOU.MathlibExt.PL
