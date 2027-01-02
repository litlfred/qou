import QOU.Core.AngledGluingCorner

/-!
# The curve around an edge

An edge of the gluing ends at a vertex of the links. A small curve around this vertex cuts off, in every triangle, the corner at the edge, and always on
its right. So its holonomy is minus the sum around the edge (`exists_curve_around`).
-/

set_option autoImplicit false

namespace QOU.Core.AngledGluing

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} {G : Gluing n}

/-- **A closed normal curve around an edge**: its holonomy is minus the sum around the edge. -/
theorem exists_curve_around (h : G.WellFormed) {φ : Flag n} (hφ : φ.2.1 ≠ φ.2.2) :
    ∃ (s : ℕ → Seg n) (N : ℕ), IsClosedCurve G s N ∧
      ∀ {M : Type*} [AddCommGroup M] (x : Fin n × Fin 3 → M), holonomy x s N = -edgeSum G x φ := by
  obtain ⟨e, rfl⟩ : ∃ e : ProperSide n, cornerFlag e.1 = φ := by
    have : ∀ k l : Fin 4, k ≠ l → ∃ v m, v ≠ m ∧ rotFace v m = k ∧
        rotFace v (rotFace v m) = l := by decide
    obtain ⟨i, k, l⟩ := φ
    obtain ⟨v, m, hv, rfl, rfl⟩ := this k l hφ
    exact ⟨⟨(i, v, m), hv⟩, rfl⟩
  set N := Function.minimalPeriod (aroundSide h) e with hN
  have hN0 : 0 < N := by
    rw [hN, minimalPeriod_aroundSide]
    exact minimalPeriod_pos h _
  have hw : ∀ j, walk (step G) (rot (rot e.1)) (fun _ => false) j =
      rot (rot ((aroundSide h)^[j] e).1) := fun j => by
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [walk, ih, Function.iterate_succ_apply']
      simp only [step, exitSide, aroundSide, Bool.false_eq_true, if_false, rot_rot_rot]
  obtain ⟨s, hs, hj⟩ := exists_curve h (rot_ne (rot_ne e.2)) (b := fun _ => false) hN0 (by
    rw [hw, hN, Function.iterate_minimalPeriod])
  refine ⟨s, N, hs, fun x => ?_⟩
  rw [edgeSum_cornerFlag h, ← hN, holonomy, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun j hj' => ?_
  rw [hj j (Finset.mem_range.1 hj'), segOf_turn, segOf_corner, hw]
  simp only [sgn, exitSide, Bool.not_false, if_true, Bool.false_eq_true, if_false, rot_rot_rot,
    neg_smul, one_smul]

end QOU.Core.AngledGluing
