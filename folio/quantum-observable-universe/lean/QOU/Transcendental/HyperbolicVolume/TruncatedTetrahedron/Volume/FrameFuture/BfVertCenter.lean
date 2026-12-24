import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.OneLeCoshL

/-!
# The ideal points of the edges are finite: `Bf_vert_center`

A step of `FrameFuture.lean`.

Archimedean step: T3 Bf_vert_center
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem Bf_vert_center (h : Signs x) (i : Fin 4) : 0 < Bf (vert x i) (center x) := by
  have e : Bf (vert x i) (center x) = ∑ j, coshL x i j := by
    rw [Bf_comm, center, Bf_add_left, Bf_add_left, Bf_add_left, Fin.sum_univ_four]
    simp only [Bf_vert_vert h.diag h.det h.pos, coshL_symm _ i]
  rw [e, Fin.sum_univ_four]
  have hs := coshL_self h.diag h.det
  have hl := fun j (hj : i ≠ j) => one_le_coshL h hj
  fin_cases i
  · have := hs 0; have := hl 1 (by decide); have := hl 2 (by decide); have := hl 3 (by decide)
    simp only [Fin.zero_eta] at *; linarith
  · have := hs 1; have := hl 0 (by decide); have := hl 2 (by decide); have := hl 3 (by decide)
    simp only [Fin.mk_one] at *; linarith
  · have := hs 2; have := hl 1 (by decide); have := hl 0 (by decide); have := hl 3 (by decide)
    simp only [Fin.reduceFinMk] at *; linarith
  · have := hs 3; have := hl 1 (by decide); have := hl 2 (by decide); have := hl 0 (by decide)
    simp only [Fin.reduceFinMk] at *; linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
