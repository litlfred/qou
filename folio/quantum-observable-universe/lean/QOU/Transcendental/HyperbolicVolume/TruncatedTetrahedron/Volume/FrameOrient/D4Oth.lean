import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn

/-!
# The dihedral angle seen from an ideal point: `d4_oth`

A step of `FrameOrient.lean`.

Archimedean step: T3 d4_oth
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem d4_oth (v : Fin 4 → ℝ × ℂ × ℝ) {i j : Fin 4} (hij : i ≠ j) :
    d4 (v (oth i j).1) (v (oth i j).2) (v i) (v j) = par i j * det4 v := by
  fin_cases i <;> fin_cases j
  · exact absurd rfl hij
  · show d4 (v 2) (v 3) (v 0) (v 1) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 3) (v 0) (v 2) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 2) (v 0) (v 3) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 2) (v 3) (v 1) (v 0) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · exact absurd rfl hij
  · show d4 (v 0) (v 3) (v 1) (v 2) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 2) (v 1) (v 3) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 3) (v 2) (v 0) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 3) (v 2) (v 1) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · exact absurd rfl hij
  · show d4 (v 0) (v 1) (v 2) (v 3) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 2) (v 3) (v 0) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 2) (v 3) (v 1) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 1) (v 3) (v 2) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · exact absurd rfl hij

end QOU.HyperbolicVolume.TruncatedTetrahedron
