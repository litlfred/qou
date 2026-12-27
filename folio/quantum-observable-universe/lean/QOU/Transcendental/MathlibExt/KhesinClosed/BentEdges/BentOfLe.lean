import QOU.Transcendental.MathlibExt.KhesinClosed.GeneralChords
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingDiffeo

/-!
# Edges in general position: `bent_of_le`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 bent_of_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The segment from `p` to `m`, then the segment from `m` to `q`. -/
noncomputable def bent (p m q : R3) (t : ℝ) : R3 :=
  if t ≤ 1 / 2 then p + (2 * t) • (m - p) else q + (2 - 2 * t) • (m - q)

lemma bent_of_le {p m q : R3} {t : ℝ} (h : t ≤ 1 / 2) : bent p m q t = p + (2 * t) • (m - p) :=
  if_pos h

end MathlibExt.KhesinClosed
