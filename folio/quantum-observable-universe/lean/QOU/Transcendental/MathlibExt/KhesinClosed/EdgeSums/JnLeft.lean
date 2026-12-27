import QOU.Transcendental.MathlibExt.KhesinClosed.Link
import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths

/-!
# Crossing numbers and winding numbers add up over edges: `jn_left`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 jn_left
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- First `e`, then `e'`, in unit time. -/
noncomputable def jn {Y : Type*} (e e' : ℝ → Y) (s : ℝ) : Y :=
  if s ≤ 1 / 2 then e (2 * s) else e' (2 * s - 1)

lemma jn_left {Y : Type*} (e e' : ℝ → Y) {s : ℝ} (h : s ≤ 1 / 2) : jn e e' s = e (2 * s) := if_pos h

end MathlibExt.KhesinClosed
