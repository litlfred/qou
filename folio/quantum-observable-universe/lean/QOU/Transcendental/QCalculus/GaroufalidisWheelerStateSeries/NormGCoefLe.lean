import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.Defs

/-!
# `GaroufalidisWheelerStateSeries`, step 1 of 6: `norm_gCoef_le`

One archimedean step per module; the overview is in `GaroufalidisWheelerStateSeries.lean`.

Archimedean step: T2 norm_gCoef_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- The coefficients are bounded by those at the real point `r ≥ ‖q‖`. -/
theorem norm_gCoef_le {q : ℂ} {r : ℝ} (hqr : ‖q‖ ≤ r) (hr : r < 1) (k : ℕ) :
    ‖gCoef q k‖ ≤ ‖gCoef r k‖ ∧ ‖harm q k‖ ≤ ‖harm r k‖ := by
  have r0 : 0 ≤ r := (norm_nonneg q).trans hqr
  have hp : ∀ j : ℕ, 0 < j → 0 < 1 - r ^ j ∧ 1 - r ^ j ≤ ‖1 - q ^ j‖ := fun j hj => by
    refine ⟨sub_pos.2 (pow_lt_one₀ r0 hr hj.ne'), ?_⟩
    have h1 := norm_sub_norm_le (1 : ℂ) (q ^ j)
    rw [norm_one, norm_pow] at h1
    have := pow_le_pow_left₀ (norm_nonneg q) hqr j
    linarith
  constructor
  · have hd : ‖qPochFin r r k‖ ≤ ‖qPochFin q q k‖ := by
      unfold qPochFin
      rw [norm_prod, norm_prod]
      refine Finset.prod_le_prod₀ (fun _ _ => norm_nonneg _) fun i _ => ?_
      rw [← pow_succ', ← pow_succ', show (1 : ℂ) - (r : ℂ) ^ (i + 1) = ((1 - r ^ (i + 1) : ℝ) : ℂ) by
        push_cast; ring, norm_real, Real.norm_of_nonneg (hp _ i.succ_pos).1.le]
      exact (hp _ i.succ_pos).2
    have hd0 : 0 < ‖qPochFin r r k‖ := by
      unfold qPochFin
      rw [norm_prod]
      refine Finset.prod_pos fun i _ => ?_
      rw [← pow_succ', show (1 : ℂ) - (r : ℂ) ^ (i + 1) = ((1 - r ^ (i + 1) : ℝ) : ℂ) by
        push_cast; ring, norm_real, Real.norm_of_nonneg (hp _ i.succ_pos).1.le]
      exact (hp _ i.succ_pos).1
    unfold gCoef
    simp only [norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_real,
      Real.norm_of_nonneg r0]
    gcongr
  · have e1 : harm r k = ((∑ j ∈ Finset.Icc 1 k, (1 + r ^ j) / (1 - r ^ j) : ℝ) : ℂ) := by
      unfold harm; push_cast; rfl
    have h0 : ∀ j ∈ Finset.Icc 1 k, 0 ≤ (1 + r ^ j) / (1 - r ^ j) := fun j hj =>
      div_nonneg (by positivity) (hp j (Finset.mem_Icc.1 hj).1).1.le
    rw [e1, norm_real, Real.norm_of_nonneg (Finset.sum_nonneg h0)]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j hj => ?_)
    obtain ⟨p1, p2⟩ := hp j (Finset.mem_Icc.1 hj).1
    rw [norm_div]
    have h1 := norm_add_le (1 : ℂ) (q ^ j)
    rw [norm_one, norm_pow] at h1
    have := pow_le_pow_left₀ (norm_nonneg q) hqr j
    exact div_le_div₀ (by positivity) (by linarith) p1 p2

end QOU.QCalculus.GaroufalidisWheelerFigureEight
