import QOU.Transcendental.MassTheory.CrewPartialTheta.NaturalBoundary.BcGeOne

/-!
# Resurgence of partial theta series: the natural boundary: `EvenPeriodic.not_analytic_zero`

A step of `NaturalBoundary`.

Archimedean step: T2 EvenPeriodic.not_analytic_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open QOU.MassTheory.McSpiritRolenModularResurgence (IsAsymptoticAt isAsymptoticAt_of_large
  ray_asymptotic)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The partial theta series has no analytic continuation at `0`.** -/
theorem EvenPeriodic.not_analytic_zero (h : EvenPeriodic N g) (hg : ∃ n : ℕ, g n ≠ 0) {E : ℂ → ℂ}
    (hE : AnalyticAt ℂ E 0) : ¬ ∀ᶠ w in 𝓝 0, 0 < w.im → E w = partialTheta g w := by
  intro hEq
  obtain ⟨φ, C, R, hR, hφ, hC⟩ := analytic_isAsymptoticAt hE
  -- the two series agree
  have h1 : IsAsymptoticAt E 0 (taylorSeries g) := fun k => by
    refine (h.isAsymptoticAt k).congr' ?_ EventuallyEq.rfl
    have h2 : Tendsto (fun t : ℝ => I * (t : ℂ)) (𝓝[>] 0) (𝓝 0) := by
      have : Continuous fun t : ℝ => I * (t : ℂ) := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    filter_upwards [h2.eventually hEq, self_mem_nhdsWithin] with t h3 h4
    rw [show ((0 : ℝ) : ℂ) + I * t = I * t by push_cast; ring, h3 (by simpa using h4)]
  have h2 := hφ.unique h1
  -- the first nonzero dual coefficient
  have hex : ∃ m, dualCoeff N g m ≠ 0 := by
    by_contra hall
    push_neg at hall
    obtain ⟨n, hn⟩ := hg
    refine hn (four_eq_zero_imp h (fun l => ?_) n)
    have h3 := hall (l * l)
    rw [dualCoeff, sq_sq] at h3
    refine (mul_eq_zero.1 h3).resolve_left (div_ne_zero (exp_ne_zero _) ?_)
    have : (0 : ℝ) < N := by exact_mod_cast h.pos
    have : (0 : ℝ) < Real.sqrt 2 * N := by positivity
    exact_mod_cast this.ne'
  obtain ⟨m₀, hm1, hmin⟩ := wellFounded_lt.has_min {m : ℕ | dualCoeff N g m ≠ 0} hex
  have hm0 : 0 < m₀ := Nat.pos_of_ne_zero fun h3 => hm1 (by rw [h3]; exact h.dualExp.zero)
  have hm₀ : (0 : ℝ) < m₀ := by exact_mod_cast hm0
  have hmc : (m₀ : ℂ) ≠ 0 := by exact_mod_cast hm0.ne'
  have hlam := h.dualExp.lam_pos
  have t1 := tendsto_first_term (summable_dualCoeff N g 0) hm0
    fun m hm => by_contra fun h3 => hmin m h3 hm
  set ρ := rate N * m₀ with hρ
  have hρ0 : 0 < ρ := by positivity
  set S : ℕ → ℂ := fun n => ∑' m : ℕ, dualCoeff N g m * ((m₀ : ℂ) / m) ^ (n + 1) with hS
  have hmom : ∀ n, ‖moment (theta g) (-3 / 2) n‖ = n.factorial * (‖S n‖ / ρ ^ (n + 1)) := fun n =>
      by
    have h3 : ∑' m : ℕ, dualCoeff N g m / (I * rate N * m) ^ (n + 1) = S n / (I * ρ) ^ (n + 1) := by
      rw [hS, ← tsum_div_const]
      refine tsum_congr fun m => ?_
      rw [hρ, div_pow, mul_pow, mul_pow, mul_pow]
      push_cast
      rcases eq_or_ne (m : ℂ) 0 with h4 | h4
      · simp [h4]
      · have : (rate N : ℂ) ≠ 0 := by exact_mod_cast hlam.ne'
        rw [mul_pow]; field_simp
    rw [moment_eq h.dualExp (summable_dualCoeff N g n), h3, norm_mul, Complex.norm_natCast,
        norm_div,
      norm_pow, norm_mul, norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg hρ0.le]
  have hb : ∀ n, n.factorial * (‖S n‖ / ρ ^ (n + 1)) * ‖2 / medConst (-3 / 2)‖ ≤ C * R ^ n :=
    fun n => by
      refine le_trans ?_ (hC n)
      rw [h2, taylorSeries, PowerSeries.coeff_mk, norm_mul, norm_mul, hmom, mul_comm ‖2 / _‖]
      exact mul_le_mul_of_nonneg_right (le_mul_of_one_le_left (by positivity) (bc_ge_one n))
        (norm_nonneg _)
  -- factorials beat exponentials
  have hk : 0 < ‖2 / medConst (-3 / 2)‖ := norm_pos_iff.2 (div_ne_zero two_ne_zero medConst_ne')
  have t2 : Tendsto (fun n : ℕ => ‖S n‖) atTop (𝓝 0) := by
    have h3 := (FloorSemiring.tendsto_pow_div_factorial_atTop (R * ρ)).const_mul
      (C * ρ / ‖2 / medConst (-3 / 2)‖)
    rw [mul_zero] at h3
    refine squeeze_zero (fun _ => norm_nonneg _) (fun n => ?_) h3
    have h4 := hb n
    have h5 : (0 : ℝ) < n.factorial := by exact_mod_cast n.factorial_pos
    rw [div_mul_div_comm, le_div_iff₀ (by positivity)]
    have h6 : ‖S n‖ * (‖2 / medConst (-3 / 2)‖ * n.factorial) =
        n.factorial * (‖S n‖ / ρ ^ (n + 1)) * ‖2 / medConst (-3 / 2)‖ * ρ ^ (n + 1) := by
      field_simp
    rw [h6]
    calc _ ≤ C * R ^ n * ρ ^ (n + 1) := by gcongr
      _ = _ := by rw [mul_pow, pow_succ]; ring
  exact hm1 (norm_eq_zero.1 (tendsto_nhds_unique t1.norm t2))

end MathlibExt.PartialTheta
