import QOU.Transcendental.MathlibExt.SphereChart.ImLtOne

/-!
# ℝ³ in the three-sphere: `continuous_den`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.SphereChart`.

Archimedean step: T3 `continuous_den`
-/

set_option autoImplicit false

open Metric Set Topology

namespace MathlibExt.SphereChart

theorem continuous_den : Continuous (den : (Fin 3 → ℝ) → ℝ) := by unfold den; fun_prop

end MathlibExt.SphereChart
