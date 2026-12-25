/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braided
import BraidKnotOctonion.Topology.PL.Braiding.BridgePhase

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Angular closed braids are braided

An edge of an angular closed braid runs from `Y₁⁻¹ (d, Z₁)` to `Y₂⁻¹ (d', Z₂)`, the vertices on
two consecutive half-planes. Its turn about the vertical axis is the planar determinant of the
horizontal parts, `Y₁⁻¹ Y₂⁻¹ det2 d d'`. With positive projective data and directions turning
positively, every edge turns positively: the closure is braided.

The angular closed braid `angVert (dirS B) (datS B)` at the end of the bending family of a
generic braid `B` has such directions: consecutive strip directions differ by a positive
multiple of `x (k + 1) - x k` in their first coordinate at the same negative second
coordinate, and the four corner directions `(1, -1), (1, 1), (-1, 1), (-1, -1)` turn by a
quarter each.

## What is a THEOREM here

* `passComp_v_next` — the vertex after vertex `i` of a component is the next vertex of its pass.
* `Bridge.isBraided_angVert` — **an angular closed braid with positive projective data and
  positively turning directions is braided.**
* `Bridge.dirS_det` — the directions `dirS B` turn positively.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open GenBraid (repOf)

variable {n : ℕ}

/-- The vertex after vertex `i` of a component of a pass closure is the next vertex of its
pass. -/
lemma passComp_v_next {E : Type*} [AddCommGroup E] [Module ℝ E] (M : ℕ)
    (σ : Equiv.Perm (Fin n)) (V : Fin n → ℕ → E) (hM : 3 ≤ M) (r : Fin n)
    (i : Fin ((passComp M σ V r).n + 1)) :
    (passComp M σ V r).v ((passComp M σ V r).next i) =
      passNext M σ V ((σ ^ (i.val / M)) r) (i.val % M) := by
  have h := passComp_seg M σ V hM r i 1
  rw [Polygon.seg_one, passPiece] at h
  rw [h]; simp

namespace Bridge

section
variable (M : ℕ) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ) (D : Fin n → ℕ → ℝ × ℝ)

/-- **An angular closed braid with positive projective data and positively turning directions
is braided.** -/
theorem isBraided_angVert (hM : 3 ≤ M) (hY : ∀ p k, k < M → 0 < (D p k).1)
    (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k))
    (h : PassInjective M σ (angVert d D)) :
    (passClosure M σ (angVert d D) hM h).IsBraided := by
  intro a i
  change 0 < turn ((passComp M σ (angVert d D) (repOf σ a)).v i)
    ((passComp M σ (angVert d D) (repOf σ a)).v ((passComp M σ (angVert d D) (repOf σ a)).next i))
  rw [passComp_v_next M σ _ hM]
  have hv : (passComp M σ (angVert d D) (repOf σ a)).v i =
      angVert d D ((σ ^ (i.val / M)) (repOf σ a)) (i.val % M) := rfl
  rw [hv, angVert_passNext]
  generalize (σ ^ (i.val / M)) (repOf σ a) = p
  have hk : i.val % M < M := Nat.mod_lt _ (by omega)
  generalize i.val % M = k at hk
  have h1 := hY p k hk
  have h2 : 0 < (angDataNext M σ D p k).1 := by
    unfold angDataNext
    split_ifs with hh
    · exact hY p (k + 1) hh
    · exact hY (σ p) 0 (by omega)
  have h3 := hdet k hk
  have e : turn (angVert d D p k)
      ![(angDataNext M σ D p k).1⁻¹ * (angDirNext M d k).1,
        (angDataNext M σ D p k).1⁻¹ * (angDirNext M d k).2,
        (angDataNext M σ D p k).1⁻¹ * (angDataNext M σ D p k).2] =
      (D p k).1⁻¹ * (angDataNext M σ D p k).1⁻¹ * det2 (d k) (angDirNext M d k) := by
    simp only [turn, angVert, det2, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons]
    ring
  rw [e]
  exact mul_pos (mul_pos (inv_pos.2 h1) (inv_pos.2 h2)) h3

end

variable {K : ℕ} {B : GenBraid n K}

/-- **The directions of the angular closed braid at the end of the bending family turn
positively.** -/
theorem dirS_det (hG : Good B) :
    ∀ k, k < K + 5 → 0 < det2 (dirS B k) (angDirNext (K + 5) (dirS B) k) := by
  intro k hk
  have hm := len_pos hG
  have hlast : B.x ⟨K, by omega⟩ = len B := rfl
  unfold angDirNext
  rcases Nat.lt_or_ge k K with h | h
  · rw [if_pos (by omega)]
    unfold dirS
    rw [dif_pos h.le, dif_pos (show k + 1 ≤ K by omega)]
    have hx : B.x ⟨k, by omega⟩ < B.x ⟨k + 1, by omega⟩ :=
      B.x_strictMono (Fin.mk_lt_mk.2 (by omega))
    have := mul_pos hm (sub_pos.2 hx)
    unfold det2; dsimp only; nlinarith
  · obtain ⟨j, hj, rfl⟩ : ∃ j, j < 5 ∧ k = K + j := ⟨k - K, by omega, by omega⟩
    rcases j with _ | _ | _ | _ | _ | j
    · rw [if_pos (by omega)]
      unfold dirS
      rw [dif_pos (by omega), dif_neg (by omega), show K + 0 + 1 - K = 1 by omega]
      simp only [Nat.add_zero, hlast, cdir, det2]
      nlinarith
    · rw [if_pos (by omega)]
      unfold dirS
      rw [dif_neg (by omega), dif_neg (by omega), show K + (0 + 1) - K = 1 by omega,
        show K + (0 + 1) + 1 - K = 2 by omega]
      simp only [cdir, det2]; norm_num
    · rw [if_pos (by omega)]
      unfold dirS
      rw [dif_neg (by omega), dif_neg (by omega), show K + (0 + 1 + 1) - K = 2 by omega,
        show K + (0 + 1 + 1) + 1 - K = 3 by omega]
      simp only [cdir, det2]; norm_num
    · rw [if_pos (by omega)]
      unfold dirS
      rw [dif_neg (by omega), dif_neg (by omega), show K + (0 + 1 + 1 + 1) - K = 3 by omega,
        show K + (0 + 1 + 1 + 1) + 1 - K = 4 by omega]
      simp only [cdir, det2]; norm_num
    · rw [if_neg (by omega)]
      unfold dirS
      rw [dif_neg (by omega), dif_pos (by omega), show K + (0 + 1 + 1 + 1 + 1) - K = 4 by omega]
      have h0 : B.x ⟨0, by omega⟩ = 0 := B.x_zero
      simp only [cdir, det2, h0]
      nlinarith
    · omega

end Bridge

end QOU.MathlibExt.PL
