import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameVolume
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.SurfaceDerivative

/-!
# Schläfli's formula for truncated tetrahedra: definitions

Definitions for `FrameSchlaefli.lean`.
-/

set_option autoImplicit false

open MeasureTheory QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

/-- The cosines of the angles. -/
noncomputable def cosv (α : Fin 6 → ℝ) : Fin 6 → ℝ := fun e => Real.cos (α e)

/-- Twice the volume of the truncated tetrahedron with the angles `α`. -/
noncomputable def twoVol (α : Fin 6 → ℝ) : ℝ :=
  2 * (H3.vol (body (face (cosv α)) (vert (cosv α)))).toReal

end QOU.HyperbolicVolume.TruncatedTetrahedron
