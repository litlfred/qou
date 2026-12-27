import QOU.Transcendental.MassTheory.CrewPartialTheta.HalfPlane.ToUpperSector

/-!
# Resurgence of partial theta series: the right half-plane: `radialLimit_of_sector`

A step of `HalfPlane`.

Archimedean step: T2 radialLimit_of_sector
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem radialLimit_of_sector {b : ℕ} (hb : 0 < b) {r : ℝ} (hr : r ≠ 0) {F : ℂ → ℂ} {L : ℂ}
    (h : ∀ δ : ℝ, 0 < δ → Tendsto (fun u => F (r + u)) (𝓝[sector δ] 0) (𝓝 L)) :
    HasRadialLimit (fun x => F (toUpper b x)) (I / (2 * π * b * r)) L := fun δ hδ => by
  refine ((h (δ / 2) (by positivity)).comp (toUpper_sector hb hr hδ)).congr fun x => ?_
  simp

end MathlibExt.PartialTheta
