import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals.MeasurableMajor

/-!
# Three planar integrals: `major_nonneg`

One step towards `lintegral_major_le`; see `PlanarIntegrals.lean`.

Archimedean step: T3 major_nonneg
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology ENNReal

lemma major_nonneg {d κ : ℝ} (hd : 0 ≤ d) (hκ : 0 ≤ κ) (r a : ℝ) : 0 ≤ major d κ r a := by
  unfold major; positivity

end MathlibExt.KhesinClosed
