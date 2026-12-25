import QOU.Transcendental.BraidKnotOctonion.PLPush.PushHomeomorphSymmApply
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 16 of 23: `gauge_smul_unit_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_smul_unit_lt
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


omit hc h0 in
lemma gauge_smul_unit_lt {v : E} (hv : gauge S v < 1) (s : unitInterval) :
    gauge S ((s : ℝ) • v) < 1 := by
  rw [gauge_smul_of_nonneg s.2.1, smul_eq_mul]
  calc (s : ℝ) * gauge S v ≤ gauge S v := mul_le_of_le_one_left (gauge_nonneg v) s.2.2
    _ < 1 := hv

/-- **The push isotopy** `s ↦ push S (s • v)`. -/
noncomputable def pushFamily {v : E} (hv : gauge S v < 1) (s : unitInterval) : E ≃ₜ E :=
  pushHomeomorph hc h0 (gauge_smul_unit_lt hv s)


end Body2
end QOU.MathlibExt.PL
