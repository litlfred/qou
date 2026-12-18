import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Probability.Moments.ComplexMGF
import Mathlib.Analysis.Analytic.OfScalars
import QOU.Transcendental.Observations.QCltBerryEsseenCited

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The characteristic function of a law with uniform cumulant bounds

Let `μ` be a probability law on `ℝ` with `e^{tx}` integrable for every `t`, centred, with
`Var μ > 0`, satisfying the Féray–Méliot–Nikeghbali uniform cumulant bound
(`QCltBerryEsseenCited.UniformCumulantBound μ N D A`):
`|κ_r| ≤ N r^{r−2} (2D)^{r−1} A^r` for `r ≥ 2`.

* `eventually_hasSum_cgf`: near `0`, `cgf(t) = Σ (κ_n/n!) tⁿ` (Mathlib's
  `AnalyticAt.hasFPowerSeriesAt` applied to `analyticAt_cgf`).
* `abs_cc_le`: `|κ_n/n!| ≤ N/(2D)·(2eDA)ⁿ` for `n ≥ 2` (from `nⁿ/n! ≤ eⁿ`).
* `le_radius_ser`: the complex series `Σ (κ_n/n!) zⁿ` has radius `≥ 1/(2eDA)`.
* **`complexMGF_eq_exp_ser`**: `𝔼[e^{zX}] = exp(Σ (κ_n/n!) zⁿ)` on the whole disc
  `|z| < 1/(2eDA)`, by the identity theorem (both sides are analytic there and agree on a real
  neighbourhood of `0`).
* `complexMGF_eq_exp_quad`: for `|z| ≤ 1/(4eDA)`, `𝔼[e^{zX}] = exp(Var·z²/2 + R)` with
  `|R| ≤ (N/D)(2eDA|z|)³`.
* **`norm_charFun_sub_le`**: with `σ = √Var` and `C₀ = (N/D)(2eDA/σ)³`, for `|t| ≤ 1/(4C₀)`,
  `|φ_μ(t/σ) − e^{−t²/2}| ≤ C₀ |t|³ e^{−t²/4}`.

In FMN's normalisation `σ² = σ̃² N D` this is `C₀ = 8e³ A³ √D / (σ̃³ √N)`.

No `sorry`, no axiom, no empirical input.

-- Ref: [feray-meliot-nikeghbali2019] §4.1 (the cumulant hypothesis, `def:virtual`)
-/

namespace QOU.Observations.QCltEsseenCharFun

open MeasureTheory ProbabilityTheory Filter Topology
open QOU.Observations.QCltBerryEsseenCited

variable {μ : Measure ℝ}

/-- The `n`-th Taylor coefficient `κ_n / n!` of the cumulant generating function. -/
noncomputable def cc (μ : Measure ℝ) (n : ℕ) : ℝ := cumulant μ n / n.factorial

section Analytic

variable (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
include hexp

theorem interior_integrableExpSet : interior (integrableExpSet id μ) = Set.univ := by
  have : integrableExpSet id μ = Set.univ := Set.eq_univ_of_forall fun t => hexp t
  rw [this, interior_univ]

theorem mem_interior (t : ℝ) : t ∈ interior (integrableExpSet id μ) := by
  rw [interior_integrableExpSet hexp]; trivial

/-- Near `0`, `cgf(t) = Σ κ_n tⁿ / n!`. -/
theorem eventually_hasSum_cgf :
    ∀ᶠ t in 𝓝 (0 : ℝ), HasSum (fun n => cc μ n * t ^ n) (cgf id μ t) := by
  have h := (analyticAt_cgf (mem_interior hexp 0)).hasFPowerSeriesAt
  filter_upwards [h.eventually_hasSum] with t ht
  simpa [FormalMultilinearSeries.ofScalars_apply_eq, cc, cumulant, mul_comm] using ht

omit hexp in
theorem cc_zero [IsProbabilityMeasure μ] : cc μ 0 = 0 := by
  simp [cc, cumulant, cgf_zero]

theorem cc_one [IsProbabilityMeasure μ] (hcent : ∫ x, x ∂μ = 0) : cc μ 1 = 0 := by
  have := deriv_cgf_zero (mem_interior hexp 0)
  simp only [id] at this
  simp [cc, cumulant, iteratedDeriv_one, this, hcent]

theorem cc_two [IsProbabilityMeasure μ] (hcent : ∫ x, x ∂μ = 0) :
    cc μ 2 = variance id μ / 2 := by
  have h2 := iteratedDeriv_two_cgf (mem_interior hexp 0)
  have h1 := deriv_cgf_zero (mem_interior hexp 0)
  simp only [id, zero_mul, Real.exp_zero, mul_one, mgf_zero, div_one] at h2 h1
  rw [variance_of_integral_eq_zero measurable_id.aemeasurable (by simpa using hcent)]
  simp [cc, cumulant, h2, h1, hcent]

end Analytic

section Bound

variable {N D A : ℝ}

/-- `|κ_n/n!| ≤ N/(2D) · (2eDA)ⁿ` for `n ≥ 2`, from `|κ_n| ≤ N nⁿ⁻² (2D)ⁿ⁻¹ Aⁿ`. -/
theorem abs_cc_le (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {n : ℕ}
    (hn : 2 ≤ n) : |cc μ n| ≤ N / (2 * D) * (2 * Real.exp 1 * D * A) ^ n := by
  have hfac : (0 : ℝ) < n.factorial := by exact_mod_cast n.factorial_pos
  have hn0 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have hpow : (n : ℝ) ^ (n - 2) ≤ (n : ℝ) ^ n := pow_le_pow_right₀ hn0 (by omega)
  have hexpn : (n : ℝ) ^ n / n.factorial ≤ Real.exp 1 ^ n := by
    rw [← Real.exp_nat_mul, mul_one]; exact Real.pow_div_factorial_le_exp _ (by positivity) n
  have h2D : (2 * D) ^ (n - 1) = (2 * D) ^ n / (2 * D) := by
    rw [eq_div_iff (by positivity), ← pow_succ, Nat.sub_add_cancel (by omega)]
  have hN : 0 ≤ N := by
    have := (abs_nonneg _).trans (hcum n hn)
    have hp : 0 < (n : ℝ) ^ (n - 2) * (2 * D) ^ (n - 1) * A ^ n := by positivity
    nlinarith
  rw [cc, abs_div, abs_of_pos hfac, div_le_iff₀ hfac]
  calc |cumulant μ n| ≤ N * (n : ℝ) ^ (n - 2) * (2 * D) ^ (n - 1) * A ^ n := hcum n hn
    _ ≤ N * (n : ℝ) ^ n * (2 * D) ^ (n - 1) * A ^ n := by gcongr
    _ = N / (2 * D) * (2 * D * A) ^ n * ((n : ℝ) ^ n / n.factorial) * n.factorial := by
        rw [h2D]; field_simp; ring
    _ ≤ N / (2 * D) * (2 * D * A) ^ n * Real.exp 1 ^ n * n.factorial := by gcongr
    _ = N / (2 * D) * (2 * Real.exp 1 * D * A) ^ n * n.factorial := by ring

/-- The radius `1/(2eDA)` of the cumulant series. -/
noncomputable def rad (D A : ℝ) : ℝ := 1 / (2 * Real.exp 1 * D * A)

theorem rad_pos (hD : 0 < D) (hA : 0 < A) : 0 < rad D A := by unfold rad; positivity

/-- The complex power series `Σ (κ_n/n!) zⁿ`. -/
noncomputable def ser (μ : Measure ℝ) : FormalMultilinearSeries ℂ ℂ ℂ :=
  FormalMultilinearSeries.ofScalars ℂ (fun n => (cc μ n : ℂ))

theorem abs_cc_mul_le (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {n : ℕ}
    (hn : 2 ≤ n) (r : ℝ) (hr : 0 ≤ r) :
    |cc μ n| * r ^ n ≤ N / (2 * D) * (2 * Real.exp 1 * D * A * r) ^ n := by
  rw [mul_pow, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right (abs_cc_le hD hA hcum hn) (by positivity)

theorem le_radius_ser (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) :
    ENNReal.ofReal (rad D A) ≤ (ser μ).radius := by
  have hR := (rad_pos hD hA).le
  show (((rad D A).toNNReal : NNReal) : ENNReal) ≤ _
  refine (ser μ).le_radius_of_bound (|cc μ 0| + |cc μ 1| * rad D A + |N / (2 * D)|)
    fun n => ?_
  rw [ser, FormalMultilinearSeries.ofScalars_norm, Complex.norm_real, Real.norm_eq_abs,
    Real.coe_toNNReal _ hR]
  have h1 : 2 * Real.exp 1 * D * A * rad D A = 1 := by unfold rad; field_simp
  rcases n with _ | _ | n
  · simp only [pow_zero, mul_one]
    have := abs_nonneg (N / (2 * D)); have := abs_nonneg (cc μ 1); nlinarith
  · simp only [zero_add, pow_one]
    have := abs_nonneg (N / (2 * D)); have := abs_nonneg (cc μ 0); nlinarith
  · have := abs_cc_mul_le hD hA hcum (n := n + 2) (by omega) (rad D A) hR
    rw [h1, one_pow, mul_one] at this
    have : 0 ≤ |cc μ 0| + |cc μ 1| * rad D A := by positivity
    have := le_abs_self (N / (2 * D))
    linarith

end Bound

section Identity

open Complex

variable {N D A : ℝ}

theorem ser_sum_eq (z : ℂ) : (ser μ).sum z = ∑' n, (cc μ n : ℂ) * z ^ n := by
  simp [FormalMultilinearSeries.sum, ser, mul_comm]

theorem analyticOnNhd_ser (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) :
    AnalyticOnNhd ℂ (ser μ).sum (Metric.ball 0 (rad D A)) := by
  have hpos : 0 < (ser μ).radius :=
    lt_of_lt_of_le (ENNReal.ofReal_pos.2 (rad_pos hD hA)) (le_radius_ser hD hA hcum)
  refine ((ser μ).hasFPowerSeriesOnBall hpos).analyticOnNhd.mono ?_
  rw [← Metric.eball_ofReal]
  exact Metric.eball_subset_eball (le_radius_ser hD hA hcum)

/-- **The cumulant series represents `log 𝔼[e^{zX}]` on the disc `|z| < 1/(2eDA)`.** -/
theorem complexMGF_eq_exp_ser [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
    (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {z : ℂ}
    (hz : z ∈ Metric.ball (0 : ℂ) (rad D A)) :
    complexMGF id μ z = cexp ((ser μ).sum z) := by
  have hf : AnalyticOnNhd ℂ (complexMGF id μ) (Metric.ball 0 (rad D A)) :=
    analyticOnNhd_complexMGF.mono fun z _ => mem_interior hexp z.re
  have hg : AnalyticOnNhd ℂ (fun z => cexp ((ser μ).sum z)) (Metric.ball 0 (rad D A)) :=
    fun z hz => (analyticOnNhd_ser hD hA hcum z hz).cexp
  refine hf.eqOn_of_preconnected_of_frequently_eq hg (convex_ball _ _).isPreconnected
    (Metric.mem_ball_self (rad_pos hD hA)) ?_ hz
  have hreal : ∀ᶠ t : ℝ in 𝓝 0, complexMGF id μ t = cexp ((ser μ).sum t) := by
    filter_upwards [eventually_hasSum_cgf hexp] with t ht
    rw [complexMGF_ofReal, ← exp_cgf (X := id) (hexp t), ser_sum_eq, Complex.ofReal_exp,
      ← (Complex.hasSum_ofReal.2 ht).tsum_eq]
    push_cast
    rfl
  have h_real : ∃ᶠ t : ℝ in 𝓝[≠] 0, complexMGF id μ t = cexp ((ser μ).sum t) :=
    (hreal.filter_mono nhdsWithin_le_nhds).frequently
  rw [frequently_iff_seq_forall] at h_real ⊢
  obtain ⟨xs, hx_tendsto, hx_eq⟩ := h_real
  refine ⟨fun n => xs n, ?_, fun n => hx_eq n⟩
  rw [tendsto_nhdsWithin_iff] at hx_tendsto ⊢
  constructor
  · have := (Complex.continuous_ofReal.tendsto 0).comp hx_tendsto.1
    simp only [Complex.ofReal_zero] at this
    exact this
  · simpa using hx_tendsto.2

/-- **Quadratic part plus a cubic remainder.** For `|z| ≤ 1/(4eDA)`,
`𝔼[e^{zX}] = exp(Var·z²/2 + R)` with `|R| ≤ (N/D)(2eDA|z|)³`. -/
theorem complexMGF_eq_exp_quad [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hN : 0 < N) (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {z : ℂ}
    (hz : ‖z‖ ≤ rad D A / 2) :
    ∃ R : ℂ, complexMGF id μ z = cexp (variance id μ / 2 * z ^ 2 + R) ∧
      ‖R‖ ≤ N / D * (2 * Real.exp 1 * D * A * ‖z‖) ^ 3 := by
  set k := 2 * Real.exp 1 * D * A with hk
  have hkpos : 0 < k := by positivity
  set ρ := k * ‖z‖ with hρ
  have hρ0 : 0 ≤ ρ := by positivity
  have hρ1 : ρ ≤ 1 / 2 := by
    have : k * rad D A = 1 := by rw [hk]; unfold rad; field_simp
    calc ρ ≤ k * (rad D A / 2) := mul_le_mul_of_nonneg_left hz hkpos.le
      _ = 1 / 2 := by rw [mul_div_assoc', this]
  have hzR : z ∈ Metric.ball (0 : ℂ) (rad D A) := by
    rw [Metric.mem_ball, dist_zero_right]; linarith [rad_pos hD hA]
  set f : ℕ → ℂ := fun n => (cc μ n : ℂ) * z ^ n with hf
  have hb : ∀ n, 2 ≤ n → ‖f n‖ ≤ N / (2 * D) * ρ ^ n := fun n hn => by
    rw [hf, norm_mul, Complex.norm_real, Real.norm_eq_abs, norm_pow]
    exact abs_cc_mul_le hD hA hcum hn _ (norm_nonneg _)
  have hgeo := hasSum_geometric_of_lt_one hρ0 (by linarith)
  have hs : Summable f := by
    refine (summable_nat_add_iff 2).1 ?_
    refine Summable.of_norm_bounded ((hgeo.mul_left (N / (2 * D) * ρ ^ 2)).summable) ?_
    intro n
    calc ‖f (n + 2)‖ ≤ N / (2 * D) * ρ ^ (n + 2) := hb _ (by omega)
      _ = N / (2 * D) * ρ ^ 2 * ρ ^ n := by ring
  refine ⟨∑' n, f (n + 3), ?_, ?_⟩
  · rw [complexMGF_eq_exp_ser hexp hD hA hcum hzR, ser_sum_eq, ← hs.sum_add_tsum_nat_add 3]
    congr 1
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, hf, cc_zero, cc_one hexp hcent,
      cc_two hexp hcent]
    push_cast
    ring
  · have hg := hgeo.mul_left (N / (2 * D) * ρ ^ 3)
    refine (tsum_of_norm_bounded hg fun n => ?_).trans ?_
    · calc ‖f (n + 3)‖ ≤ N / (2 * D) * ρ ^ (n + 3) := hb _ (by omega)
        _ = N / (2 * D) * ρ ^ 3 * ρ ^ n := by ring
    · have h2 : (1 - ρ)⁻¹ ≤ 2 := by
        rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
      have : 0 ≤ N / (2 * D) * ρ ^ 3 := by positivity
      calc N / (2 * D) * ρ ^ 3 * (1 - ρ)⁻¹ ≤ N / (2 * D) * ρ ^ 3 * 2 :=
            mul_le_mul_of_nonneg_left h2 this
        _ = N / D * ρ ^ 3 := by field_simp

/-- The variance is at most `2NDA²` (the `r = 2` case of the cumulant bound). -/
theorem variance_le [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hcum : UniformCumulantBound μ N D A) : variance id μ ≤ 2 * N * D * A ^ 2 := by
  have h := hcum 2 le_rfl
  have h2 := cc_two hexp hcent
  rw [cc] at h2
  have : cumulant μ 2 = variance id μ := by
    have := h2; norm_num [Nat.factorial] at this; linarith
  rw [this] at h
  norm_num at h
  linarith [le_abs_self (variance id μ)]

/-- The Berry–Esseen constant of the characteristic-function bound:
`C₀ = (N/D)·(2eDA/σ)³`, `σ = √Var`. -/
noncomputable def C0 (μ : Measure ℝ) (N D A : ℝ) : ℝ :=
  N / D * (2 * Real.exp 1 * D * A / √(variance id μ)) ^ 3

/-- **Characteristic-function bound from uniform cumulant bounds.** With `σ = √Var > 0`
and `C₀ = (N/D)(2eDA/σ)³`, for `|t| ≤ 1/(4C₀)`:
`|φ_{X/σ}(t) − e^{−t²/2}| ≤ C₀ |t|³ e^{−t²/4}`. -/
theorem norm_charFun_sub_le [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (hcent : ∫ x, x ∂μ = 0)
    (hvar : 0 < variance id μ)
    (hN : 0 < N) (hD : 0 < D) (hA : 0 < A) (hcum : UniformCumulantBound μ N D A) {t : ℝ}
    (ht : |t| ≤ 1 / (4 * C0 μ N D A)) :
    ‖charFun μ (t / √(variance id μ)) - (Real.exp (-t ^ 2 / 2) : ℂ)‖
      ≤ C0 μ N D A * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := by
  set V := variance id μ with hV
  set σ := √V with hσ
  have hσpos : 0 < σ := Real.sqrt_pos.2 hvar
  have hσsq : σ ^ 2 = V := Real.sq_sqrt hvar.le
  set k := 2 * Real.exp 1 * D * A with hk
  have hkpos : 0 < k := by positivity
  have hC : C0 μ N D A = N / D * (k / σ) ^ 3 := rfl
  have hCpos : 0 < C0 μ N D A := by rw [hC]; positivity
  set z : ℂ := ((t / σ : ℝ) : ℂ) * Complex.I with hz
  have hnz : ‖z‖ = |t| / σ := by
    rw [hz, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_div,
      abs_of_pos hσpos]
  -- `|t|/σ ≤ 1/(4eDA) = rad/2`
  have hVle := variance_le hexp hcent hcum
  have he : 1 ≤ Real.exp 1 := by
    have := Real.add_one_le_exp 1; linarith
  have hk2 : 2 * D * A ≤ k := by
    rw [hk]; nlinarith [mul_pos hD hA]
  have htC : |t| * C0 μ N D A ≤ 1 / 4 := by
    rw [le_div_iff₀ (by positivity)] at ht; linarith
  have hzrad : ‖z‖ ≤ rad D A / 2 := by
    rw [hnz]
    have hrad : rad D A / 2 = 1 / (2 * k) := by unfold rad; rw [hk]; field_simp
    rw [hrad, div_le_div_iff₀ hσpos (by positivity)]
    -- `|t|·2k ≤ σ`, from `|t| ≤ Dσ³/(4Nk³)` and `σ² ≤ 2NDA² ≤ N k²/(2D)`
    have h1 : |t| * (N / D * (k / σ) ^ 3) ≤ 1 / 4 := by rw [← hC]; exact htC
    have h2 : σ ^ 2 ≤ N * k ^ 2 / (2 * D) := by
      rw [hσsq, le_div_iff₀ (by positivity)]
      have : 4 * D ^ 2 * A ^ 2 ≤ k ^ 2 := by nlinarith [mul_pos hD hA]
      nlinarith [mul_pos hN hD]
    have h3 : |t| * N * k ^ 3 ≤ D * σ ^ 3 / 4 := by
      have e : |t| * (N / D * (k / σ) ^ 3) = (|t| * N * k ^ 3) / (D * σ ^ 3) := by
        field_simp
      rw [e, div_le_iff₀ (by positivity)] at h1
      linarith
    have h4 : |t| * N * k ^ 3 * (2 * k) ≤ D * σ ^ 3 / 4 * (2 * k) :=
      mul_le_mul_of_nonneg_right h3 (by positivity)
    have h5 : D * σ ^ 3 / 4 * (2 * k) ≤ N * k ^ 3 * σ / 4 := by
      have : D * σ ^ 2 * (2 * k) ≤ N * k ^ 3 := by
        rw [le_div_iff₀ (by positivity)] at h2; nlinarith
      nlinarith
    have hp : 0 ≤ N * k ^ 3 * σ := by positivity
    have e2 : |t| * (2 * k) * (N * k ^ 3) = |t| * N * k ^ 3 * (2 * k) := by ring
    have e3 : σ * (N * k ^ 3) = N * k ^ 3 * σ := by ring
    have : |t| * (2 * k) * (N * k ^ 3) ≤ σ * (N * k ^ 3) := by
      rw [e2, e3]; linarith
    exact le_of_mul_le_mul_right (by linarith) (by positivity : 0 < N * k ^ 3)
  obtain ⟨R, hR, hRle⟩ := complexMGF_eq_exp_quad hexp hcent hN hD hA hcum hzrad
  rw [hnz] at hRle
  have hRC : ‖R‖ ≤ C0 μ N D A * |t| ^ 3 := by
    rw [hC]; convert hRle using 1; rw [← hk]; field_simp
  have hquad : (V / 2 : ℂ) * z ^ 2 = ((-t ^ 2 / 2 : ℝ) : ℂ) := by
    rw [hz, mul_pow, Complex.I_sq]
    push_cast
    have : (σ : ℂ) ^ 2 = V := by exact_mod_cast hσsq
    have hV0 : (V : ℂ) ≠ 0 := by exact_mod_cast hvar.ne'
    field_simp
    rw [this]; field_simp
  rw [← complexMGF_id_mul_I, ← hz, hR, hquad, Complex.exp_add, ← Complex.ofReal_exp]
  rw [show (Real.exp (-t ^ 2 / 2) : ℂ) * cexp R - (Real.exp (-t ^ 2 / 2) : ℂ)
      = (Real.exp (-t ^ 2 / 2) : ℂ) * (cexp R - 1) by ring]
  rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
  have hexpR : ‖cexp R - 1‖ ≤ ‖R‖ * Real.exp ‖R‖ := by
    simpa using Complex.norm_exp_sub_sum_le_norm_mul_exp R 1
  have hR4 : ‖R‖ ≤ t ^ 2 / 4 := by
    calc ‖R‖ ≤ C0 μ N D A * |t| ^ 3 := hRC
      _ = (|t| * C0 μ N D A) * |t| ^ 2 := by ring
      _ ≤ 1 / 4 * |t| ^ 2 := mul_le_mul_of_nonneg_right htC (by positivity)
      _ = t ^ 2 / 4 := by rw [sq_abs]; ring
  calc Real.exp (-t ^ 2 / 2) * ‖cexp R - 1‖
      ≤ Real.exp (-t ^ 2 / 2) * (‖R‖ * Real.exp ‖R‖) :=
        mul_le_mul_of_nonneg_left hexpR (Real.exp_pos _).le
    _ ≤ Real.exp (-t ^ 2 / 2) * (C0 μ N D A * |t| ^ 3 * Real.exp (t ^ 2 / 4)) := by
        gcongr
    _ = C0 μ N D A * |t| ^ 3 * (Real.exp (-t ^ 2 / 2) * Real.exp (t ^ 2 / 4)) := by ring
    _ = C0 μ N D A * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := by
        rw [← Real.exp_add]; ring_nf

end Identity

end QOU.Observations.QCltEsseenCharFun
