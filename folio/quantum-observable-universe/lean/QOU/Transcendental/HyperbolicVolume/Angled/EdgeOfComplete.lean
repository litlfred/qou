import QOU.Core.AngledGluingCorner
import QOU.Transcendental.HyperbolicVolume.Angled.LogShape

/-!
# The completeness equations contain the edge equations

A small curve around a vertex of a link is a closed normal curve, and its holonomy is the sum of the
logarithms of the shapes around an edge. For an angle structure the imaginary part of this sum is
`2π`. So the edge equation follows if the exponential of the sum is `1`.

Archimedean step: T3 edgeEquations_of_completenessEquations
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- **The completeness equations, for all closed normal curves, give the edge equations.** -/
theorem edgeEquations_of_completenessEquations {n : ℕ} {G : Gluing n} (h : G.WellFormed)
    {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p)
    (hH : CompletenessEquations G (shape p)) : EdgeEquations G (shape p) := by
  intro φ hφ
  obtain ⟨e, rfl⟩ : ∃ e : ProperSide n, cornerFlag e.1 = φ := by
    have : ∀ k l : Fin 4, k ≠ l → ∃ v m, v ≠ m ∧ rotFace v m = k ∧
        rotFace v (rotFace v m) = l := by decide
    obtain ⟨i, k, l⟩ := φ
    obtain ⟨v, m, hv, rfl, rfl⟩ := this k l hφ
    exact ⟨⟨(i, v, m), hv⟩, rfl⟩
  set N := Function.minimalPeriod (aroundSide h) e with hN
  have hN0 : 0 < N := by
    rw [hN, minimalPeriod_aroundSide]
    exact Function.minimalPeriod_pos_of_mem_periodicPts ((G.next_injective h).mem_periodicPts _)
  -- the curve around the vertex
  have hw : ∀ j, walk (step G) (rot (rot e.1)) (fun _ => false) j =
      rot (rot ((aroundSide h)^[j] e).1) := fun j => by
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [walk, ih, Function.iterate_succ_apply']
      simp only [step, exitSide, aroundSide, Bool.false_eq_true, if_false, rot_rot_rot]
  have hd := rot_ne (rot_ne e.2)
  obtain ⟨s, hs, hj⟩ := exists_curve h hd (b := fun _ => false) hN0 (by
    rw [hw, hN, Function.iterate_minimalPeriod])
  have h1 := hH s N hs
  rw [edgeSum_cornerFlag h, ← hN]
  have h2 : holonomy (fun x => Complex.log (shape p x)) s N =
      -∑ j ∈ Finset.range N, Complex.log (shape p (sideKey ((aroundSide h)^[j] e).1)) := by
    rw [holonomy, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j hj' => ?_
    rw [hj j (Finset.mem_range.1 hj'), segOf_turn, segOf_corner, hw]
    simp only [sgn, exitSide, Bool.not_false, if_true, Bool.false_eq_true, if_false, rot_rot_rot,
      neg_smul, one_smul]
  rw [h2, Complex.exp_neg, inv_eq_one] at h1
  have h3 := hp.sum_around h e
  rw [← hN] at h3
  have h4 : ∑ j ∈ Finset.range N, Complex.log (shape p (sideKey ((aroundSide h)^[j] e).1)) =
      ((∑ j ∈ Finset.range N, (logSin p ((sideKey ((aroundSide h)^[j] e).1).1,
        (sideKey ((aroundSide h)^[j] e).1).2 + 1) - logSin p ((sideKey ((aroundSide h)^[j] e).1).1,
          (sideKey ((aroundSide h)^[j] e).1).2 + 2)) : ℝ) : ℂ) + 2 * Real.pi * Complex.I := by
    rw [Finset.sum_congr rfl fun j _ => log_shape hp _, Finset.sum_add_distrib, ← Finset.sum_mul,
      ← Complex.ofReal_sum, ← Complex.ofReal_sum, h3]
    push_cast
    ring
  rw [h4] at h1 ⊢
  rw [Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one, ← Complex.ofReal_exp] at h1
  rw [Real.exp_eq_one_iff _ |>.1 (Complex.ofReal_eq_one.1 h1), Complex.ofReal_zero, zero_add]

end QOU.HyperbolicVolume.Angled
