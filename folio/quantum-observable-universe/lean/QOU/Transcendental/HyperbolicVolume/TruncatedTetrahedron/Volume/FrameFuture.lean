import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.BfVertCenter
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.CenterCausal
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.ExpNegEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.ExpNegSymm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.OneLeCoshL
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture.SignsCos

/-!
# The ideal points of the edges are finite

The sum of the four vertices is a point of `H³`, up to a positive factor, on the inner side of all
truncating planes. The two ideal points of each edge line are points of `ℂ`: the point `∞` lies
beyond the first face.

The other steps are in the modules of `FrameFuture/`, one theorem in each.

Archimedean step: T3 edgePt_snd_pos
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- **The ideal points of the edges are finite.** -/
theorem edgePt_snd_pos (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) :
    Q (edgePt (vert x) (expNeg x) a) = 0 ∧ 0 < (edgePt (vert x) (expNeg x) a).2.2 := by
  obtain ⟨s0, -, s2⟩ := expNeg_eq h ha
  set u := edgePt (vert x) (expNeg x) a with hu
  have hQ : Q u = 0 := by
    rw [hu, edgePt, Q_add, Q_smul, ← Bf_self, ← Bf_self, Bf_comm (vert x a.1) (_ • _),
      Bf_smul_left]
    simp only [Bf_vert_vert h.diag h.det h.pos, coshL_self h.diag h.det]
    rw [coshL_symm]
    linear_combination -s2
  have hc : 0 < Bf u (center x) := by
    rw [hu, edgePt, Bf_add_left, Bf_smul_left]
    exact add_pos (Bf_vert_center h _) (mul_pos s0 (Bf_vert_center h _))
  have hcau := causal_of_Bf_pos hQ.ge (center_causal h).1 hc
  refine ⟨hQ, lt_of_le_of_ne hcau.2.2 fun h0 => ?_⟩
  have hf : 0 ≤ Bf u (face x 0) := by
    rw [hu, edgePt, Bf_add_left, Bf_smul_left, Bf_vert_face h.diag h.det h.pos,
      Bf_vert_face h.diag h.det h.pos]
    have hp := fun i => div_pos (neg_pos.2 h.det) (vnorm_pos h.diag h.det i)
    refine add_nonneg ?_ (mul_nonneg s0.le ?_) <;> split_ifs
    exacts [(hp _).le, le_rfl, (hp _).le, le_rfl]
  have hf' : Bf u (face x 0) = (u.2.2 - u.1) / 2 := by
    show Bf u (vec _ _ _ _) = _; simp only [Bf, vec]; ring
  rw [Q_eq, ← h0] at hQ
  rw [hf', ← h0] at hf
  have h1 : u.1 = 0 := le_antisymm (by linarith) hcau.2.1
  have h2 : u.2.1.re = 0 := by nlinarith [sq_nonneg u.2.1.re, sq_nonneg u.2.1.im]
  have h3 : u.2.1.im = 0 := by nlinarith [sq_nonneg u.2.1.re, sq_nonneg u.2.1.im]
  have : Bf u (center x) = 0 := by simp only [Bf, h1, h2, h3, ← h0]; ring
  exact hc.ne' this

end QOU.HyperbolicVolume.TruncatedTetrahedron
