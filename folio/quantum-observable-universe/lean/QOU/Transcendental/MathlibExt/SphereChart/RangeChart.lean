import QOU.Transcendental.MathlibExt.SphereChart.IsEmbeddingChart

/-!
# ℝ³ in the three-sphere: `range_chart`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.SphereChart`.

Archimedean step: T3 `range_chart`
-/

set_option autoImplicit false

open Metric Set Topology

namespace MathlibExt.SphereChart

theorem range_chart : range chart = {pole}ᶜ := by
  have : chart = Subtype.val ∘ chartHomeo := rfl
  rw [this, range_comp, chartHomeo.surjective.range_eq, image_univ, Subtype.range_coe]

end MathlibExt.SphereChart
