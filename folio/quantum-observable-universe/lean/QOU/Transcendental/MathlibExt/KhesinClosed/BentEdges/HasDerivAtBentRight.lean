import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.HasDerivAtBentLeft

/-!
# Edges in general position: `hasDerivAt_bent_right`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 hasDerivAt_bent_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma hasDerivAt_bent_right (p m q : R3) {t : ℝ} (h : 1 / 2 < t) :
    HasDerivAt (bent p m q) ((-2 : ℝ) • (m - q)) t := by
  have h1 : HasDerivAt (fun t : ℝ => q + (2 - 2 * t) • (m - q)) ((-2 : ℝ) • (m - q)) t := by
    have h2 : HasDerivAt (fun t : ℝ => 2 - 2 * t) (-2) t := by
      simpa using ((hasDerivAt_id t).const_mul 2).const_sub 2
    exact (h2.smul_const (m - q)).const_add q
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [lt_mem_nhds h] with s hs using bent_of_ge hs.le

end MathlibExt.KhesinClosed
