import QOU.Transcendental.BraidKnotOctonion.QGaussianObstruction.IntegralSinhHermite

/-!
# The symmetrised Gaussian kills every `P k (2 sinh ξ)` with `k ≥ 1`

For even `k = 2l` the factor `i = l` of the product vanishes; for odd `k` the
symmetry `ξ ↦ -ξ` gives zero.

Archimedean step: T2 integral_twoGaussians
-/

namespace BraidKnotOctonion.QGaussian

open MathlibExt.CrossingMoments MeasureTheory ProbabilityTheory Real Finset

/-- The law of `ξ`: Gaussian of variance `v`, mean `v` or `-v` with equal weights. -/
noncomputable def twoGaussians (v : NNReal) : Measure ℝ :=
  (2⁻¹ : NNReal) • gaussianReal v v + (2⁻¹ : NNReal) • (gaussianReal v v).map (fun ξ => -ξ)

/-- Under the symmetric law every `P k` with `k ≥ 1` has mean zero. -/
theorem integral_twoGaussians (v : NNReal) (k : ℕ) :
    Integrable (fun ξ => scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k) (twoGaussians v) ∧
    ∫ ξ, scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k ∂(twoGaussians v) =
      if k = 0 then 1 else 0 := by
  have hcy : ∀ k, Continuous fun y : ℝ => scaledHermite (exp (4 * v)) y k := by
    intro k
    induction k using Nat.twoStepInduction with
    | zero => exact continuous_const
    | one => exact continuous_id
    | more k h1 h2 =>
      show Continuous fun y : ℝ => y * scaledHermite (exp (4 * v)) y (k + 1) -
        (exp (4 * v) ^ (k + 1) - 1) * scaledHermite (exp (4 * v)) y k
      fun_prop
  have hc : Continuous fun ξ => scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k :=
    (hcy k).comp (by fun_prop)
  have i1 : Integrable (fun ξ => scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k)
      (gaussianReal v v) := by
    simpa using (integral_sinhHermite v k 0).1
  have hneg : (fun ξ => scaledHermite (exp (4 * v)) (exp (-ξ) - exp (- -ξ)) k) =
      fun ξ => (-1) ^ k * scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k := by
    funext ξ
    rw [← scaledHermite_neg, neg_neg, neg_sub]
  have i2 : Integrable (fun ξ => scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) k)
      ((gaussianReal v v).map fun ξ => -ξ) := by
    rw [integrable_map_measure hc.aestronglyMeasurable measurable_neg.aemeasurable]
    show Integrable (fun ξ => scaledHermite (exp (4 * v)) (exp (-ξ) - exp (- -ξ)) k) _
    rw [hneg]; exact i1.const_mul _
  refine ⟨(i1.smul_measure_nnreal).add_measure (i2.smul_measure_nnreal), ?_⟩
  rw [twoGaussians, integral_add_measure i1.smul_measure_nnreal i2.smul_measure_nnreal,
    integral_smul_nnreal_measure, integral_smul_nnreal_measure,
    integral_map measurable_neg.aemeasurable hc.aestronglyMeasurable, hneg, integral_const_mul]
  rcases Nat.even_or_odd k with ⟨l, rfl⟩ | hk
  · by_cases hl : l = 0
    · subst hl
      simp [scaledHermite, NNReal.smul_def]
      norm_num
    · have h0 : ∫ ξ, scaledHermite (exp (4 * v)) (exp ξ - exp (-ξ)) (l + l)
          ∂(gaussianReal v v) = 0 := by
        have h := (integral_sinhHermite v (l + l) 0).2
        simp only [zero_mul, exp_zero, mul_one] at h
        rw [h, prod_eq_zero (i := l) (by simp; omega), mul_zero]
        rw [← exp_nat_mul, ← exp_add, sub_eq_zero, eq_comm, exp_eq_one_iff]
        push_cast
        ring
      rw [h0]
      simp [hl]
  · have h0 : k ≠ 0 := by rintro rfl; simp at hk
    rw [hk.neg_one_pow, if_neg h0]
    simp [NNReal.smul_def]

end BraidKnotOctonion.QGaussian
