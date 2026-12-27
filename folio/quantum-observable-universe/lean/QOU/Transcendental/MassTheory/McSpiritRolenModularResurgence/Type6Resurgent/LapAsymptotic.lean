import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Resurgent.NormKerSumLe

/-!
# McSpirit–Rolen, Corollary 1.6 (c): `lap_asymptotic`

A step of `Type6Resurgent`.

Archimedean step: T2 lap_asymptotic
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- **Watson's lemma** for one lateral sum. -/
theorem lap_asymptotic {N : ℕ} (hN : 1 ≤ N) {θ : ℝ} (hθ : Real.cos θ ≠ 0)
    (hs : 0 < Real.sin θ) :
    (fun t : ℝ => lap (kerSum dd aa (dk 1)) θ (I * t) -
      ∑ n ∈ Finset.range N, n.factorial * cc n * (I * t) ^ n) =O[𝓝[>] 0]
        fun t : ℝ => (t : ℂ) ^ N := by
  obtain ⟨C, hC⟩ := norm_kerSum_le hN hθ
  refine IsBigO.of_bound (C * N.factorial / Real.sin θ ^ (N + 1)) ?_
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht : (0 : ℝ) < t := ht
  have ht0 : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
  have hr : (exp (θ * I) / (I * t)).re = Real.sin θ / t := by
    rw [← ee_re, ← div_ofReal_re, ee]; congr 1; field_simp
  have hw : 0 < (exp (θ * I) / (I * t)).re := by rw [hr]; positivity
  have i1 := (lap_type6 hw hθ).1
  have i2 : ∀ n ∈ Finset.range N,
      IntegrableOn (lapIntg (fun u => cc n * u ^ n) θ (I * t)) (Ioi 0) :=
    fun n _ => (lap_monomial hw (cc n) n).1
  have e1 : ∀ s ∈ Ioi (0 : ℝ), lapIntg (kerSum dd aa (dk 1)) θ (I * t) s -
      ∑ n ∈ Finset.range N, lapIntg (fun u => cc n * u ^ n) θ (I * t) s =
      lapIntg (kerSum dd aa (dk N)) θ (I * t) s := fun s _ => by
    simp only [lapIntg]
    rw [kerSum_split hN hθ, ← Finset.sum_mul, ← Finset.mul_sum]; ring
  have e2 : lap (kerSum dd aa (dk 1)) θ (I * t) -
      ∑ n ∈ Finset.range N, n.factorial * cc n * (I * t) ^ n =
      (I * t)⁻¹ * ∫ s in Ioi (0 : ℝ), lapIntg (kerSum dd aa (dk N)) θ (I * t) s := by
    rw [← setIntegral_congr_fun measurableSet_Ioi e1, integral_sub i1 (integrable_finset_sum _ i2),
      integral_finset_sum _ i2, mul_sub, Finset.mul_sum, lap]
    congr 1
    refine Finset.sum_congr rfl fun n _ => ?_
    have := (lap_monomial hw (cc n) n).2
    rw [lap] at this
    rw [this]; ring
  have h4 : ‖∫ s in Ioi (0 : ℝ), lapIntg (kerSum dd aa (dk N)) θ (I * t) s‖ ≤
      C * (N.factorial / (Real.sin θ / t) ^ (N + 1)) := by
    rw [hr] at hw
    rw [← integral_pow_mul_exp_real hw N, ← integral_const_mul]
    refine norm_integral_le_of_norm_le ((integrable_pow_mul_exp hw N).const_mul C)
      ((ae_restrict_mem measurableSet_Ioi).mono fun s hs' => ?_)
    rw [lapIntg, norm_mul, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_exp, neg_re,
      re_mul_ofReal, hr]
    calc _ ≤ Real.exp (-(Real.sin θ / t * s)) * (C * s ^ N) := by gcongr; exact hC s hs'
      _ = _ := by ring
  rw [e2, norm_mul, norm_inv, norm_mul, norm_I, one_mul, norm_real, Real.norm_of_nonneg ht.le,
    norm_pow, norm_real, Real.norm_of_nonneg ht.le]
  calc _ ≤ t⁻¹ * (C * (N.factorial / (Real.sin θ / t) ^ (N + 1))) := by gcongr
    _ = _ := by rw [div_pow, pow_succ t]; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
