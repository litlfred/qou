import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Group.Tannery
import QOU.Core.CutLimit

/-!
# The Mellin transform of `θ − 1` as a located cut (sum and integral exchanged)

For `a > 1/2` the truncated integrals `∫_{1/(N+1)}^{N+1} t^(a−1) ψ(t) dt`, with
`ψ(t) = Σ_{n ≥ 1} exp(−π n² t)`, form a located cut whose point is the sum of the termwise Mellin
values `Σ_{n ≥ 1} (1/(π n²))^a Γ(a)`, i.e. `Γ_ℝ(2a) ζ(2a)` for `2a > 1`. The exchange of the sum
over `n` with the integral is justified by absolute convergence
(`MeasureTheory.hasSum_integral_of_summable_integral_norm`), the summability being
`Σ n^(−2a) < ∞` for `2a > 1`.

Literature: Riemann (1859); Edwards §1.6. Archimedean step: T3 `mellin_theta_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.MellinThetaCut

open Filter Topology MeasureTheory Set QOU.Core.CutLimit

/-- **Mellin transform of `θ − 1`, sum and integral exchanged, as a located cut.** -/
theorem mellin_theta_convergesTo {a : ℝ} (ha : 1 / 2 < a) :
    ConvergesTo
      (fun N : ℕ => ∫ t in Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1),
        t ^ (a - 1) * ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t)))
      (∑' n : ℕ, (1 / (Real.pi * (((n : ℝ) + 1) ^ 2))) ^ a * Real.Gamma a) := by
  have ha0 : 0 < a := by linarith
  set F : ℕ → ℝ → ℝ := fun n t =>
    t ^ (a - 1) * Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t)) with hF
  have hrn : ∀ n : ℕ, 0 < Real.pi * (((n : ℝ) + 1) ^ 2) := fun n => by positivity
  have hint : ∀ n : ℕ, IntegrableOn (F n) (Ioi 0) := by
    intro n
    have := integrableOn_rpow_mul_exp_neg_mul_rpow (p := 1) (s := a - 1)
      (b := Real.pi * (((n : ℝ) + 1) ^ 2)) (by linarith) one_pos (hrn n)
    refine this.congr_fun (fun t _ => ?_) measurableSet_Ioi
    simp [hF, Real.rpow_one]
  have hnn : ∀ n t, t ∈ Ioi (0 : ℝ) → 0 ≤ F n t := fun n t ht =>
    mul_nonneg (Real.rpow_nonneg (le_of_lt ht) _) (Real.exp_pos _).le
  have hval : ∀ n : ℕ, ∫ t in Ioi 0, F n t =
      (1 / (Real.pi * (((n : ℝ) + 1) ^ 2))) ^ a * Real.Gamma a := by
    intro n
    have := Real.integral_rpow_mul_exp_neg_mul_Ioi ha0 (hrn n)
    simpa [hF, neg_mul] using this
  have hnorm : ∀ n : ℕ, ∫ t in Ioi 0, ‖F n t‖ = ∫ t in Ioi 0, F n t := fun n =>
    setIntegral_congr_fun measurableSet_Ioi fun t ht => Real.norm_of_nonneg (hnn n t ht)
  have hsum : Summable (fun n : ℕ => ∫ t in Ioi 0, ‖F n t‖) := by
    simp_rw [hnorm, hval]
    have h2 : Summable (fun n : ℕ => (1 / ((n : ℝ) + 1)) ^ (2 * a)) := by
      have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_rpow.2 (show 1 < 2 * a by linarith))
      refine this.congr fun n => ?_
      have hn : (0 : ℝ) ≤ (n : ℝ) + 1 := by positivity
      simp [Real.inv_rpow hn]
    refine Summable.mul_right _ ((h2.mul_left ((1 / Real.pi) ^ a)).congr fun n => ?_)
    have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have e : 1 / (Real.pi * (((n : ℝ) + 1) ^ 2)) = (1 / Real.pi) * (1 / ((n : ℝ) + 1)) ^ 2 := by
      field_simp
    rw [e, Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_natCast,
      ← Real.rpow_mul (by positivity)]
    norm_num
  have hmeas : ∀ n : ℕ, AEStronglyMeasurable (F n) volume := fun n =>
    (by simp only [hF]; fun_prop : Measurable (F n)).aestronglyMeasurable
  have hfin : ∀ S : Set ℝ, S ⊆ Ioi 0 →
      ∑' n : ℕ, ∫⁻ t in S, ‖F n t‖ₑ ≠ ⊤ := by
    intro S hS
    refine ne_top_of_le_ne_top (b := ∑' n : ℕ, ENNReal.ofReal (∫ t in Ioi 0, ‖F n t‖)) ?_ ?_
    · rw [← ENNReal.ofReal_tsum_of_nonneg (fun n => integral_nonneg fun t => norm_nonneg _) hsum]
      exact ENNReal.ofReal_ne_top
    · refine ENNReal.tsum_le_tsum fun n => ?_
      rw [ofReal_integral_norm_eq_lintegral_enorm (hint n)]
      exact lintegral_mono_set hS
  have hmono : Monotone (fun N : ℕ => Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1)) := by
    intro m n hmn x hx
    have hm : (m : ℝ) ≤ n := by exact_mod_cast hmn
    refine ⟨lt_of_le_of_lt ?_ hx.1, le_trans hx.2 (by linarith)⟩
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have hsub : ∀ N : ℕ, Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1) ⊆ Ioi 0 := fun N x hx =>
    lt_trans (by positivity) hx.1
  have hU : (⋃ N : ℕ, Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1)) = Ioi 0 := by
    ext x
    simp only [mem_iUnion, mem_Ioc, mem_Ioi]
    constructor
    · rintro ⟨N, h1, _⟩
      exact lt_trans (by positivity) h1
    · intro hx
      obtain ⟨N1, h1⟩ := exists_nat_gt (1 / x)
      obtain ⟨N2, h2⟩ := exists_nat_gt x
      refine ⟨max N1 N2, ?_, ?_⟩
      · have : 1 / x < (max N1 N2 : ℕ) + 1 := by
          have : (N1 : ℝ) ≤ (max N1 N2 : ℕ) := by exact_mod_cast le_max_left _ _
          linarith
        rw [div_lt_iff₀ (by positivity)]
        rw [div_lt_iff₀ hx] at this
        linarith
      · have : (N2 : ℝ) ≤ (max N1 N2 : ℕ) := by exact_mod_cast le_max_right _ _
        linarith
  -- termwise convergence of truncated integrals
  have hterm : ∀ n : ℕ, Tendsto
      (fun N : ℕ => ∫ t in Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1), F n t) atTop
      (𝓝 ((1 / (Real.pi * (((n : ℝ) + 1) ^ 2))) ^ a * Real.Gamma a)) := by
    intro n
    have := tendsto_setIntegral_of_monotone (μ := volume) (f := F n)
      (fun N => measurableSet_Ioc) hmono (by rw [hU]; exact hint n)
    rwa [hU, hval n] at this
  -- domination
  have hdom : ∀ N : ℕ, ∀ n : ℕ, ‖∫ t in Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1), F n t‖ ≤
      ∫ t in Ioi 0, ‖F n t‖ := by
    intro N n
    refine (norm_integral_le_integral_norm _).trans ?_
    exact setIntegral_mono_set (hint n).norm
      (ae_restrict_of_forall_mem measurableSet_Ioi fun t _ => norm_nonneg _)
      (Eventually.of_forall (hsub N))
  have hsw : ∀ N : ℕ,
      ∫ t in Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1),
        t ^ (a - 1) * ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t)) =
      ∑' n : ℕ, ∫ t in Ioc (1 / ((N : ℝ) + 1)) ((N : ℝ) + 1), F n t := by
    intro N
    simp_rw [← tsum_mul_left]
    exact integral_tsum (fun n => (hmeas n).restrict) (hfin _ (hsub N))
  have hT := tendsto_tsum_of_dominated_convergence (bound := fun n : ℕ => ∫ t in Ioi 0, ‖F n t‖)
    hsum hterm (Eventually.of_forall hdom)
  refine convergesTo_of_tendstoEps fun ε hε => ?_
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hT ε hε
  exact ⟨N, fun n hn => by
    have := hN n hn; rw [Real.dist_eq, ← hsw n] at this; exact this⟩

end QOU.Transcendental.Zeta.MellinThetaCut
