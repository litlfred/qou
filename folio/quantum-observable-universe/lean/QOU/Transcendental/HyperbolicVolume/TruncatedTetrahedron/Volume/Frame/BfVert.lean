import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs

/-!
# A tetrahedron with given angles: `Bf_vert`

A step of `Frame.lean`.

Archimedean step: T3 Bf_vert
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem Bf_vert (Y : ℝ × ℂ × ℝ) (i : Fin 4) :
    Bf (vert x i) Y = (vnorm x i)⁻¹ * ∑ j, gcof x i j * Bf (face x j) Y := by
  rw [Fin.sum_univ_four, vert, Bf_smul_left, Bf_add_left, Bf_add_left, Bf_add_left, Bf_smul_left,
    Bf_smul_left, Bf_smul_left, Bf_smul_left]

end QOU.HyperbolicVolume.TruncatedTetrahedron
