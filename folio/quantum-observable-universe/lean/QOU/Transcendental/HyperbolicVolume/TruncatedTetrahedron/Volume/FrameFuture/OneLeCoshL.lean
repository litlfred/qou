import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.Defs

/-!
# The ideal points of the edges are finite: `one_le_coshL`

A step of `FrameFuture.lean`.

Archimedean step: T3 one_le_coshL
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem one_le_coshL (h : Signs x) {i j : Fin 4} (hij : i ≠ j) : 1 ≤ coshL x i j := by
  have h1 : 0 ≤ coshL x i j ^ 2 - 1 := by
    rw [coshL_sq_sub_one h.diag h.det hij]
    exact div_nonneg (mul_nonneg (neg_nonneg.2 h.det.le) (sub_nonneg.2 (h.sq _)))
      (mul_pos_of_neg_of_neg (h.diag i) (h.diag j)).le
  have h2 : 0 < coshL x i j := div_pos (mul_pos (neg_pos.2 h.det) (h.off i j hij))
    (mul_pos (vnorm_pos h.diag h.det i) (vnorm_pos h.diag h.det j))
  nlinarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
