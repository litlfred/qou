import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient

/-!
# Distances of the ideal points: `expNeg_lt_one`

A step of `FramePoints.lean`.

Archimedean step: T3 expNeg_lt_one
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem expNeg_lt_one (h : Signs x) {i j : Fin 4} (hij : i ≠ j) (hx : x (ev i j) ^ 2 < 1) :
    expNeg x i j < 1 := by
  obtain ⟨s0, s1, s2⟩ := expNeg_eq h hij
  refine lt_of_le_of_ne s1 fun h1 => ?_
  have h2 := coshL_sq_sub_one h.diag h.det hij
  have h3 : 0 < coshL x i j ^ 2 - 1 := by
    rw [h2]; exact div_pos (mul_pos (neg_pos.2 h.det) (sub_pos.2 hx))
      (mul_pos_of_neg_of_neg (h.diag i) (h.diag j))
  rw [h1] at s2
  rw [show coshL x i j = 1 by linarith] at h3
  norm_num at h3

end QOU.HyperbolicVolume.TruncatedTetrahedron
