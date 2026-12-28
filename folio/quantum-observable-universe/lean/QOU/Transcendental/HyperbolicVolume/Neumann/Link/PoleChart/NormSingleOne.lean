import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.DivMulComp
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleChart.ContinuousAxis

/-!
# `norm_single_one`

Archimedean step: T1 norm_single_one
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology Function
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

theorem norm_single_one (j : Fin 3) : ‖(Pi.single j 1 : Fin 3 → ℝ)‖ = 1 := by
  rw [Pi.norm_single]; exact norm_one

end QOU.HyperbolicVolume.Neumann
