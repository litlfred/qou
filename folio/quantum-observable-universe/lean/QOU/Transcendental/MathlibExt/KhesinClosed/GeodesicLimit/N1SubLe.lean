import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean
import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans

/-!
# Shortest geodesics give the same limit: `n1_sub_le`

One step towards `geodesic_limit`; see `GeodesicLimit.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

/-- The triangle inequality through a third function. -/
lemma n1_sub_le {Ω : Type*} [MeasurableSpace Ω] {m : Measure Ω} {f f' s : Ω → ℝ}
    (hf : AEStronglyMeasurable (fun x => f x - s x) m) :
    n1 m (fun x => f x - f' x) ≤ n1 m (fun x => f x - s x) + n1 m fun x => f' x - s x := by
  unfold n1
  rw [← lintegral_add_left' hf.enorm]
  refine lintegral_mono fun x => ?_
  have h1 : f x - f' x = (f x - s x) - (f' x - s x) := by ring
  change ‖f x - f' x‖ₑ ≤ _
  rw [h1]
  exact enorm_sub_le

end

end MathlibExt.KhesinClosed
