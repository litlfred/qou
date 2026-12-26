import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli.Defs

/-!
# Schläfli's formula for truncated tetrahedra: `twoVol_eq`

A step of `FrameSchlaefli.lean`.

Archimedean step: T3 twoVol_eq
-/

set_option autoImplicit false

open MeasureTheory QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

theorem twoVol_eq {α : Fin 6 → ℝ} (h : IsAngles α) :
    twoVol α = orient (cosv α) * triangles (idealPt (cosv α)) := by
  have hs : Signs (cosv α) := signs_cos h
  rw [← (two_mul_vol_frame hs).2, twoVol]
  linear_combination (-2 * (H3.vol (body (face (cosv α)) (vert (cosv α)))).toReal) * orient_sq hs

end QOU.HyperbolicVolume.TruncatedTetrahedron
