import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.ContinuousBent

/-!
# Edges in general position: `hasDerivAt_bent_left`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 hasDerivAt_bent_left
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma hasDerivAt_bent_left (p m q : R3) {t : ℝ} (h : t < 1 / 2) :
    HasDerivAt (bent p m q) ((2 : ℝ) • (m - p)) t := by
  have h1 : HasDerivAt (fun t : ℝ => p + (2 * t) • (m - p)) ((2 : ℝ) • (m - p)) t := by
    have h2 : HasDerivAt (fun t : ℝ => 2 * t) 2 t := by simpa using (hasDerivAt_id t).const_mul 2
    exact (h2.smul_const (m - p)).const_add p
  refine h1.congr_of_eventuallyEq ?_
  filter_upwards [gt_mem_nhds h] with s hs using bent_of_le hs.le

end MathlibExt.KhesinClosed
