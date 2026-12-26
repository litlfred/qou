import QOU.Core.HyperbolicVolume.LorentzVectors
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Reflect

/-!
# A tetrahedron with given angles: definitions

Definitions for `Frame.lean`.
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- The number `cos α₁₂ + cos α₀₁ cos α₀₂` with a square root of the cofactor `-(3, 3)` added. -/
noncomputable def coordA (x : Fin 6 → ℝ) : ℝ := x 2 + x 3 * x 4 + √(-gcof x 3 3)

/-- The norm of a vertex. -/
noncomputable def vnorm (x : Fin 6 → ℝ) (i : Fin 4) : ℝ := √(gcof x i i * gdet x)

/-- The first three faces. -/
noncomputable def face₃ (x : Fin 6 → ℝ) : Fin 3 → ℝ × ℂ × ℝ :=
  ![vec 1 0 0 0, vec (-x 3) (-1) (-(1 - x 3 ^ 2)) 0,
    vec (-x 4) ((1 - x 4 ^ 2) / coordA x) (coordA x) 0]

/-- **The faces.** -/
noncomputable def face (x : Fin 6 → ℝ) : Fin 4 → ℝ × ℂ × ℝ :=
  ![face₃ x 0, face₃ x 1, face₃ x 2, (gcof x 3 3)⁻¹ • (vnorm x 3 • vec 0 0 0 1 +
    (-gcof x 3 0) • face₃ x 0 + (-gcof x 3 1) • face₃ x 1 + (-gcof x 3 2) • face₃ x 2)]

/-- **The vertices.** -/
noncomputable def vert (x : Fin 6 → ℝ) (i : Fin 4) : ℝ × ℂ × ℝ :=
  (vnorm x i)⁻¹ • (gcof x i 0 • face x 0 + gcof x i 1 • face x 1 + gcof x i 2 • face x 2 +
    gcof x i 3 • face x 3)

/-- The scalar products of the vertices. -/
noncomputable def coshL (x : Fin 6 → ℝ) (i j : Fin 4) : ℝ :=
  -gdet x * gcof x i j / (vnorm x i * vnorm x j)

end QOU.HyperbolicVolume.TruncatedTetrahedron
