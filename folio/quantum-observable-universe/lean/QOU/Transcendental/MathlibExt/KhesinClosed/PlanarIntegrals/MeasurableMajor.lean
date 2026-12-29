import QOU.Transcendental.MathlibExt.KhesinClosed.PlanarIntegrals.ExistsLintegralRatioLe

/-!
# Three planar integrals: `measurable_major`

One step towards `lintegral_major_le`; see `PlanarIntegrals.lean`.

Archimedean step: T3 measurable_major
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology ENNReal

/-- The function that bounds the density of the linking integral of two almost straight curves:
`d` is their distance, `κ` the difference of their velocities. -/
noncomputable def major (d κ r a : ℝ) : ℝ :=
  1 + κ / (κ * |r| + |a|) + (d + κ * |r|) / (d + κ * |r| + |a|) ^ 2 +
    d * κ / (d + κ * |r| + |a|) ^ 3

lemma measurable_major (d κ : ℝ) : Measurable fun p : ℝ × ℝ => major d κ p.1 p.2 := by
  unfold major; fun_prop

end MathlibExt.KhesinClosed
