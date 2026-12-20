import QOU.Transcendental.BraidKnotOctonion.PLPush.GaugeSubLe
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 4 of 23: `abs_pushCoef_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_pushCoef_sub_le
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


/-- The push coefficient is Lipschitz. -/
lemma abs_pushCoef_sub_le {C : ℝ} (hC : ∀ x, gauge S x ≤ C * ‖x‖) (x y : E) :
    |pushCoef S x - pushCoef S y| ≤ C * ‖x - y‖ := by
  have h1 := gauge_sub_le hc h0 x y
  have h2 := gauge_sub_le hc h0 y x
  have h3 := hC (x - y)
  have h4 := hC (y - x)
  rw [norm_sub_rev] at h4
  have hg : |(1 - gauge S x) - (1 - gauge S y)| ≤ C * ‖x - y‖ := by
    rw [abs_le]; constructor <;> linarith
  unfold pushCoef
  rw [max_comm, max_comm 0]
  exact (abs_max_sub_max_le_abs _ _ 0).trans hg


end Body
end QOU.MathlibExt.PL
