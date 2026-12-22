import QOU.Transcendental.Observations.QCltFMN.ComplexMGFEqExpNear
import QOU.Transcendental.Observations.QCltFMN.NormSerSubLe
import QOU.Transcendental.Observations.QCltFMN.RateEq

/-!
# `QCltFMN`, step 10 of 12: `norm_charFun_sub_le_rate`

Part of the proof of Féray–Méliot–Nikeghbali, Corollary 30; overview in
`QOU.Transcendental.Observations.QCltFMN`.

Archimedean step: T3 `norm_charFun_sub_le_rate`
-/

namespace QOU.Observations.QCltFMN

open MeasureTheory ProbabilityTheory Filter Topology Set
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltEsseenCharFun

variable {μ : Measure ℝ} {N D A : ℝ}

/-- The characteristic function of the normalised law differs from the Gaussian one by at most
`(22/5)·rate·|t|³·e^(−t²/4)` for `|t| ≤ 1/(20·rate)`. -/
theorem norm_charFun_sub_le_rate [IsProbabilityMeasure μ] (h : HasMGFNearZero μ)
    (hcent : ∫ x, x ∂μ = 0) (hvar : 0 < variance id μ) (hN : 0 < N) (hD : 0 < D) (hA : 0 < A)
    (hcum : UniformCumulantBound μ N D A) {t : ℝ}
    (ht : |t| ≤ 1 / (20 * rate (variance id μ) N D A)) :
    ‖charFun μ (t / √(variance id μ)) - (Real.exp (-t ^ 2 / 2) : ℂ)‖
      ≤ 22 / 5 * rate (variance id μ) N D A * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := by
  set V := variance id μ with hV
  set σ := √V with hσ
  have hσpos : 0 < σ := Real.sqrt_pos.2 hvar
  have hσsq : σ ^ 2 = V := Real.sq_sqrt hvar.le
  have hr : rate V N D A = N * D ^ 2 * A ^ 3 / σ ^ 3 := rate_eq hvar hN hD
  set B := rate V N D A with hB
  have hBpos : 0 < B := by rw [hr]; positivity
  set z : ℂ := ((t / σ : ℝ) : ℂ) * Complex.I with hz
  have hnz : ‖z‖ = |t| / σ := by
    rw [hz, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_div,
      abs_of_pos hσpos]
  have hVle : V ≤ 2 * (N * D) * A ^ 2 := by
    have := hcum 2 le_rfl
    rw [cumulant_two_near h hcent, abs_of_pos hvar] at this
    norm_num at this
    linarith
  have hx : 2 * D * A * ‖z‖ ≤ 1 / 5 := by
    have h1 : |t| * (20 * B) ≤ 1 := by rwa [le_div_iff₀ (by positivity)] at ht
    rw [hr] at h1
    have h2 : |t| * (20 * (N * D ^ 2 * A ^ 3)) ≤ σ ^ 3 := by
      have e : |t| * (20 * (N * D ^ 2 * A ^ 3 / σ ^ 3))
          = |t| * (20 * (N * D ^ 2 * A ^ 3)) / σ ^ 3 := by ring
      rwa [e, div_le_one (by positivity)] at h1
    have h3 : σ ^ 3 ≤ 2 * (N * D) * A ^ 2 * σ := by
      rw [show σ ^ 3 = σ ^ 2 * σ by ring, hσsq]
      exact mul_le_mul_of_nonneg_right hVle hσpos.le
    have h4 : (10 * (|t| * D * A)) * (2 * (N * D) * A ^ 2) ≤ σ * (2 * (N * D) * A ^ 2) := by
      nlinarith
    have h5 := le_of_mul_le_mul_right h4 (by positivity)
    rw [hnz, show 2 * D * A * (|t| / σ) = 2 * (|t| * D * A) / σ by ring, div_le_iff₀ hσpos]
    linarith
  have he : Real.exp 1 < 2.7182818286 := Real.exp_one_lt_d9
  have hx0 : 0 ≤ 2 * D * A * ‖z‖ := by positivity
  have hex : Real.exp 1 * (2 * D * A * ‖z‖) ≤ 0.544 := by
    have := mul_le_mul he.le hx hx0 (by norm_num)
    refine this.trans (by norm_num)
  have hR := norm_ser_sub_le h hcent hN hD hA hcum (z := z) (by linarith)
  set R := (ser μ).sum z - ((V / 2 : ℝ) : ℂ) * z ^ 2 with hRdef
  have hRC : ‖R‖ ≤ 22 / 5 * B * |t| ^ 3 := by
    refine hR.trans ?_
    have e : N / (4 * D) * (2 * D * A * ‖z‖) ^ 3 = 2 * B * |t| ^ 3 := by
      rw [hnz, hr]; field_simp; ring
    rw [e, div_le_iff₀ (by linarith)]
    have hp : 0 ≤ B * |t| ^ 3 := by positivity
    nlinarith
  have hball : z ∈ Metric.ball (0 : ℂ) (rad D A) := by
    rw [mem_ball_zero_iff, rad, lt_div_iff₀ (by have := Real.exp_pos 1; positivity)]
    calc ‖z‖ * (2 * Real.exp 1 * D * A) = Real.exp 1 * (2 * D * A * ‖z‖) := by ring
      _ < 1 := by linarith
  have hre : z.re = 0 := by rw [hz]; simp
  have hM := complexMGF_eq_exp_near h hD hA hcum hball hre
  have hquad : ((V / 2 : ℝ) : ℂ) * z ^ 2 = ((-t ^ 2 / 2 : ℝ) : ℂ) := by
    rw [hz, mul_pow, Complex.I_sq, ← Complex.ofReal_pow, mul_neg_one, mul_neg,
      ← Complex.ofReal_mul, ← Complex.ofReal_neg]
    congr 1
    rw [div_pow, hσsq]; field_simp
  have hsum : (ser μ).sum z = ((-t ^ 2 / 2 : ℝ) : ℂ) + R := by rw [hRdef, hquad]; ring
  rw [← complexMGF_id_mul_I, ← hz, hM, hsum, Complex.exp_add, ← Complex.ofReal_exp,
    show (Real.exp (-t ^ 2 / 2) : ℂ) * Complex.exp R - (Real.exp (-t ^ 2 / 2) : ℂ)
      = (Real.exp (-t ^ 2 / 2) : ℂ) * (Complex.exp R - 1) by ring,
    norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
  have hexpR : ‖Complex.exp R - 1‖ ≤ ‖R‖ * Real.exp ‖R‖ := by
    simpa using Complex.norm_exp_sub_sum_le_norm_mul_exp R 1
  have hR4 : ‖R‖ ≤ t ^ 2 / 4 := by
    have h1 : |t| * (20 * B) ≤ 1 := by rwa [le_div_iff₀ (by positivity)] at ht
    calc ‖R‖ ≤ 22 / 5 * B * |t| ^ 3 := hRC
      _ = 22 / 100 * (|t| * (20 * B)) * |t| ^ 2 := by ring
      _ ≤ 22 / 100 * 1 * |t| ^ 2 := by gcongr
      _ ≤ t ^ 2 / 4 := by rw [sq_abs]; nlinarith [sq_nonneg t]
  calc Real.exp (-t ^ 2 / 2) * ‖Complex.exp R - 1‖
      ≤ Real.exp (-t ^ 2 / 2) * (22 / 5 * B * |t| ^ 3 * Real.exp (t ^ 2 / 4)) := by
        refine mul_le_mul_of_nonneg_left (hexpR.trans ?_) (Real.exp_pos _).le
        gcongr
    _ = 22 / 5 * B * |t| ^ 3 * (Real.exp (-t ^ 2 / 2) * Real.exp (t ^ 2 / 4)) := by ring
    _ = _ := by rw [← Real.exp_add]; ring_nf

end QOU.Observations.QCltFMN
