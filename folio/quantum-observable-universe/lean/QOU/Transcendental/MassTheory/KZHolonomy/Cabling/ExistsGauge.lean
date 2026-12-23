import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.BoundedWeighted
import QOU.Transcendental.BraidsAndKnots.KZComplex.GaugeCseries
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.CseriesZero

/-!
# The gauge at a non-resonant regular singular point

Let `M` be an analytic germ at `0` with values in a complex Banach algebra, `D = M 0` non-resonant (no
`k ≥ 1` is an eigenvalue of `ad D`). There is an analytic germ `H`, `H 0 = 1`, with `z H' + H D = M H`: the
formal solution of the recursion converges.

Archimedean step: T3 `exists_gauge`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence
  QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex QOU.KZ.KZHalfMonodromy

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- The Fuchsian gauge at a non-resonant singular point, for an analytic coefficient. -/
theorem exists_gauge {M : ℂ → R} (hM : AnalyticAt ℂ M 0) (hD : NonResonant (M 0)) :
    ∃ H : ℂ → R, AnalyticAt ℂ H 0 ∧ H 0 = 1 ∧
      ∀ᶠ z in 𝓝 (0 : ℂ), z • deriv H z + H z * M 0 = M z * H z := by
  obtain ⟨p, hp⟩ := hM
  set c : ℕ → R := fun k => p.coeff k with hc
  have hc0 : c 0 = M 0 := by
    exact hp.coeff_zero 1
  obtain ⟨C, r, hC, hr, hb⟩ : ∃ C r : ℝ, 0 < C ∧ 0 < r ∧ ∀ n, ‖c n‖ ≤ C * r ^ n := by
    obtain ⟨C, r, hC, hr, h⟩ := p.le_mul_pow_of_radius_pos hp.radius_pos
    exact ⟨C, r, hC, hr, fun n =>
      (FormalMultilinearSeries.norm_apply_eq_norm_coef (p := p) (n := n)).symm.trans_le (h n)⟩
  have hD' : NonResonant (c 0) := by rwa [hc0]
  set H := formalSol c hD' with hH
  have hf : IsFormalGauge c H := formalSol_isFormalGauge c hD'
  set s : ℝ := 1 / (2 * r) with hs
  have hs0 : 0 < s := by positivity
  have hsr : s * r < 1 := by rw [hs]; field_simp; norm_num
  have hbH : BoundedOn H s := fun t ht0 hts => bounded_weighted c H (formalSol_zero c hD') hf C r t
    hC.le hr.le ht0 (lt_of_le_of_lt (mul_le_mul_of_nonneg_right hts.le hr.le) hsr)
    fun m _ => hb m
  have hbc : BoundedOn c s := fun t ht0 hts => ⟨C, fun k => by
    have h1 : (t * r) ^ k ≤ 1 := pow_le_one₀ (by positivity)
      ((mul_le_mul_of_nonneg_right hts.le hr.le).trans hsr.le)
    calc ‖c k‖ * t ^ k ≤ C * r ^ k * t ^ k := by gcongr; exact hb k
      _ = C * (t * r) ^ k := by rw [mul_pow]; ring
      _ ≤ C := mul_le_of_le_one_right hC.le h1⟩
  have hball : Metric.ball (0 : ℂ) s ∈ 𝓝 (0 : ℂ) := Metric.ball_mem_nhds _ hs0
  refine ⟨cseries H, ?_, by rw [cseries_zero, hH, formalSol_zero], ?_⟩
  · have hd : DifferentiableOn ℂ (cseries H) (Metric.ball 0 s) := fun w hw =>
      (hasDerivAt_cseries hbH (by simpa using hw)).differentiableAt.differentiableWithinAt
    exact hd.analyticAt hball
  · have hMs : ∀ᶠ z in 𝓝 (0 : ℂ), M z = cseries c z := by
      filter_upwards [hp.eventually_hasSum] with z hz
      rw [zero_add] at hz
      rw [← hz.tsum_eq, cseries]
      exact tsum_congr fun n => by rw [hc, FormalMultilinearSeries.apply_eq_pow_smul_coeff]
    filter_upwards [hMs, hball] with z hz hzs
    have hzs' : ‖z‖ < s := by simpa using hzs
    have h := gauge_cseries hbc hbH hf hzs'
    rw [hz, ← h, (hasDerivAt_cseries hbH hzs').deriv, hc0]
    congr 1
    rw [← tsum_const_smul'']
    refine tsum_congr fun n => ?_
    rw [smul_smul]
    rcases n with _ | n
    · simp
    · rw [Nat.add_sub_cancel, pow_succ]; congr 1; ring

end KZHolonomy.Cabling
