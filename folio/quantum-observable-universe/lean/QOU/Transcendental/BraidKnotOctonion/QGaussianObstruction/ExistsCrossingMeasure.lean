import QOU.Transcendental.BraidKnotOctonion.QGaussianObstruction.IntegralTwoGaussians

/-!
# A probability measure with the crossing moments, for `q > 1`

Let `v = (log q) / 4` and let `ξ` be Gaussian with variance `v` and mean `v` or
`-v`, each with probability one half.  With `s ^ 2 = q - 1`, the `N`-th moment of
`x = 2 sinh ξ / s` is the generating function of the perfect matchings of `N`
points by crossings.

Archimedean step: T2 exists_probability_crossingMoment
-/

namespace BraidKnotOctonion.QGaussian

open MathlibExt.CrossingMoments MeasureTheory ProbabilityTheory Real Finset

/-- **A probability measure with the crossing moments.** -/
theorem exists_probability_crossingMoment {q : ℝ} (hq : 1 < q) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      ∀ N : ℕ, Integrable (fun x => x ^ N) μ ∧ ∫ x, x ^ N ∂μ = crossingMoment q N := by
  have hL : 0 < log q := log_pos hq
  obtain ⟨v, hv⟩ : ∃ v : NNReal, exp (4 * v) = q :=
    ⟨⟨log q / 4, by positivity⟩, by
      show exp (4 * (log q / 4)) = q
      rw [mul_div_cancel₀ _ four_ne_zero, exp_log (by linarith)]⟩
  obtain ⟨s, hs⟩ : ∃ s : ℝ, s ^ 2 = q - 1 := ⟨_, sq_sqrt (by linarith)⟩
  have hs0 : s ≠ 0 := by rintro rfl; linarith [zero_pow (M₀ := ℝ) two_ne_zero]
  have hprob : IsProbabilityMeasure (twoGaussians v) := by
    constructor
    have h : ((gaussianReal (v : ℝ) v).map fun ξ => -ξ) Set.univ = 1 := by
      rw [Measure.map_apply measurable_neg MeasurableSet.univ]; simp
    simp only [twoGaussians, Measure.add_apply, Measure.smul_apply, h, measure_univ]
    rw [ENNReal.smul_def, smul_eq_mul, mul_one, ← ENNReal.coe_add]
    norm_num
  have hX : Continuous fun ξ : ℝ => (exp ξ - exp (-ξ)) / s := by fun_prop
  refine ⟨(twoGaussians v).map fun ξ => (exp ξ - exp (-ξ)) / s,
    Measure.isProbabilityMeasure_map hX.aemeasurable, fun N => ?_⟩
  have hexp : (fun ξ : ℝ => ((exp ξ - exp (-ξ)) / s) ^ N) = fun ξ =>
      ∑ f ∈ involutions N, q ^ (crossings f).card *
        ((s ^ (opens f).card)⁻¹ * scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) (opens f).card) := by
    funext ξ
    rw [pow_eq_sum_involutions q]
    refine sum_congr rfl fun f _ => ?_
    have hy : exp ξ - exp (-ξ) = s * ((exp ξ - exp (-ξ)) / s) := (mul_div_cancel₀ _ hs0).symm
    rw [hv, hy, scaledHermite_mul hs, ← hy, inv_mul_cancel_left₀ (pow_ne_zero _ hs0)]
  have hint : ∀ f ∈ involutions N, Integrable (fun ξ => q ^ (crossings f).card *
      ((s ^ (opens f).card)⁻¹ * scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) (opens f).card)) (twoGaussians v) :=
    fun f _ => ((integral_twoGaussians v _).1.const_mul _).const_mul _
  have hpow : Continuous fun x : ℝ => x ^ N := by fun_prop
  constructor
  · rw [integrable_map_measure hpow.aestronglyMeasurable hX.aemeasurable]
    show Integrable (fun ξ : ℝ => ((exp ξ - exp (-ξ)) / s) ^ N) _
    rw [hexp]
    exact integrable_finset_sum _ hint
  · rw [integral_map hX.aemeasurable hpow.aestronglyMeasurable, hexp, integral_finset_sum _ hint]
    simp only [integral_const_mul, (integral_twoGaussians v _).2]
    exact sum_involutions_eq_crossingMoment q N
      (fun k => (s ^ k)⁻¹ * if k = 0 then 1 else 0) (by simp) (fun k hk => by simp [hk])

end BraidKnotOctonion.QGaussian
