import QOU.Transcendental.MathlibExt.KhesinClosed.GaussInCharts
import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths
import QOU.Transcendental.MathlibExt.KhesinClosed.Legs
import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `measurableSet_inCBall`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 measurableSet_inCBall
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section defs

variable {M : Type*} [TopologicalSpace M]

/-- The bound for Gauss's density of the curve `a` and the segment from `q` to `m`. -/
def rungB (k : OpenPartialHomeomorph M R3) (r : ℝ) (a : ℝ → M) (q m : R3) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, (chartCBall k (r + 1)).indicator (fun x =>
    ∫⁻ t in Icc (0 : ℝ) 1, rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)

/-- How much the curve `a` turns around the point `q` of the chart. -/
def swing (k : OpenPartialHomeomorph M R3) (r : ℝ) (a : ℝ → M) (q : R3) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, (chartCBall k (r + 1)).indicator (fun x =>
    turnJ (k x - q) (deriv (fun t => k (a t)) s)) (a s)

end defs

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

lemma measurableSet_inCBall {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (r : ℝ)
    {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) :
    MeasurableSet (Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k r) :=
  (ha.preimage_isClosed_of_isClosed isClosed_Icc (isCompact_chartCBall hk r).isClosed).measurableSet

end

end MathlibExt.KhesinClosed
