import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient

/-!
# Distances of the ideal points: `Bf_edgePt`

A step of `FramePoints.lean`.

Archimedean step: T3 Bf_edgePt
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

/-- The reflection in the truncating plane at `i`, for the scalar products. -/
theorem Bf_edgePt (h : Signs x) {i j k : Fin 4} (hij : i ≠ j) (hik : i ≠ k) :
    Bf (edgePt (vert x) (expNeg x) (i, j)) (edgePt (vert x) (expNeg x) (i, k)) =
      expNeg x i j * expNeg x i k *
        Bf (edgePt (vert x) (expNeg x) (j, i)) (edgePt (vert x) (expNeg x) (k, i)) := by
  obtain ⟨-, -, s2⟩ := expNeg_eq h hij
  obtain ⟨-, -, s2'⟩ := expNeg_eq h hik
  have hr : ∀ A B C D : ℝ × ℂ × ℝ, ∀ r r' : ℝ, Bf (A + r • B) (C + r' • D) =
      Bf A C + r' * Bf A D + r * Bf B C + r * r' * Bf B D := by
    intro A B C D r r'
    rw [Bf_add_left, Bf_smul_left, Bf_comm A, Bf_comm B, Bf_add_left, Bf_add_left, Bf_smul_left,
      Bf_smul_left, Bf_comm C, Bf_comm D, Bf_comm C, Bf_comm D]
    ring
  simp only [edgePt, hr, Bf_vert_vert h.diag h.det h.pos, coshL_self h.diag h.det]
  rw [expNeg_symm j i, expNeg_symm k i, coshL_symm j i]
  linear_combination (-(1 - expNeg x i k ^ 2) / 2) * s2 - (1 - expNeg x i j ^ 2) / 2 * s2'

end QOU.HyperbolicVolume.TruncatedTetrahedron
