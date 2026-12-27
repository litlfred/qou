import QOU.Transcendental.MathlibExt.KhesinClosed.BentEdges.BentOfLe

/-!
# Edges in general position: `bent_of_ge`

One step towards `ae_mcross_bent`; see `BentEdges.lean`.

Archimedean step: T2 bent_of_ge
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma bent_of_ge {p m q : R3} {t : ℝ} (h : 1 / 2 ≤ t) :
    bent p m q t = q + (2 - 2 * t) • (m - q) := by
  rcases h.lt_or_eq with h | rfl
  · exact if_neg (not_le.2 h)
  · rw [bent_of_le le_rfl]; norm_num

end MathlibExt.KhesinClosed
