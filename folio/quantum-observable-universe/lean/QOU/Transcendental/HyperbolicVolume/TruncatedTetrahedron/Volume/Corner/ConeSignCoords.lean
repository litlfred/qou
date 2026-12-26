import QOU.Core.HyperbolicVolume.TruncatedRegions
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise

/-!
# The corners in coordinates: `coneSign_coords`

A step of `Corner.lean`.

Archimedean step: T3 coneSign_coords
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

/-- The cone of four vectors in coordinates. -/
theorem coneSign_coords {X : Fin 4 → ℝ × ℂ × ℝ} (h : det4 X ≠ 0) {p : H3} {μ : Fin 4 → ℝ}
    (hp : liftH p = ∑ i, μ i • X i) :
    coneSign X p = ((SignType.sign (det4 X) : SignType) : ℝ) * if ∀ i, 0 ≤ μ i then 1 else 0 := by
  rw [coneSign]
  congr 1
  split_ifs with hμ
  · exact Set.indicator_of_mem ((mem_cone_iff h hp).2 hμ) _
  · exact Set.indicator_of_notMem (fun h' => hμ ((mem_cone_iff h hp).1 h')) _

end QOU.HyperbolicVolume.TruncatedTetrahedron
