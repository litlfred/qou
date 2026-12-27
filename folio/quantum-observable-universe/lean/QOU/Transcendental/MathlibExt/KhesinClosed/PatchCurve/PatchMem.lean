import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric
import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths

/-!
# A curve changed on an interval, inside a chart: `patch_mem`

One step towards `isPath_patch`; see `PatchCurve.lean`.

Archimedean step: T2 patch_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The curve `c`, moved by `φ` in the chart `k` for the times in `[a, b]`. -/
def patch (k : OpenPartialHomeomorph M R3) (c : ℝ → M) (a b : ℝ) (φ : ℝ → R3) (t : ℝ) : M :=
  if a ≤ t ∧ t ≤ b then k.symm (k (c t) + φ t) else c t

variable {k : OpenPartialHomeomorph M R3} {c : ℝ → M} {a b : ℝ} {φ : ℝ → R3}

lemma patch_mem {t : ℝ} (ht : t ∈ Icc a b) : patch k c a b φ t = k.symm (k (c t) + φ t) := if_pos ht

end

end MathlibExt.KhesinClosed
