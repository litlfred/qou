import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Cusp.PartialStraight
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IsCompactCorner

/-!
# The size of the minors of a straight simplex with an ideal vertex

Archimedean step: T1 straightPt_cusp_bounds
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex QOU.Core.StraightPoint

/-- **Near an ideal vertex** the height of a straight simplex is at least a constant times the square root of the barycentric distance, and the
`2 × 2` minors of the derivative are bounded by the inverse height. -/
theorem straightPt_cusp_bounds {n : ℕ} {v : Fin (n + 1) → Fin 3 → ℝ} (hv : ∀ j : Fin n, 0 < v j.succ 2) :
    ∃ m C : ℝ, 0 < m ∧ 0 ≤ C ∧ ∀ q ∈ corner ℝ n \ {0}, m * ∑ j, q j ≤ rad v q ∧ 0 < rad v q ∧
      ∀ j k i i', |fderiv ℝ (straightPt v) q (Pi.single j 1) i * fderiv ℝ (straightPt v) q (Pi.single k 1) i' -
        fderiv ℝ (straightPt v) q (Pi.single j 1) i' * fderiv ℝ (straightPt v) q (Pi.single k 1) i| * straightPt v q 2 ≤ C := by
  obtain ⟨m, hm, hmv⟩ : ∃ m : ℝ, 0 < m ∧ ∀ j : Fin n, m ≤ v j.succ 2 ^ 2 := by
    rcases isEmpty_or_nonempty (Fin n) with h | h
    · exact ⟨1, one_pos, fun j => h.elim j⟩
    · obtain ⟨j, hj⟩ := Finite.exists_min fun j : Fin n => v j.succ 2 ^ 2
      exact ⟨_, by have := hv j; positivity, hj⟩
  have hsum : ∀ q ∈ corner ℝ n \ {0}, 0 < ∑ j, q j := fun q hq => by
    refine (Finset.sum_nonneg fun j _ => hq.1.1 j).lt_of_ne fun e => hq.2 (funext fun j => ?_)
    exact (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hq.1.1 j).1 e.symm j (Finset.mem_univ j)
  have hrad : ∀ q ∈ corner ℝ n \ {0}, m * ∑ j, q j ≤ rad v q := fun q hq => by
    rw [rad_eq, Fin.sum_univ_succ, Finset.mul_sum]
    refine le_add_of_nonneg_of_le (mul_nonneg (baryCoord_nonneg hq.1 0) (by positivity)) (Finset.sum_le_sum fun j _ => ?_)
    show m * q j ≤ q j * _
    rw [mul_comm]
    exact mul_le_mul_of_nonneg_left (by nlinarith [hmv j, sq_nonneg (v j.succ 0 - meanCoord v q 0), sq_nonneg (v j.succ 1 - meanCoord v q 1)]) (hq.1.1 j)
  -- twice the height times the partial derivatives of the height
  let R : Fin n → (Fin n → ℝ) → ℝ := fun j q => (v j.succ 0 ^ 2 + v j.succ 1 ^ 2 + v j.succ 2 ^ 2 - (v 0 0 ^ 2 + v 0 1 ^ 2 + v 0 2 ^ 2)) -
    2 * meanCoord v q 0 * (v j.succ 0 - v 0 0) - 2 * meanCoord v q 1 * (v j.succ 1 - v 0 1)
  have hbc : ∀ k, Continuous fun q : Fin n → ℝ => meanCoord v q k := fun k => by
    refine continuous_finset_sum _ fun i _ => Continuous.mul ?_ continuous_const
    refine Fin.cases ?_ (fun j => ?_) i
    · show Continuous fun q : Fin n → ℝ => 1 - ∑ j, q j
      fun_prop
    · exact continuous_apply j
  have hR : ∀ j, Continuous (R j) := fun j =>
    (continuous_const.sub ((continuous_const.mul (hbc 0)).mul continuous_const)).sub ((continuous_const.mul (hbc 1)).mul continuous_const)
  have hD : ∃ K : ℝ, 0 ≤ K ∧ ∀ q ∈ corner ℝ n, ∀ j, |R j q| ≤ K := by
    have h1 : ∀ j, ∃ K, ∀ q ∈ corner ℝ n, ‖R j q‖ ≤ K := fun j => (isCompact_corner n).exists_bound_of_continuousOn (hR j).continuousOn
    choose K hK using h1
    exact ⟨∑ j, |K j|, Finset.sum_nonneg fun j _ => abs_nonneg _, fun q hq j => (hK j q hq).trans ((le_abs_self _).trans
      (Finset.single_le_sum (f := fun j => |K j|) (fun j _ => abs_nonneg _) (Finset.mem_univ j)))⟩
  obtain ⟨K, hK0, hK⟩ := hD
  let d : ℝ := ∑ j : Fin n, (|v j.succ 0 - v 0 0| + |v j.succ 1 - v 0 1|)
  have hd : ∀ j : Fin n, |v j.succ 0 - v 0 0| ≤ d ∧ |v j.succ 1 - v 0 1| ≤ d := fun j => by
    have := Finset.single_le_sum (f := fun j : Fin n => |v j.succ 0 - v 0 0| + |v j.succ 1 - v 0 1|) (fun j _ => by positivity) (Finset.mem_univ j)
    exact ⟨(le_add_of_nonneg_right (abs_nonneg _)).trans this, (le_add_of_nonneg_left (abs_nonneg _)).trans this⟩
  have hd0 : 0 ≤ d := Finset.sum_nonneg fun j _ => by positivity
  -- the heights are bounded
  obtain ⟨T, hT⟩ : ∃ T, ∀ q ∈ corner ℝ n, ‖straightPt v q 2‖ ≤ T := by
    refine (isCompact_corner n).exists_bound_of_continuousOn (Continuous.continuousOn ?_)
    refine Real.continuous_sqrt.comp ((Continuous.sub ?_ ((hbc 0).pow 2)).sub ((hbc 1).pow 2))
    refine continuous_finset_sum _ fun i _ => Continuous.mul ?_ continuous_const
    refine Fin.cases ?_ (fun j => ?_) i
    · show Continuous fun q : Fin n → ℝ => 1 - ∑ j, q j
      fun_prop
    · exact continuous_apply j
  refine ⟨m, 2 * d * d * |T| + d * K, hm, by positivity, fun q hq => ⟨hrad q hq, (mul_pos hm (hsum q hq)).trans_le (hrad q hq), fun j k i i' => ?_⟩⟩
  have hr : 0 < rad v q := (mul_pos hm (hsum q hq)).trans_le (hrad q hq)
  have ht : 0 < straightPt v q 2 := Real.sqrt_pos.2 hr
  have htT : straightPt v q 2 ≤ |T| := (le_abs_self _).trans ((hT q hq.1).trans (le_abs_self _))
  -- the entries
  have hz : ∀ j (i : Fin 3), i ≠ 2 → |fderiv ℝ (straightPt v) q (Pi.single j 1) i| ≤ d := fun j i hi => by
    obtain ⟨e0, e1, -⟩ := fderiv_straightPt hr j
    fin_cases i
    · show |fderiv ℝ (straightPt v) q (Pi.single j 1) 0| ≤ d
      rw [e0]; exact (hd j).1
    · show |fderiv ℝ (straightPt v) q (Pi.single j 1) 1| ≤ d
      rw [e1]; exact (hd j).2
    · exact absurd rfl hi
  have h2 : ∀ j, |fderiv ℝ (straightPt v) q (Pi.single j 1) 2| * straightPt v q 2 ≤ K / 2 := fun j => by
    obtain ⟨-, -, e2⟩ := fderiv_straightPt hr j
    have h3 := hK q hq.1 j
    rw [show R j q = _ from e2.symm, abs_mul, abs_of_pos (mul_pos two_pos ht)] at h3
    linarith
  have key : ∀ a b c e : ℝ, |a * b - c * e| ≤ |a| * |b| + |c| * |e| := fun a b c e => by
    rw [← abs_mul, ← abs_mul]; exact abs_sub _ _
  have hdK : 0 ≤ d * K := mul_nonneg hd0 hK0
  have hdT : 0 ≤ 2 * d * d * |T| := by positivity
  by_cases h22 : i = 2 ∧ i' = 2
  · rw [h22.1, h22.2, mul_comm (fderiv ℝ (straightPt v) q (Pi.single j 1) 2), mul_comm, sub_self, abs_zero, mul_zero]; positivity
  refine (mul_le_mul_of_nonneg_right (key _ _ _ _) ht.le).trans ?_
  by_cases hi : i = 2 <;> by_cases hi' : i' = 2
  · exact absurd ⟨hi, hi'⟩ h22
  · subst hi
    have a1 := mul_le_mul (h2 j) (hz k i' hi') (abs_nonneg _) (by linarith)
    have a2 := mul_le_mul (h2 k) (hz j i' hi') (abs_nonneg _) (by linarith)
    nlinarith
  · subst hi'
    have a1 := mul_le_mul (h2 k) (hz j i hi) (abs_nonneg _) (by linarith)
    have a2 := mul_le_mul (h2 j) (hz k i hi) (abs_nonneg _) (by linarith)
    nlinarith
  · have a1 := mul_le_mul (hz j i hi) (hz k i' hi') (abs_nonneg _) hd0
    have a2 := mul_le_mul (hz j i' hi') (hz k i hi) (abs_nonneg _) hd0
    have a3 := mul_le_mul (add_le_add a1 a2) htT ht.le (by positivity)
    nlinarith

end QOU.HyperbolicVolume.Neumann
