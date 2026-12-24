import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.D4Comb
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.D4Vec
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.Det4FaceNeZero
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.EqOfBfFace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.FaceEqSum

/-!
# The faces and the vertices are bases

The other steps are in the modules of `FrameBasis/`, one theorem in each.

Archimedean step: T3 det4_vert_ne_zero
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem det4_vert_ne_zero (h : Signs x) : det4 (vert x) ≠ 0 := by
  intro h0
  obtain ⟨v, hv, hk⟩ := exists_lin_kill h0
  refine hv ?_
  have e : ∀ Y, lin v Y = 0 := by
    intro Y
    obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero (det4_face_ne_zero h) Y
    rw [← hc, lin_sum]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [face_eq_sum h, lin_sum, Finset.sum_eq_zero fun m _ => by rw [hk, mul_zero], mul_zero]
  have h1 := e (1, 0, 0)
  have h2 := e (0, 1, 0)
  have h3 := e (0, Complex.I, 0)
  have h4 := e (0, 0, 1)
  simp [lin] at h1 h2 h3 h4
  funext i
  fin_cases i
  exacts [h1, h2, h3, h4]

end QOU.HyperbolicVolume.TruncatedTetrahedron
