import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis.Det4FaceNeZero

/-!
# The faces and the vertices are bases: `eq_of_Bf_face`

A step of `FrameBasis.lean`.

Archimedean step: T3 eq_of_Bf_face
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- A vector is determined by its scalar products with the faces. -/
theorem eq_of_Bf_face (h : Signs x) {Y Z : ℝ × ℂ × ℝ} (hYZ : ∀ k, Bf Y (face x k) = Bf Z (face x k)) :
    Y = Z := by
  have h0 : Y + (-1 : ℝ) • Z = 0 := by
    refine eq_zero_of_Bf fun W => ?_
    obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero (det4_face_ne_zero h) W
    rw [← hc, Bf_sum]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [Bf_add_left, Bf_smul_left, hYZ]; ring
  rw [neg_one_smul, ← sub_eq_add_neg] at h0
  exact sub_eq_zero.1 h0

end QOU.HyperbolicVolume.TruncatedTetrahedron
