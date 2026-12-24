import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.BfVertCenter
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.OneLeCoshL

/-!
# The ideal points of the edges are finite: `center_causal`

A step of `FrameFuture.lean`.

Archimedean step: T3 center_causal
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem center_causal (h : Signs x) : Causal (center x) ∧ 0 < Q (center x) := by
  have hQ : 0 < Q (center x) := by
    rw [← Bf_self]
    conv_rhs => rw [center]
    rw [Bf_add_left, Bf_add_left, Bf_add_left]
    have := Bf_vert_center h
    exact add_pos (add_pos (add_pos (this 0) (this 1)) (this 2)) (this 3)
  set m : ℝ × ℂ × ℝ := vec 0 (-1) 0 0 with hm
  have hmc : Causal m := ⟨by rw [← Bf_self, hm, Bf_vec]; norm_num, by rw [hm, vec]; norm_num,
    by rw [hm, vec]; norm_num⟩
  have hC := (h.diag 3).ne
  have f0 : Bf (face x 0) m = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have f1 : Bf (face x 1) m = -(1 - x 3 ^ 2) / 2 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have f2 : Bf (face x 2) m = coordA x / 2 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have f3 : Bf (face x 3) m =
      -(gcof x 3 1 * Bf (face x 1) m + gcof x 3 2 * Bf (face x 2) m) / gcof x 3 3 := by
    show Bf ((gcof x 3 3)⁻¹ • _) m = _
    rw [Bf_smul_left, Bf_add_left, Bf_add_left, Bf_add_left, Bf_smul_left, Bf_smul_left,
      Bf_smul_left, Bf_smul_left, hm, Bf_vec, ← hm, show Bf (face₃ x 0) m = 0 from f0]
    show _ * (_ + _ * Bf (face x 1) m + _ * Bf (face x 2) m) = _
    ring
  have k3 : Bf (vert x 3) m = 0 := by
    rw [Bf_vert, Fin.sum_univ_four, f3, f0]; field_simp; ring
  have hA := coordA_pos h.diag h.pos
  have hR : √(-gcof x 3 3) ^ 2 = -(1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) :=
    Real.sq_sqrt (neg_pos.2 (h.diag 3)).le
  have hR0 := Real.sqrt_pos.2 (neg_pos.2 (h.diag 3))
  have k1 : 0 < Bf (vert x 1) m := by
    rw [Bf_vert]
    refine mul_pos (inv_pos.2 (vnorm_pos h.diag h.det 1)) ?_
    have e : ∑ j, gcof x 1 j * Bf (face x j) m = gdet x / gcof x 3 3 *
        ((√(-gcof x 3 3) ^ 2 + (x 2 + x 3 * x 4) * √(-gcof x 3 3)) / 2) := by
      have j1 := gcof_jacobi x (show (1 : Fin 4) ≠ 3 by decide)
      have j2 := gcof_minor x
      have j3 : x (ev 1 3) = x 4 := rfl
      rw [j3] at j1
      rw [Fin.sum_univ_four, f3, f0, f1, f2, gcof_symm x 3 1, div_mul_eq_mul_div, eq_div_iff hC]
      field_simp
      unfold coordA
      linear_combination (-(1 - x 3 ^ 2)) * j1 + (x 2 + x 3 * x 4 + √(-gcof x 3 3)) * j2 -
        gdet x * hR
    rw [e]
    exact mul_pos (div_pos_of_neg_of_neg h.det (h.diag 3))
      (half_pos (add_pos (pow_pos hR0 2) (mul_pos h.pos hR0)))
  have hX : Causal (vert x 1 + vert x 3) := by
    refine causal_of_Bf_pos (M := m) ?_ hmc (by rw [Bf_add_left, k3, add_zero]; exact k1)
    rw [Q_add, ← Bf_self, ← Bf_self]
    simp only [Bf_vert_vert h.diag h.det h.pos, coshL_self h.diag h.det]
    linarith [one_le_coshL h (show (1 : Fin 4) ≠ 3 by decide)]
  refine ⟨causal_of_Bf_pos hQ.le hX ?_, hQ⟩
  rw [Bf_comm, Bf_add_left]
  exact add_pos (Bf_vert_center h 1) (Bf_vert_center h 3)

end QOU.HyperbolicVolume.TruncatedTetrahedron
