import BraidKnotOctonion.QHabiroTrefoil
import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevGrowth.Expansion
import QOU.Transcendental.MassTheory.FiveTwoVolume.FlatSumTrefoil
import QCalculus.RogersPolynomialTransform

/-!
# The sum of the `(q)_k` at `e^{2πi/N}` grows like `N^{3/2}`

Archimedean step: T3 tendsto_norm_strange
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset Filter Topology QCalculus.Rogers QOU.MassTheory.CrewPartialTheta QOU.BraidKnot.QHabiro MathlibExt.TorusJones

/-- `|Σ_{k<N} (q)_k| / N^{3/2} → 1` at `q = e^{2πi/N}`: the sum is the Kashaev invariant of the trefoil knot, whose expansion is known. -/
theorem tendsto_norm_strange : Tendsto (fun N : ℕ => ‖∑ k ∈ range N, poch (cexp (2 * Real.pi * I / N)) (cexp (2 * Real.pi * I / N)) k‖ /
    (N : ℝ) ^ (3 / 2 : ℝ)) atTop (𝓝 1) := by
  obtain ⟨R, hR, h⟩ := kashaev_expansion good_trefoil
  have h0 : Tendsto (fun N : ℕ => ‖R N‖ / (N : ℝ) ^ (3 / 2 : ℝ)) atTop (𝓝 0) :=
    hR.norm.div_atTop ((tendsto_rpow_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop)
  rw [tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ h0
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hNp : 0 < (N : ℝ) ^ (3 / 2 : ℝ) := Real.rpow_pos_of_pos hN' _
  obtain ⟨z, hz⟩ : ∃ z : ℂˣ, (z : ℂ) = cexp (2 * Real.pi * I / N) := ⟨Units.mk0 _ (exp_ne_zero _), rfl⟩
  have hprim : IsPrimitiveRoot (z : ℂ) N := hz ▸ isPrimitiveRoot_exp N hN.ne'
  have h1 := zagierElement_values hN z hprim.pow_eq_one
  rw [atRoot_eq zagierElement hN hprim.pow_eq_one (P := ∑ n ∈ range N, qPoch n) rfl, Polynomial.eval₂_finset_sum, zpow_one] at h1
  have h2 : ∑ n ∈ range N, (qPoch n).eval₂ (Int.castRingHom ℂ) (z : ℂ) = ∑ k ∈ range N, poch (cexp (2 * Real.pi * I / N)) (cexp (2 * Real.pi * I / N)) k := by
    refine sum_congr rfl fun n _ => ?_
    rw [← hz, qPoch, Polynomial.eval₂_finset_prod, poch]
    refine prod_congr rfl fun k _ => ?_
    simp [pow_succ']
  have h3 := h N hN z hz
  rw [← h1, h2, flatSum_trefoil] at h3
  obtain ⟨T, hT⟩ : ∃ T, T = ∑ k ∈ range N, poch (cexp (2 * Real.pi * I / N)) (cexp (2 * Real.pi * I / N)) k := ⟨_, rfl⟩
  rw [← hT] at h3 ⊢
  have n1 : ‖(z : ℂ)‖ = 1 := hprim.norm'_eq_one hN.ne'
  have n2 : ‖cexp (2 * Real.pi * I / N * ((preExp 2 3 0 : ℚ) : ℂ))‖ = 1 := by
    rw [norm_exp, show 2 * Real.pi * I / N * ((preExp 2 3 0 : ℚ) : ℂ) = ((2 * Real.pi / N * ((preExp 2 3 0 : ℚ) : ℝ) : ℝ) : ℂ) * I by push_cast; ring,
      re_ofReal_mul]; simp
  have n3 : ‖(Real.sqrt (2 * (2 : ℕ) * (3 : ℕ)) : ℂ) * ((N : ℝ) ^ (3 / 2 : ℝ) : ℝ) * cexp (-(3 * Real.pi / 4) * I) *
      (-((√3 / 6 : ℝ) : ℂ) * cexp (-(Real.pi * I * N / 12)))‖ = (N : ℝ) ^ (3 / 2 : ℝ) := by
    have e1 : ‖cexp (-(3 * Real.pi / 4) * I)‖ = 1 := by
      rw [show (-(3 * Real.pi / 4) : ℂ) = ((-(3 * Real.pi / 4) : ℝ) : ℂ) by push_cast; ring, norm_exp_ofReal_mul_I]
    have e2 : ‖cexp (-(Real.pi * I * N / 12))‖ = 1 := by
      rw [show (-(Real.pi * I * N / 12) : ℂ) = ((-(Real.pi * N / 12) : ℝ) : ℂ) * I by push_cast; ring, norm_exp_ofReal_mul_I]
    have e3 : Real.sqrt (2 * (2 : ℕ) * (3 : ℕ)) = 2 * √3 := by
      rw [show (2 * (2 : ℕ) * (3 : ℕ) : ℝ) = 2 ^ 2 * 3 by push_cast; norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
    have e4 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
    rw [norm_mul, norm_mul, norm_mul, norm_mul, norm_neg, e1, e2, norm_real, norm_real, norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _),
      Real.norm_of_nonneg hNp.le, Real.norm_of_nonneg (by positivity), e3]
    linear_combination (N : ℝ) ^ (3 / 2 : ℝ) / 3 * e4
  have n4 := congrArg norm h3
  rw [norm_mul, norm_mul, n1, n2, one_mul, one_mul] at n4
  rw [Real.dist_eq, div_sub_one hNp.ne', abs_div, abs_of_pos hNp]
  refine div_le_div_of_nonneg_right ?_ hNp.le
  rw [n4]; nth_rw 2 [← n3]
  refine (abs_norm_sub_norm_le _ _).trans (le_of_eq ?_)
  rw [add_sub_cancel_right]

end QOU.Mass.FiveTwoVolume
