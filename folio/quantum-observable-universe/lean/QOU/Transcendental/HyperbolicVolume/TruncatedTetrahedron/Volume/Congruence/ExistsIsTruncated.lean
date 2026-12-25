import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.BfVertSelfFacePos
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.FormEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Congruence.MemHalfSpace

/-!
# Truncated tetrahedra with the same angles are congruent: `exists_isTruncated`

A step of `Congruence.lean`.

Archimedean step: T3 exists_isTruncated
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- **The explicit truncated tetrahedron exists.** -/
theorem exists_isTruncated {α : Fin 6 → ℝ} (h : IsAngles α) : ∃ S, IsTruncated α S := by
  have toL_ofL : ∀ X, toL (ofL X) = X := fun X => by simp [toL, ofL]
  have hS : Signs (cosv α) := signs_cos h
  obtain ⟨hc, hQ⟩ := center_causal hS
  have hc2 : 0 < (center (cosv α)).2.2 := by
    refine lt_of_le_of_ne hc.2.2 fun h0 => ?_
    rw [Q_eq, ← h0] at hQ
    nlinarith [sq_nonneg (center (cosv α)).2.1.re, sq_nonneg (center (cosv α)).2.1.im]
  obtain ⟨p, hp, -⟩ := exists_liftH_eq hQ hc2
  refine ⟨_, fun i => ofL (face (cosv α) i), fun i => ofL (vert (cosv α) i), fun i => ⟨?_, ?_, ?_⟩,
    fun e => ?_, fun i j hij => ⟨?_, ?_⟩, rfl, p, ?_⟩
  · rw [form_eq, toL_ofL, Bf_face_self hS, neg_neg]
  · rw [form_eq, toL_ofL, Bf_vert_vert hS.diag hS.det hS.pos, coshL_self hS.diag hS.det, neg_neg]
  · rw [form_eq, toL_ofL, toL_ofL]
    exact neg_neg_of_pos (Bf_vert_self_face_pos hS i)
  · rw [form_eq, toL_ofL, toL_ofL, Bf_face hS.diag hS.det hS.pos]
    fin_cases e <;> rfl
  · rw [form_eq, toL_ofL, toL_ofL, Bf_vert_face hS.diag hS.det hS.pos, if_neg hij, neg_zero]
  · rw [form_eq, toL_ofL, toL_ofL, Bf_vert_vert hS.diag hS.det hS.pos]
    exact neg_le_neg (one_le_coshL hS hij)
  · have h1 : ∀ i, 0 ≤ Bf (vert (cosv α) i) (liftH p) := fun i => by
      rw [hp, Bf_comm, Bf_smul_left, Bf_comm]
      exact mul_nonneg (inv_nonneg.2 hc2.le) (Bf_vert_center hS i).le
    have h2 : ∀ k, 0 ≤ Bf (face (cosv α) k) (liftH p) := fun k => by
      rw [hp, Bf_comm, Bf_smul_left]
      refine mul_nonneg (inv_nonneg.2 hc2.le) ?_
      have h3 : ∀ i, 0 ≤ Bf (vert (cosv α) i) (face (cosv α) k) := fun i => by
        by_cases hik : i = k
        · rw [hik]; exact (Bf_vert_self_face_pos hS k).le
        · rw [Bf_vert_face hS.diag hS.det hS.pos, if_neg hik]
      rw [center, Bf_add_left, Bf_add_left, Bf_add_left]
      exact add_nonneg (add_nonneg (add_nonneg (h3 0) (h3 1)) (h3 2)) (h3 3)
    refine ⟨Set.mem_iInter.2 fun i => ?_, Set.mem_iInter.2 fun i => ?_⟩
    · rw [mem_halfSpace, toL_ofL]; exact h2 i
    · rw [mem_halfSpace, toL_ofL]; exact h1 i

end QOU.HyperbolicVolume.TruncatedTetrahedron
