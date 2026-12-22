import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.InfCasoratianBracketStep

/-!
# `C1ConnectionAnalyticDischarge`, step 25 of 33: `infCasoratianBracket_ne_zero_imag`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 infCasoratianBracket_ne_zero_imag
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- `infCasoratianBracket` never vanishes on the imaginary axis `u = y * I`. -/
theorem infCasoratianBracket_ne_zero_imag {P : ℝ} (hP : 1 < P) {T : ℂ}
    (hT : T ^ 2 * (((P ^ 2 : ℝ) : ℂ)) ^ 3 = (((P ^ 2 : ℝ) : ℂ)) ^ 2 - 1) (y : ℝ) :
    infCasoratianBracket P T ((y : ℂ) * Complex.I) ≠ 0 := by
  have hP0 : 0 < P := lt_trans zero_lt_one hP
  have hP2 : 1 < P ^ 2 := one_lt_pow₀ hP (by norm_num)
  set p : ℂ := ((P ^ 2 : ℝ) : ℂ) with hpdef
  have hp_norm : ‖p‖ = P ^ 2 := by
    rw [hpdef, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity)]
  have hp1 : 1 < ‖p‖ := by rwa [hp_norm]
  have hp_ne : p ≠ 0 := norm_pos_iff.mp (lt_trans zero_lt_one hp1)
  have hp2 : p ^ 2 ≠ 1 := by
    intro h1
    have hn : ‖p ^ 2‖ = 1 := by rw [h1, norm_one]
    rw [norm_pow] at hn; nlinarith
  set u₀ : ℂ := (y : ℂ) * Complex.I with hu₀def
  intro hu0
  have hiter : ∀ m : ℕ, infCasoratianBracket P T (u₀ * (p⁻¹) ^ m) = 0 := by
    intro m
    induction m with
    | zero => simpa using hu0
    | succ n ih =>
      have hstep := infCasoratianBracket_step hP hT (u₀ * (p⁻¹) ^ n)
      have hpow : u₀ * (p⁻¹) ^ n * p⁻¹ = u₀ * (p⁻¹) ^ (n + 1) := by rw [pow_succ, mul_assoc]
      rw [hpow, ih, mul_zero] at hstep
      have hden_ne : p ^ 4 - (u₀ * (p⁻¹) ^ n) ^ 2 ≠ 0 := by
        intro h0
        have hre : (p ^ 4 - (u₀ * (p⁻¹) ^ n) ^ 2).re = 0 := by rw [h0]; rfl
        have hcast : u₀ * (p⁻¹) ^ n = ((y * ((P ^ 2)⁻¹) ^ n : ℝ) : ℂ) * Complex.I := by
          rw [hu₀def, hpdef]; push_cast; ring
        rw [hcast, hpdef] at hre
        have hsq : (((y * ((P ^ 2)⁻¹) ^ n : ℝ) : ℂ) * Complex.I) ^ 2 =
            -((y * ((P ^ 2)⁻¹) ^ n : ℝ) : ℂ) ^ 2 := by
          rw [mul_pow, Complex.I_sq]; ring
        rw [hsq] at hre
        simp only [ ← Complex.ofReal_pow, ← Complex.ofReal_neg, ← Complex.ofReal_sub,
          Complex.ofReal_re] at hre
        have hpos1 : 0 < (P ^ 2) ^ 4 := by positivity
        have hnn2 : 0 ≤ (y * ((P ^ 2)⁻¹) ^ n) ^ 2 := sq_nonneg _
        linarith
      exact (mul_eq_zero.mp hstep).resolve_left hden_ne
  have htend_arg : Tendsto (fun m : ℕ => u₀ * (p⁻¹) ^ m) atTop (𝓝 0) := by
    have hr1 : ‖p⁻¹‖ < 1 := by rw [norm_inv, hp_norm]; exact inv_lt_one_of_one_lt₀ hP2
    simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hr1).const_mul u₀
  have hcont : Continuous (infCasoratianBracket P T) := by
    unfold infCasoratianBracket
    dsimp only
    have hHT := (differentiable_infSideSeries p T hp1 hp2).continuous
    have hHmT := (differentiable_infSideSeries p (-T) hp1 hp2).continuous
    exact (hHT.mul (hHmT.comp (continuous_id.mul continuous_const))).add
      (hHmT.mul (hHT.comp (continuous_id.mul continuous_const)))
  have htend_val : Tendsto (fun m : ℕ => infCasoratianBracket P T (u₀ * (p⁻¹) ^ m))
      atTop (𝓝 (infCasoratianBracket P T 0)) :=
    (hcont.tendsto 0).comp htend_arg
  have hconst0 : (fun m : ℕ => infCasoratianBracket P T (u₀ * (p⁻¹) ^ m)) = fun _ => 0 :=
    funext hiter
  rw [hconst0, infCasoratianBracket_zero] at htend_val
  have heq0 : (0 : ℂ) = 2 := tendsto_nhds_unique tendsto_const_nhds htend_val
  norm_num at heq0

end QOU.QBeta.C1Analytic
