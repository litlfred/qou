import BraidKnotOctonion.AJFiveTwoRoot
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeChord
import QOU.Transcendental.BraidKnotOctonion.VolumeConjectureFigureEightBorromean
import QOU.Transcendental.MassTheory.FiveTwoVolume.PhaseVolume
import QOU.Transcendental.MassTheory.FiveTwoVolume.PolyZero
import QOU.Transcendental.MassTheory.FiveTwoVolume.RemainderBound
import QOU.Transcendental.MassTheory.FiveTwoVolume.SaddleExists
import QOU.Transcendental.MassTheory.FiveTwoVolume.SingleSum
import QOU.Transcendental.MassTheory.FiveTwoVolume.TrefoilGrowth

/-!
# The growth of the Kashaev invariant of `5₂`

Archimedean step: T3 fiveTwo_growth
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset Filter Topology QCalculus.Rogers QOU.BraidKnot.AJFiveTwo QOU.Knot.FiveTwoVolume QOU.Knot.FigureEightVolume ComplexConjugate

/-- **The growth with its power of `N`**: `|⟨5₂⟩_N| / (N^{3/2} e^{N Vol(5₂)/2π})` has a positive limit.

With `S = Σ (q)_l² (q⁻¹)_l`, `N² q ⟨5₂⟩_N = S (T - φ) + E`. Here `|S| ~ C N² e^{N Vol/2π}`, `|T| ~ N^{3/2}` is the invariant of the trefoil knot,
`|φ| ≤ N`, and `|E| ≤ 2 N⁵ ⟨4₁⟩_N` is exponentially smaller, because the volume of the figure-eight knot is smaller. -/
theorem fiveTwo_growth : ∃ C : ℝ, 0 < C ∧ Tendsto (fun N : ℕ => ‖coloredJones52 (cexp (2 * Real.pi * I / N)) N‖ /
    ((N : ℝ) ^ (3 / 2 : ℝ) * Real.exp (N * (VOL_5_2 / (2 * Real.pi))))) atTop (𝓝 C) := by
  have hπ := Real.pi_pos
  obtain ⟨t, η, h1, h2, hη, hX, hc, hs⟩ := exists_saddle
  obtain ⟨K, hK, c, hcn, hlim⟩ := single_sum_limit h1 h2 hη hX hs
  have hv : (phase (t + η * I)).re = VOL_5_2 / (2 * Real.pi) := by
    rw [eq_div_iff (by positivity), mul_comm]; exact two_pi_re_phase h1 h2 hη hX hc hs
  obtain ⟨v, hv'⟩ : ∃ v, v = VOL_5_2 / (2 * Real.pi) := ⟨_, rfl⟩
  obtain ⟨w, hw'⟩ : ∃ w, w = VOL_4_1 / (2 * Real.pi) := ⟨_, rfl⟩
  have hwv : w < v := by rw [hv', hw']; exact div_lt_div_of_pos_right QOU.Knot.FiveTwoVolumeChord.VOL_4_1_lt_VOL_5_2 (by positivity)
  rw [← hv'] at hv ⊢
  -- the remainder
  have H : ∀ N : ℕ, ∃ φ : ℂ, N ≠ 0 → ‖φ‖ ≤ N ∧ ‖(N : ℂ) ^ 2 * (cexp (2 * Real.pi * I / N) * coloredJones52 (cexp (2 * Real.pi * I / N)) N) -
      poly N 0 * (∑ j ∈ range N, poch (cexp (2 * Real.pi * I / N)) (cexp (2 * Real.pi * I / N)) j - φ)‖ ≤ 2 * N ^ 5 * kashaev N := fun N => by
    rcases eq_or_ne N 0 with rfl | hN
    · exact ⟨0, fun h => absurd rfl h⟩
    obtain ⟨φ, a1, a2⟩ := remainder_bound hN rfl
    refine ⟨φ, fun _ => ⟨a1, ?_⟩⟩
    rw [coloredJones52_root (isPrimitiveRoot_exp N hN).pow_eq_one hN, poly_zero_eq N rfl]
    refine a2.trans (le_of_eq ?_)
    congr 1
    rw [volume_conjecture_figureEight_borromean.1 N]
    refine sum_congr rfl fun l _ => ?_
    rw [poch, norm_prod, ← prod_pow, ← Ico_add_one_right_eq_Icc, prod_Ico_eq_prod_range]
    refine prod_congr (by simp) fun k _ => ?_
    rw [kashaevRoot, ← pow_succ', add_comm 1 k]
  choose φ hφ using H
  let q : ℕ → ℂ := fun N => cexp (2 * Real.pi * I / N)
  let T : ℕ → ℂ := fun N => ∑ j ∈ range N, poch (q N) (q N) j
  let P : ℕ → ℝ := fun N => (N : ℝ) ^ (3 / 2 : ℝ)
  -- the single sum
  have hS : Tendsto (fun N : ℕ => ‖poly N 0‖ / (N ^ 2 * Real.exp (N * v))) atTop (𝓝 ‖K‖) := by
    refine hlim.norm.congr' ?_
    filter_upwards [eventually_ne_atTop 0] with N hN
    have hN0 : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
    have hcs : ‖c N‖ = √(N : ℝ) := by rw [← hcn N hN, Real.sqrt_sq (norm_nonneg _)]
    have e2 : ‖c N ^ 3 * ((√N : ℝ) : ℂ) * cexp (N * phase (t + η * I))‖ = N ^ 2 * Real.exp (N * v) := by
      rw [norm_mul, norm_mul, norm_pow, hcs, norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _), norm_exp, ← ofReal_natCast, re_ofReal_mul, hv,
        ← pow_succ, show 3 + 1 = 2 * 2 by norm_num, pow_mul, Real.sq_sqrt hN0.le]
    rw [norm_div, e2]
  -- the trefoil factor
  have hP : Tendsto (fun N : ℕ => (N : ℝ) / P N) atTop (𝓝 0) := by
    have := (tendsto_rpow_neg_atTop (show (0 : ℝ) < 1 / 2 by norm_num)).comp tendsto_natCast_atTop_atTop (α := ℕ)
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
    simp only [Function.comp, P]
    rw [show (-(1 / 2) : ℝ) = 1 - 3 / 2 by norm_num, Real.rpow_sub hN0, Real.rpow_one]
  have hT : Tendsto (fun N : ℕ => ‖T N - φ N‖ / P N) atTop (𝓝 1) := by
    have h3 : Tendsto (fun N : ℕ => ‖T N - φ N‖ / P N - ‖T N‖ / P N) atTop (𝓝 0) := by
      refine squeeze_zero_norm' ?_ hP
      filter_upwards [eventually_gt_atTop 0] with N hN
      have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
      have hp : 0 < P N := Real.rpow_pos_of_pos hN0 _
      rw [← sub_div, Real.norm_eq_abs, abs_div, abs_of_pos hp]
      refine div_le_div_of_nonneg_right (((abs_norm_sub_norm_le _ _).trans (le_of_eq ?_)).trans (hφ N hN.ne').1) hp.le
      rw [sub_sub_cancel_left, norm_neg]
    have h4 := h3.add tendsto_norm_strange
    rw [zero_add] at h4
    exact h4.congr fun N => sub_add_cancel _ _
  -- the error term
  have hE : Tendsto (fun N : ℕ => 2 * N ^ 5 * kashaev N / (N ^ 2 * Real.exp (N * v) * P N)) atTop (𝓝 0) := by
    have a := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 3).comp (tendsto_natCast_atTop_atTop.const_mul_atTop (sub_pos.2 hwv))).const_mul
      (2 * Real.exp 4 * ((v - w) ^ 3)⁻¹)
    rw [mul_zero] at a
    have b := volume_conjecture_figureEight_borromean.2.2.2.1
    refine squeeze_zero' ?_ ?_ a
    · filter_upwards with N
      have : 0 ≤ kashaev N := by
        rw [volume_conjecture_figureEight_borromean.1 N]; positivity
      have := Real.rpow_nonneg (Nat.cast_nonneg (α := ℝ) N) (3 / 2 : ℝ)
      simp only [P]; positivity
    · filter_upwards [eventually_ge_atTop 36] with N hN
      have hN0 : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
      have hp : 0 < P N := Real.rpow_pos_of_pos hN0 _
      have hk : kashaev N ≤ Real.exp 4 * P N * Real.exp (N * w) := by
        rcases le_or_gt (kashaev N) 0 with h | h
        · exact h.trans (by positivity)
        · have e : Real.exp 4 * P N * Real.exp (N * w) = Real.exp (4 + 3 / 2 * Real.log N + N * w) := by
            simp only [P]; rw [Real.rpow_def_of_pos hN0, ← Real.exp_add, ← Real.exp_add, mul_comm (Real.log N)]
          rw [e, ← Real.log_le_iff_le_exp h]
          have := (b N hN).2
          have e2 : N * (2 * ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) / (2 * Real.pi) = N * w := by rw [hw', VOL_4_1]; ring
          rw [e2] at this; linarith
      have hd : 0 < v - w := sub_pos.2 hwv
      simp only [Function.comp]
      rw [div_le_iff₀ (by positivity)]
      have e3 : Real.exp (-((v - w) * N)) * Real.exp (N * v) = Real.exp (N * w) := by rw [← Real.exp_add]; congr 1; ring
      calc 2 * (N : ℝ) ^ 5 * kashaev N ≤ 2 * N ^ 5 * (Real.exp 4 * P N * Real.exp (N * w)) := by gcongr
        _ = _ := by rw [← e3]; field_simp
  refine ⟨‖K‖, norm_pos_iff.2 hK, ?_⟩
  have hM := hS.mul hT
  rw [mul_one] at hM
  have hdiff : Tendsto (fun N : ℕ => ‖coloredJones52 (q N) N‖ / (P N * Real.exp (N * v)) -
      ‖poly N 0‖ / (N ^ 2 * Real.exp (N * v)) * (‖T N - φ N‖ / P N)) atTop (𝓝 0) := by
    refine squeeze_zero_norm' ?_ hE
    filter_upwards [eventually_gt_atTop 0] with N hN
    have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
    have hp : 0 < P N := Real.rpow_pos_of_pos hN0 _
    have hq : ‖q N‖ = 1 := (isPrimitiveRoot_exp N hN.ne').norm'_eq_one hN.ne'
    have hD : 0 < N ^ 2 * Real.exp (N * v) * P N := by positivity
    have e : ‖coloredJones52 (q N) N‖ / (P N * Real.exp (N * v)) - ‖poly N 0‖ / (N ^ 2 * Real.exp (N * v)) * (‖T N - φ N‖ / P N) =
        (‖(N : ℂ) ^ 2 * (q N * coloredJones52 (q N) N)‖ - ‖poly N 0 * (T N - φ N)‖) / (N ^ 2 * Real.exp (N * v) * P N) := by
      rw [norm_mul, norm_mul, norm_mul, hq, norm_pow, Complex.norm_natCast]
      field_simp
    rw [e, Real.norm_eq_abs, abs_div, abs_of_pos hD]
    exact div_le_div_of_nonneg_right ((abs_norm_sub_norm_le _ _).trans (hφ N hN.ne').2) hD.le
  simpa using hdiff.add hM

end QOU.Mass.FiveTwoVolume
