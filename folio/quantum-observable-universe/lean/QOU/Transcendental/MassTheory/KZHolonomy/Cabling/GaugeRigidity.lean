import QOU.Transcendental.BraidsAndKnots.FuchsianConvergence.BoundedWeighted
import QOU.Transcendental.BraidsAndKnots.KZComplex.GaugeCseries
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.EventuallyEqOfGauge
import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.CseriesZero

/-!
# Rigidity at a non-resonant regular singular point

Let `M` be an analytic germ at `0` with values in a complex Banach algebra, `D = M 0`
non-resonant (no `k ≥ 1` is an eigenvalue of `ad D`).

* `exists_gauge`: there is an analytic germ `H`, `H 0 = 1`, with `z H' + H D = M H`.
* `lax_eq_conj`: if an analytic germ `Y` satisfies the Lax equation `z Y' = M Y − Y M` for small
  real `z > 0`, and `g = Y 0` commutes with `D`, then `Y H = H g` near `0`. The gauge `H` does not
  depend on `Y`: a whole family of solutions `Y` is conjugated to its values at `0` at once.

This is the analytic core of the cabling theorem: there `z` is the size of the clusters of points
and `Y` is the monodromy of the KZ system read at clusters of size `z`.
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

omit [CompleteSpace R] in
/-- An analytic germ that vanishes at small positive reals vanishes near `0`. -/
theorem eventually_eq_zero_of_pos {F : ℂ → R} (hF : AnalyticAt ℂ F 0)
    (h : ∀ᶠ e : ℝ in 𝓝[>] 0, F e = 0) : ∀ᶠ z in 𝓝 (0 : ℂ), F z = 0 := by
  refine hF.frequently_zero_iff_eventually_zero.1 ?_
  have ht : Tendsto (fun e : ℝ => (e : ℂ)) (𝓝[>] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · exact (Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero).mono_left
        nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with e he
      simpa using (ne_of_gt he)
  exact ht.frequently h.frequently

/-- **Rigidity of the Lax equation** at a non-resonant singular point. -/
theorem lax_eq_conj {M H Y : ℂ → R} (hM : AnalyticAt ℂ M 0) (hD : NonResonant (M 0))
    (hH : AnalyticAt ℂ H 0) (hH0 : H 0 = 1)
    (hHe : ∀ᶠ z in 𝓝 (0 : ℂ), z • deriv H z + H z * M 0 = M z * H z)
    (hY : AnalyticAt ℂ Y 0) (hcomm : Commute (Y 0) (M 0))
    (hYe : ∀ᶠ e : ℝ in 𝓝[>] 0, (e : ℂ) • deriv Y e = M e * Y e - Y e * M e) :
    ∀ᶠ z in 𝓝 (0 : ℂ), Y z * H z = H z * Y 0 := by
  have hYe' : ∀ᶠ z in 𝓝 (0 : ℂ), z • deriv Y z = M z * Y z - Y z * M z := by
    have hF : AnalyticAt ℂ (fun z => z • deriv Y z - (M z * Y z - Y z * M z)) 0 :=
      (analyticAt_id.smul hY.deriv).sub ((hM.mul hY).sub (hY.mul hM))
    exact (eventually_eq_zero_of_pos hF (hYe.mono fun e he => sub_eq_zero.2 he)).mono
      fun z hz => sub_eq_zero.1 hz
  refine eventuallyEq_of_gauge (A := M 0) (fun k hk => (hD k hk).1) (M := M)
    (hY.mul hH) (hH.mul analyticAt_const) hM.continuousAt rfl ?_ ?_ (by simp [hH0])
  · filter_upwards [hYe', hHe, hY.eventually_analyticAt, hH.eventually_analyticAt] with z h1 h2 h3 h4
    have hd := (h3.differentiableAt.hasDerivAt.mul h4.differentiableAt.hasDerivAt).deriv
    calc z • deriv (fun z => Y z * H z) z + Y z * H z * M 0
        = (z • deriv Y z) * H z + Y z * (z • deriv H z + H z * M 0) := by
          rw [show deriv (fun z => Y z * H z) z = _ from hd]
          simp only [smul_add, smul_mul_assoc, mul_smul_comm, mul_add, mul_assoc, add_assoc]
      _ = M z * (Y z * H z) := by rw [h1, h2]; noncomm_ring
  · filter_upwards [hHe, hH.eventually_analyticAt] with z h2 h4
    have hd := (h4.differentiableAt.hasDerivAt.mul_const (Y 0)).deriv
    calc z • deriv (fun z => H z * Y 0) z + H z * Y 0 * M 0
        = (z • deriv H z + H z * M 0) * Y 0 := by
          rw [hd, add_mul, smul_mul_assoc, mul_assoc, mul_assoc, hcomm.eq]
      _ = M z * (H z * Y 0) := by rw [h2, mul_assoc]

end KZHolonomy.Cabling
