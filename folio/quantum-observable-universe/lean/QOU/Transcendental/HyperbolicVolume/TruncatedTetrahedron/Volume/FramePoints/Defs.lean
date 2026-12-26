import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient

/-!
# Distances of the ideal points: definitions

Definitions for `FramePoints.lean`.
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

/-- The last coordinate of an ideal point of an edge. -/
noncomputable def height (x : Fin 6 → ℝ) (a : Fin 4 × Fin 4) : ℝ :=
  (edgePt (vert x) (expNeg x) a).2.2

/-- The difference of the logarithms of the distances. -/
noncomputable def gap (x : Fin 6 → ℝ) (i j : Fin 4) : ℝ :=
  Real.log (expNeg x i j * height x (j, i) / height x (i, j)) / 2

end QOU.HyperbolicVolume.TruncatedTetrahedron
