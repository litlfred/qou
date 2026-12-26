import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.Defs

/-!
# The ideal points of the edges are finite: `signs_cos`

A step of `FrameFuture.lean`.

Archimedean step: T3 signs_cos
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem signs_cos {α : Fin 6 → ℝ} (h : IsAngles α) : Signs fun e => Real.cos (α e) := by
  obtain ⟨h1, h2, h3⟩ := gcof_signs h
  refine ⟨h1, h2, h3, ?_, fun e => Real.cos_sq_le_one _⟩
  have t3 : α 3 + α 4 + α 2 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 3
  have := sin_mul_sin_lt (h.1 2) (h.1 4) (h.1 3) (by linarith)
  have h5 := mul_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (h.1 4) (by linarith [h.1 2, h.1 3]))
    (Real.sin_nonneg_of_nonneg_of_le_pi (h.1 3) (by linarith [h.1 2, h.1 4]))
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
