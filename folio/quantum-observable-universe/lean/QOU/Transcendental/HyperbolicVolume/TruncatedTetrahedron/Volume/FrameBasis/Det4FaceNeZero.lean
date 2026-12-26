import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.D4Comb
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.D4Vec

/-!
# The faces and the vertices are bases: `det4_face_ne_zero`

A step of `FrameBasis.lean`.

Archimedean step: T3 det4_face_ne_zero
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem det4_face_ne_zero (h : Signs x) : det4 (face x) ≠ 0 := by
  have hA := coordA_pos h.diag h.pos
  have hR0 := Real.sqrt_pos.2 (neg_pos.2 (h.diag 3))
  have hR : √(-gcof x 3 3) ^ 2 = -(1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) :=
    Real.sq_sqrt (neg_pos.2 (h.diag 3)).le
  have e : det4 (face x) = (gcof x 3 3)⁻¹ * vnorm x 3 *
      ((1 - x 4 ^ 2) / coordA x * -(1 - x 3 ^ 2) - -1 * coordA x) := by
    rw [← d4_vec (-1) (-(1 - x 3 ^ 2)) ((1 - x 4 ^ 2) / coordA x) (coordA x) (-x 3) (-x 4)]
    exact d4_comb _ _ _ _ _ _ _ _ _
  have e2 : (1 - x 4 ^ 2) / coordA x * -(1 - x 3 ^ 2) - -1 * coordA x = 2 * √(-gcof x 3 3) := by
    field_simp
    unfold coordA
    linear_combination -hR
  rw [e, e2]
  exact mul_ne_zero (mul_ne_zero (inv_ne_zero (h.diag 3).ne) (vnorm_pos h.diag h.det 3).ne')
    (mul_ne_zero (by norm_num) hR0.ne')

end QOU.HyperbolicVolume.TruncatedTetrahedron
