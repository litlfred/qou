import MathlibExt.CrossingMoments
import Mathlib.Probability.Distributions.Gaussian.Real

/-!
# A probability measure with the crossing moments, for `q > 1`

Let `v = (log q) / 4`, let `ξ` be Gaussian with variance `v` and mean `v` or
`-v`, each with probability one half, and let `x = 2 sinh ξ / √(q - 1)`.  Then
the `N`-th moment of `x` is the generating function of the perfect matchings of
`N` points by crossings.

The reason: the integral of `(q-1)^(k/2) H k (x) e^(m ξ)` over the Gaussian of
mean `v` is `g (m+k) ∏_{i<k} (1 - q^i q^(-(m+k)/2))`, where `g` is its
moment-generating function.  At `m = 0` and even `k ≥ 2` the factor
`i = k / 2` vanishes.  For odd `k` the symmetry `ξ ↦ -ξ` gives zero.
-/

namespace MathlibExt.CrossingMoments

open MeasureTheory ProbabilityTheory Real Finset

/-- `P k = s ^ k H k (2 sinh ξ / s)` with `s ^ 2 = q - 1`, by its recurrence. -/
noncomputable def sinhHermite (q : ℝ) : ℕ → ℝ → ℝ
  | 0, _ => 1
  | 1, ξ => exp ξ - exp (-ξ)
  | k + 2, ξ => (exp ξ - exp (-ξ)) * sinhHermite q (k + 1) ξ -
      (q ^ (k + 1) - 1) * sinhHermite q k ξ

theorem sinhHermite_eq {q s : ℝ} (hs : s ≠ 0) (hsq : s ^ 2 = q - 1) (ξ : ℝ) :
    ∀ k, sinhHermite q k ξ = s ^ k * hermite q ((exp ξ - exp (-ξ)) / s) k
  | 0 => by simp [sinhHermite, hermite]
  | 1 => by simp only [sinhHermite, hermite, pow_one]; field_simp
  | k + 2 => by
    have hg : (∑ i ∈ range (k + 1), q ^ i) * (q - 1) = q ^ (k + 1) - 1 := geom_sum_mul q _
    rw [sinhHermite, sinhHermite_eq hs hsq ξ (k + 1), sinhHermite_eq hs hsq ξ k, hermite, ← hg,
      ← hsq]
    field_simp
    ring

theorem sinhHermite_neg (q ξ : ℝ) : ∀ k, sinhHermite q k (-ξ) = (-1) ^ k * sinhHermite q k ξ
  | 0 => by simp [sinhHermite]
  | 1 => by simp [sinhHermite]
  | k + 2 => by
    rw [sinhHermite, sinhHermite, sinhHermite_neg q ξ (k + 1), sinhHermite_neg q ξ k, neg_neg]
    ring

/-- `∏_{i<k} (1 - z q^i)` satisfies the recurrence dual to that of the
`q`-Hermite polynomials. -/
theorem prod_recurrence {R : Type*} [CommRing R] (q z : R) (k : ℕ) :
    ∏ i ∈ range (k + 2), (1 - z * q ^ i) =
      ∏ i ∈ range (k + 1), (1 - z * q ^ i) - z * ∏ i ∈ range (k + 1), (1 - z * q * q ^ i) -
        (q ^ (k + 1) - 1) * (z * ∏ i ∈ range k, (1 - z * q * q ^ i)) := by
  have h : ∀ n, ∏ i ∈ range (n + 1), (1 - z * q ^ i) =
      (1 - z) * ∏ i ∈ range n, (1 - z * q * q ^ i) := by
    intro n
    rw [prod_range_succ', pow_zero, mul_one, mul_comm]
    congr 1
    exact prod_congr rfl fun i _ => by ring
  rw [h (k + 1), h k, prod_range_succ]
  ring

variable {v : NNReal}

/-- The integrals against exponentials, with `q = e^(4v)`. -/
theorem integral_sinhHermite (v : NNReal) : ∀ (k : ℕ) (m : ℝ),
    Integrable (fun ξ => sinhHermite (exp (4 * v)) k ξ * exp (m * ξ)) (gaussianReal v v) ∧
    ∫ ξ, sinhHermite (exp (4 * v)) k ξ * exp (m * ξ) ∂(gaussianReal v v) =
      exp ((m + k) * v + (m + k) ^ 2 * v / 2) *
        ∏ i ∈ range k, (1 - exp (-(2 * (m + k) * v)) * exp (4 * v) ^ i)
  | 0, m => by
    refine ⟨by simpa [sinhHermite] using integrable_exp_mul_gaussianReal m, ?_⟩
    have h := mgf_gaussianReal (μ := (v : ℝ)) (v := v) (p := gaussianReal v v)
      (X := id) (by simp) m
    simp only [mgf, id] at h
    simp only [sinhHermite, one_mul, h, Nat.cast_zero, add_zero, range_zero, prod_empty, mul_one]
    ring_nf
  | 1, m => by
    obtain ⟨i1, e1⟩ := integral_sinhHermite v 0 (m + 1)
    obtain ⟨i2, e2⟩ := integral_sinhHermite v 0 (m - 1)
    have hf : (fun ξ => sinhHermite (exp (4 * v)) 1 ξ * exp (m * ξ)) = fun ξ =>
        sinhHermite (exp (4 * v)) 0 ξ * exp ((m + 1) * ξ) -
          sinhHermite (exp (4 * v)) 0 ξ * exp ((m - 1) * ξ) := by
      funext ξ
      simp only [sinhHermite, one_mul, sub_mul, ← exp_add]
      ring_nf
    rw [hf]
    refine ⟨i1.sub i2, ?_⟩
    rw [integral_sub i1 i2, e1, e2]
    simp only [Nat.cast_zero, add_zero, range_zero, prod_empty, mul_one, Nat.cast_one,
      range_one, prod_singleton, pow_zero, mul_sub, ← exp_add]
    ring_nf
  | k + 2, m => by
    obtain ⟨i1, e1⟩ := integral_sinhHermite v (k + 1) (m + 1)
    obtain ⟨i2, e2⟩ := integral_sinhHermite v (k + 1) (m - 1)
    obtain ⟨i3, e3⟩ := integral_sinhHermite v k m
    have hf : (fun ξ => sinhHermite (exp (4 * v)) (k + 2) ξ * exp (m * ξ)) = fun ξ =>
        sinhHermite (exp (4 * v)) (k + 1) ξ * exp ((m + 1) * ξ) -
          sinhHermite (exp (4 * v)) (k + 1) ξ * exp ((m - 1) * ξ) -
          (exp (4 * v) ^ (k + 1) - 1) * (sinhHermite (exp (4 * v)) k ξ * exp (m * ξ)) := by
      funext ξ
      have h1 : exp ((m + 1) * ξ) = exp ξ * exp (m * ξ) := by rw [← exp_add]; ring_nf
      have h2 : exp ((m - 1) * ξ) = exp (-ξ) * exp (m * ξ) := by rw [← exp_add]; ring_nf
      rw [sinhHermite, h1, h2]
      ring
    rw [hf]
    refine ⟨(i1.sub i2).sub (i3.const_mul _), ?_⟩
    have h12 := integral_sub (i1.sub i2) (i3.const_mul (exp (4 * v) ^ (k + 1) - 1))
    simp only [Pi.sub_apply] at h12
    rw [h12, integral_sub i1 i2, integral_const_mul, e1, e2, e3]
    -- the three products in terms of `z = q^(-(m+k+2)/2)`
    set z := exp (-(2 * (m + (k + 2 : ℕ)) * v)) with hz
    have z1 : exp (-(2 * (m + 1 + (k + 1 : ℕ)) * v)) = z := by
      rw [hz]; push_cast; ring_nf
    have z2 : exp (-(2 * (m - 1 + (k + 1 : ℕ)) * v)) = z * exp (4 * v) := by
      rw [hz, ← exp_add]; push_cast; ring_nf
    have z3 : exp (-(2 * (m + k) * v)) = z * exp (4 * v) := by
      rw [hz, ← exp_add]; push_cast; ring_nf
    set g := exp ((m + (k + 2 : ℕ)) * v + (m + (k + 2 : ℕ)) ^ 2 * v / 2) with hg
    have g1 : exp ((m + 1 + (k + 1 : ℕ)) * v + (m + 1 + (k + 1 : ℕ)) ^ 2 * v / 2) = g := by
      rw [hg]; push_cast; ring_nf
    have g2 : exp ((m - 1 + (k + 1 : ℕ)) * v + (m - 1 + (k + 1 : ℕ)) ^ 2 * v / 2) = g * z := by
      rw [hg, hz, ← exp_add]; push_cast; ring_nf
    have g3 : exp ((m + k) * v + (m + k) ^ 2 * v / 2) = g * z := by
      rw [hg, hz, ← exp_add]; push_cast; ring_nf
    rw [z1, z2, z3, g1, g2, g3, prod_recurrence]
    ring

/-- At `m = 0` the integral vanishes for even `k ≥ 2`. -/
theorem integral_sinhHermite_even (v : NNReal) {l : ℕ} (hl : l ≠ 0) :
    ∫ ξ, sinhHermite (exp (4 * v)) (l + l) ξ ∂(gaussianReal v v) = 0 := by
  have h := (integral_sinhHermite v (l + l) 0).2
  simp only [zero_mul, exp_zero, mul_one] at h
  rw [h, prod_eq_zero (i := l) (by simp; omega), mul_zero]
  rw [← exp_nat_mul, ← exp_add, sub_eq_zero, eq_comm, exp_eq_one_iff]
  push_cast
  ring

/-- The law of `ξ`: Gaussian of variance `v`, mean `v` or `-v` with equal weights. -/
noncomputable def twoGaussians (v : NNReal) : Measure ℝ :=
  (2⁻¹ : NNReal) • gaussianReal v v + (2⁻¹ : NNReal) • (gaussianReal v v).map (fun ξ => -ξ)

instance (v : NNReal) : IsProbabilityMeasure (twoGaussians v) := by
  constructor
  have h : ((gaussianReal (v : ℝ) v).map fun ξ => -ξ) Set.univ = 1 := by
    rw [Measure.map_apply measurable_neg MeasurableSet.univ]; simp
  simp only [twoGaussians, Measure.add_apply, Measure.smul_apply, h, measure_univ]
  rw [ENNReal.smul_def, smul_eq_mul, mul_one, ← ENNReal.coe_add]
  norm_num

theorem sinhHermite_continuous (q : ℝ) : ∀ k, Continuous (sinhHermite q k)
  | 0 => continuous_const
  | 1 => by
    show Continuous fun ξ : ℝ => exp ξ - exp (-ξ)
    fun_prop
  | k + 2 => by
    have h1 := sinhHermite_continuous q (k + 1)
    have h2 := sinhHermite_continuous q k
    have : sinhHermite q (k + 2) = fun ξ => (exp ξ - exp (-ξ)) * sinhHermite q (k + 1) ξ -
      (q ^ (k + 1) - 1) * sinhHermite q k ξ := by funext ξ; rw [sinhHermite]
    rw [this]; fun_prop

/-- Under the symmetric law every `P k` with `k ≥ 1` has mean zero. -/
theorem integral_twoGaussians (v : NNReal) (k : ℕ) :
    Integrable (sinhHermite (exp (4 * v)) k) (twoGaussians v) ∧
    ∫ ξ, sinhHermite (exp (4 * v)) k ξ ∂(twoGaussians v) = if k = 0 then 1 else 0 := by
  have hc := sinhHermite_continuous (exp (4 * v)) k
  have i1 : Integrable (sinhHermite (exp (4 * v)) k) (gaussianReal v v) := by
    simpa using (integral_sinhHermite v k 0).1
  have hneg : (fun ξ => sinhHermite (exp (4 * v)) k (-ξ)) =
      fun ξ => (-1) ^ k * sinhHermite (exp (4 * v)) k ξ := by
    funext ξ; exact sinhHermite_neg _ _ _
  have i2 : Integrable (sinhHermite (exp (4 * v)) k)
      ((gaussianReal v v).map fun ξ => -ξ) := by
    rw [integrable_map_measure hc.aestronglyMeasurable measurable_neg.aemeasurable]
    show Integrable (fun ξ => sinhHermite (exp (4 * v)) k (-ξ)) _
    rw [hneg]; exact i1.const_mul _
  refine ⟨(i1.smul_measure_nnreal).add_measure (i2.smul_measure_nnreal), ?_⟩
  rw [twoGaussians, integral_add_measure i1.smul_measure_nnreal i2.smul_measure_nnreal,
    integral_smul_nnreal_measure, integral_smul_nnreal_measure,
    integral_map measurable_neg.aemeasurable hc.aestronglyMeasurable, hneg, integral_const_mul]
  rcases Nat.even_or_odd k with ⟨l, rfl⟩ | hk
  · by_cases hl : l = 0
    · subst hl
      simp [sinhHermite, NNReal.smul_def]
      norm_num
    · rw [integral_sinhHermite_even v hl]
      simp [hl]
  · have h0 : k ≠ 0 := by rintro rfl; simp at hk
    rw [hk.neg_one_pow, if_neg h0]
    simp [NNReal.smul_def]

/-- **A probability measure with the crossing moments.** -/
theorem exists_probability_crossingMoment {q : ℝ} (hq : 1 < q) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      ∀ N : ℕ, Integrable (fun x => x ^ N) μ ∧ ∫ x, x ^ N ∂μ = crossingMoment q N := by
  have hL : 0 < log q := log_pos hq
  obtain ⟨v, hv⟩ : ∃ v : NNReal, exp (4 * v) = q :=
    ⟨⟨log q / 4, by positivity⟩, by
      show exp (4 * (log q / 4)) = q
      rw [mul_div_cancel₀ _ four_ne_zero, exp_log (by linarith)]⟩
  obtain ⟨s, hs0, hs⟩ : ∃ s : ℝ, s ≠ 0 ∧ s ^ 2 = q - 1 :=
    ⟨√(q - 1), (sqrt_pos.2 (by linarith)).ne', sq_sqrt (by linarith)⟩
  have hX : Continuous fun ξ : ℝ => (exp ξ - exp (-ξ)) / s := by fun_prop
  refine ⟨(twoGaussians v).map fun ξ => (exp ξ - exp (-ξ)) / s,
    Measure.isProbabilityMeasure_map hX.aemeasurable, fun N => ?_⟩
  have hexp : (fun ξ : ℝ => ((exp ξ - exp (-ξ)) / s) ^ N) = fun ξ =>
      ∑ f ∈ involutions N, q ^ (crossings f).card *
        ((s ^ (opens f).card)⁻¹ * sinhHermite (exp (4 * v)) (opens f).card ξ) := by
    funext ξ
    rw [pow_eq_sum_involutions q]
    refine sum_congr rfl fun f _ => ?_
    rw [hv, sinhHermite_eq hs0 hs, inv_mul_cancel_left₀ (pow_ne_zero _ hs0)]
  have hint : ∀ f ∈ involutions N, Integrable (fun ξ => q ^ (crossings f).card *
      ((s ^ (opens f).card)⁻¹ * sinhHermite (exp (4 * v)) (opens f).card ξ)) (twoGaussians v) :=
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

end MathlibExt.CrossingMoments
