import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelSlash.IsBorelLaplaceSumCongrDir

/-!
# McSpirit–Rolen, Theorem 1.5: operations on Borel–Laplace sums

A step of `Theorem15`.

Archimedean step: T2 IsBorelLaplaceSum.moebius
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The series of `(1 + αw)⁻¹ F(Cw / (1 + αw))` if `φ` is that of `F`. -/
noncomputable def moebiusSeries (α C : ℂ) (φ : PowerSeries ℂ) : PowerSeries ℂ :=
  PowerSeries.mk fun n => (n.factorial : ℂ) * ∑ kl ∈ Finset.antidiagonal n,
    ((-α) ^ kl.1 / kl.1.factorial) * (PowerSeries.coeff kl.2 (borel 1 φ) * C ^ kl.2)

/-- **The weight-one slash is a multiplication by an exponential in the Borel plane.** -/
theorem IsBorelLaplaceSum.moebius {φ : PowerSeries ℂ} {θ : ℝ} {w s : ℂ} {α C : ℝ} (hC : 0 < C)
    (hw : w ≠ 0) (hα : 1 + α * w ≠ 0) (h0 : 0 < (w * exp (-(θ * I))).re)
    (h : IsBorelLaplaceSum φ θ (C * w / (1 + α * w)) s) :
    IsBorelLaplaceSum (moebiusSeries α C φ) θ w ((1 + α * w)⁻¹ * s) := by
  obtain ⟨-, B, hg, ha, hi, rfl⟩ := h
  have hC' : (C : ℂ) ≠ 0 := by exact_mod_cast hC.ne'
  set B' : ℂ → ℂ := fun u => exp (-α * u) * B (C * u) with hB'
  have hmul : ∀ {u : ℂ}, AnalyticAt ℂ B (C * u) → AnalyticAt ℂ B' u := fun {u} hu => by
    refine AnalyticAt.mul (by fun_prop) ?_
    exact AnalyticAt.comp' (g := B) (f := fun u : ℂ => C * u) hu (by fun_prop)
  have hc0 : Tendsto (fun u : ℂ => C * u) (𝓝 0) (𝓝 0) := by
    have : Continuous fun u : ℂ => C * u := by fun_prop
    simpa using this.tendsto 0
  have e : laplaceIntegrand B' θ w = fun t : ℝ =>
      laplaceIntegrand B θ (C * w / (1 + α * w)) (C * t) := by
    funext t
    simp only [laplaceIntegrand, hB']
    rw [show ((C * t : ℝ) : ℂ) * exp (θ * I) = C * (t * exp (θ * I)) by push_cast; ring,
      show -((C : ℂ) * (t * exp (θ * I))) / (C * w / (1 + α * w)) =
        -(t * exp (θ * I)) / w + -α * (t * exp (θ * I)) by field_simp; ring, exp_add]
    ring
  refine ⟨h0, B', ⟨hmul (by simpa using hg.1), ?_⟩, fun t ht => hmul ?_, ?_, ?_⟩
  · filter_upwards [hc0.eventually hg.2] with u h1
    have h2 : HasSum (fun n : ℕ => (-(α : ℂ)) ^ n / n.factorial * u ^ n) (exp (-α * u)) := by
      have := NormedSpace.expSeries_div_hasSum_exp ℂ (-(α : ℂ) * u)
      rw [← exp_eq_exp_ℂ] at this
      exact this.congr_fun fun n => by rw [mul_pow]; ring
    have h3 : HasSum (fun n : ℕ => PowerSeries.coeff n (borel 1 φ) * (C : ℂ) ^ n * u ^ n)
        (B (C * u)) := h1.congr_fun fun n => by rw [mul_pow]; ring
    have h4 := summable_norm_sum_mul_antidiagonal_of_summable_norm h2.summable.norm
      h3.summable.norm
    have h5 := tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm h2.summable.norm
      h3.summable.norm
    rw [h2.tsum_eq, h3.tsum_eq] at h5
    show HasSum _ (exp (-α * u) * B (C * u))
    rw [h5]
    refine h4.of_norm.hasSum.congr_fun fun n => ?_
    rw [coeff_borel_one', moebiusSeries, PowerSeries.coeff_mk,
      mul_div_cancel_left₀ _ (by exact_mod_cast n.factorial_ne_zero), Finset.sum_mul]
    refine Finset.sum_congr rfl fun kl hkl => ?_
    rw [← Finset.mem_antidiagonal.1 hkl, pow_add]; ring
  · have := ha (C * t) (by positivity)
    rwa [show ((C * t : ℝ) : ℂ) * exp (θ * I) = C * (t * exp (θ * I)) by push_cast; ring] at this
  · rw [e]
    have := (integrableOn_Ioi_comp_mul_left_iff
      (laplaceIntegrand B θ (C * w / (1 + α * w))) 0 hC).2
    rw [mul_zero] at this
    exact this hi
  · rw [e, integral_comp_mul_left_Ioi (laplaceIntegrand B θ (C * w / (1 + α * w))) 0 hC, mul_zero,
      real_smul]
    push_cast; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
