import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Watson.ReIMulDir

/-!
# McSpirit–Rolen, Theorem 1.5: Watson's lemma

A step of `Theorem15`.

Archimedean step: T2 watson
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

set_option maxHeartbeats 600000 in
/-- **Watson's lemma.** The Borel–Laplace sums of `φ` along `i(0, ε)` have the asymptotic
series `φ`. -/
theorem watson {φ : PowerSeries ℂ} {θ : ℝ} {f : ℝ → ℂ}
    (h : ∀ᶠ t : ℝ in 𝓝[>] 0, IsBorelLaplaceSum φ θ (I * t) (f t)) (N : ℕ) :
    (fun t : ℝ => f t - ∑ n ∈ Finset.range N, PowerSeries.coeff n φ * (I * t) ^ n)
      =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ N := by
  have key : ∀ (φ : PowerSeries ℂ) (f : ℝ → ℂ), (∀ n < N, PowerSeries.coeff n φ = 0) →
      (∀ᶠ t : ℝ in 𝓝[>] 0, IsBorelLaplaceSum φ θ (I * t) (f t)) →
      f =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ N := by
    intro φ f hφ h
    obtain ⟨t₀, h₀, ht₀⟩ := (h.and self_mem_nhdsWithin).exists
    have ht₀ : 0 < t₀ := ht₀
    obtain ⟨hre, B, hg, ha, hi, -⟩ := h₀
    rw [re_I_mul_dir] at hre
    have hσ : 0 < Real.sin θ := pos_of_mul_pos_right hre ht₀.le
    have hnorm : ∀ t s : ℝ, 0 < t → ‖laplaceIntegrand B θ (I * t) s‖ =
        Real.exp (-(Real.sin θ / t * s)) * ‖B (s * exp (θ * I))‖ := fun t s ht => by
      rw [laplaceIntegrand, norm_mul, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_exp]
      congr 2
      have ht' : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
      rw [show -((s : ℂ) * exp (θ * I)) / (I * t) = ((s / t : ℝ) : ℂ) * (I * exp (θ * I)) by
        push_cast; field_simp; simp, re_ofReal_mul, I_mul_re, exp_ofReal_mul_I_im]
      field_simp
    obtain ⟨r, C, hr, hC, hB⟩ := hg.norm_le (N := N) fun n hn => by
      rw [coeff_borel_one', hφ n hn, zero_div]
    set K := ∫ s in Ioi (0 : ℝ), ‖laplaceIntegrand B θ (I * t₀) s‖ with hK
    have hK0 : 0 ≤ K := integral_nonneg fun _ => norm_nonneg _
    have hmeas : AEStronglyMeasurable (fun s : ℝ => B (s * exp (θ * I)))
        (volume.restrict (Ioi 0)) := by
      refine ContinuousOn.aestronglyMeasurable (fun s hs => ?_) measurableSet_Ioi
      exact ((ha s (le_of_lt hs)).continuousAt.comp (f := fun s : ℝ => (s : ℂ) * exp (θ * I))
        (by fun_prop)).continuousWithinAt
    -- the comparison
    have hbd : ∀ t : ℝ, 0 < t → t < t₀ → ∀ s ∈ Ioi (0 : ℝ),
        ‖laplaceIntegrand B θ (I * t) s‖ ≤ C * (Real.exp (-(Real.sin θ / t * s)) * s ^ N) +
          Real.exp (Real.sin θ * r / t₀) * Real.exp (-(Real.sin θ * r * t⁻¹)) *
            ‖laplaceIntegrand B θ (I * t₀) s‖ := fun t ht htt s hs => by
      have hs : 0 < s := hs
      rw [hnorm t s ht, hnorm t₀ s ht₀]
      rcases le_or_gt s r with h1 | h1
      · have := hB (s * exp (θ * I)) (by
          rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg hs.le]
          exact h1)
        rw [norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg hs.le] at this
        refine le_add_of_le_of_nonneg ?_ (by positivity)
        calc _ ≤ Real.exp (-(Real.sin θ / t * s)) * (C * s ^ N) := by gcongr
          _ = _ := by ring
      · refine le_add_of_nonneg_of_le (by positivity) ?_
        rw [← mul_assoc, ← Real.exp_add, ← Real.exp_add]
        gcongr
        have h2 : t₀⁻¹ ≤ t⁻¹ := inv_anti₀ ht htt.le
        have h3 : 0 ≤ Real.sin θ * ((s - r) * (t⁻¹ - t₀⁻¹)) :=
          mul_nonneg hσ.le (mul_nonneg (by linarith) (by linarith))
        simp only [div_eq_mul_inv]; nlinarith
    have hdom : ∀ t : ℝ, 0 < t → IntegrableOn (fun s : ℝ =>
        C * (Real.exp (-(Real.sin θ / t * s)) * s ^ N) +
          Real.exp (Real.sin θ * r / t₀) * Real.exp (-(Real.sin θ * r * t⁻¹)) *
            ‖laplaceIntegrand B θ (I * t₀) s‖) (Ioi 0) := fun t ht =>
      ((integrable_pow_mul_exp (div_pos hσ ht) N).const_mul C).add (hi.norm.const_mul _)
    have hval : ∀ᶠ t : ℝ in 𝓝[>] 0, ‖f t‖ ≤ C * N.factorial / Real.sin θ ^ (N + 1) * t ^ N +
        K * Real.exp (Real.sin θ * r / t₀) * t ^ (-1 : ℝ) *
          Real.exp (-(Real.sin θ * r * t⁻¹)) := by
      filter_upwards [h, self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds ht₀)]
        with t h1 h2 h3
      have h2 : 0 < t := h2
      have hint : IntegrableOn (laplaceIntegrand B θ (I * t)) (Ioi 0) := by
        refine (hdom t h2).mono' ?_ ((ae_restrict_mem measurableSet_Ioi).mono (hbd t h2 h3))
        exact ((by fun_prop : Continuous fun s : ℝ =>
          exp (-(s * exp (θ * I)) / (I * t))).aestronglyMeasurable.mul hmeas).mul_const _
      have e1 := h1.unique ⟨h1.1, B, hg, ha, hint, rfl⟩
      have e2 : ‖∫ s in Ioi (0 : ℝ), laplaceIntegrand B θ (I * t) s‖ ≤
          C * (N.factorial / (Real.sin θ / t) ^ (N + 1)) +
            Real.exp (Real.sin θ * r / t₀) * Real.exp (-(Real.sin θ * r * t⁻¹)) * K := by
        refine (norm_integral_le_of_norm_le (hdom t h2)
          ((ae_restrict_mem measurableSet_Ioi).mono (hbd t h2 h3))).trans_eq ?_
        rw [integral_add ((integrable_pow_mul_exp (div_pos hσ h2) N).const_mul C)
          (hi.norm.const_mul _), integral_const_mul, integral_const_mul,
          integral_pow_mul_exp_real (div_pos hσ h2)]
      rw [e1, norm_mul, norm_inv, norm_mul, norm_I, one_mul, norm_real, Real.norm_of_nonneg h2.le,
        Real.rpow_neg_one]
      refine (mul_le_mul_of_nonneg_left e2 (inv_nonneg.2 h2.le)).trans_eq ?_
      rw [div_pow, pow_succ t]; field_simp
    have hb2 := isBigO_of_flat (u := fun t => ((K * Real.exp (Real.sin θ * r / t₀) * t ^ (-1 : ℝ) *
      Real.exp (-(Real.sin θ * r * t⁻¹)) : ℝ) : ℂ)) (C := K * Real.exp (Real.sin θ * r / t₀))
      (ε := Real.sin θ * r) (by positivity) (by positivity) (-1) (by
        filter_upwards [self_mem_nhdsWithin] with t ht
        have ht : 0 < t := ht
        rw [norm_real, Real.norm_of_nonneg (by positivity)]) N
    have hb1 : (fun t : ℝ => ((C * N.factorial / Real.sin θ ^ (N + 1) * t ^ N : ℝ) : ℂ))
        =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ N := by
      push_cast; exact (isBigO_refl _ _).const_mul_left _
    refine (IsBigO.of_bound 1 ?_).trans (hb1.norm_left.add hb2.norm_left)
    filter_upwards [hval, self_mem_nhdsWithin] with t h1 h2
    have h2 : 0 < t := h2
    rw [one_mul, norm_real, norm_real, Real.norm_of_nonneg (r := C * _ / _ * _) (by positivity),
      Real.norm_of_nonneg (r := K * _ * _ * _) (by positivity), Real.norm_of_nonneg (by positivity)]
    exact h1
  set P : Polynomial ℂ := ∑ n ∈ Finset.range N,
    Polynomial.C (PowerSeries.coeff n φ) * Polynomial.X ^ n with hP
  have hev : ∀ z : ℂ, P.eval z = ∑ n ∈ Finset.range N, PowerSeries.coeff n φ * z ^ n := fun z => by
    simp [hP, Polynomial.eval_finset_sum]
  refine key (φ + PowerSeries.C (-1) * (P : PowerSeries ℂ)) _ (fun n hn => ?_) ?_
  · rw [map_add, PowerSeries.coeff_C_mul, Polynomial.coeff_coe, hP,
      Polynomial.finset_sum_coeff, Finset.sum_eq_single n
        (fun k _ hk => by rw [Polynomial.coeff_C_mul_X_pow, if_neg (Ne.symm hk)])
        (fun h => absurd (Finset.mem_range.2 hn) h), Polynomial.coeff_C_mul_X_pow, if_pos rfl]
    ring
  · filter_upwards [h, self_mem_nhdsWithin] with t h1 h2
    have h2 : 0 < t := h2
    have h3 : (I * t : ℂ) ≠ 0 := by simp [h2.ne']
    have h4 : 0 < Real.cos (θ - (I * t : ℂ).arg) := by
      have h5 := h1.1
      rw [mul_comm I, arg_real_mul _ h2, arg_I, Real.cos_sub_pi_div_two]
      rw [re_I_mul_dir] at h5
      exact pos_of_mul_pos_right h5 h2.le
    have := h1.add ((isBorelLaplaceSum_polynomial P h4 h3).const_mul (-1))
    rwa [hev, neg_one_mul, ← sub_eq_add_neg] at this

end QOU.MassTheory.McSpiritRolenModularResurgence
