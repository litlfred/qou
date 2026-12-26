/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Tight
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import QOU.Transcendental.MathlibExt.LevyContinuity.TrigPolyApprox

/-!
# Tightness and convergence of exponential integrals give weak convergence

Let `μₙ` be a tight sequence of probability measures on `ℝ^ι`, `ι` finite, with
`∫ e^{i ⟨t, x⟩} dμₙ → ∫ e^{i ⟨t, x⟩} dν` for every `t`, where `ν` is a probability measure. Then
`μₙ → ν` weakly.

The integrals of trigonometric polynomials converge. A bounded continuous function is close to one
on a compact set that carries almost all the mass, and the polynomial is bounded elsewhere.

Archimedean step: T3 `tendsto_of_isTight_of_tendsto_integral_exp`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace TrigPoly

variable {ι : Type*} [Fintype ι]

theorem continuous_eval (r : ℝ) (c : (ι → ℤ) →₀ ℂ) : Continuous (eval r c) := by
  unfold eval Finsupp.sum
  fun_prop

theorem integral_eval (ρ : Measure (ι → ℝ)) [IsProbabilityMeasure ρ] (r : ℝ)
    (c : (ι → ℤ) →₀ ℂ) :
    ∫ x, eval r c x ∂ρ =
      ∑ n ∈ c.support, c n * ∫ x, Complex.exp ((∑ i, r * n i * x i : ℝ) * Complex.I) ∂ρ := by
  simp only [eval, Finsupp.sum]
  rw [integral_finset_sum]
  · exact Finset.sum_congr rfl fun n _ => integral_const_mul _ _
  · intro n _
    refine Integrable.const_mul ?_ _
    refine (integrable_const (1 : ℝ)).mono'
      (Continuous.aestronglyMeasurable (by fun_prop)) (Eventually.of_forall fun x => ?_)
    rw [Complex.norm_exp_ofReal_mul_I]

/-- The error of replacing `f` by its trigonometric approximation. -/
theorem norm_integral_sub_le (ρ : Measure (ι → ℝ)) [IsProbabilityMeasure ρ]
    (f : BoundedContinuousFunction (ι → ℝ) ℝ) {K : Set (ι → ℝ)} (hKm : MeasurableSet K)
    {δ : ℝ} (hδ : 0 ≤ δ) (hρ : ρ Kᶜ ≤ ENNReal.ofReal δ) {r : ℝ} {c : (ι → ℤ) →₀ ℂ}
    (h1 : ∀ x ∈ K, ‖eval r c x - f x‖ ≤ δ) (h2 : ∀ x, ‖eval r c x‖ ≤ ‖f‖ + δ) :
    ‖∫ x, eval r c x ∂ρ - ((∫ x, f x ∂ρ : ℝ) : ℂ)‖ ≤ δ + (2 * ‖f‖ + δ) * δ := by
  have hi1 : Integrable (eval r c) ρ :=
    (integrable_const (‖f‖ + δ)).mono' (continuous_eval r c).aestronglyMeasurable
      (Eventually.of_forall h2)
  have hi2 : Integrable (fun x => (f x : ℂ)) ρ := (f.integrable ρ).ofReal
  rw [← integral_complex_ofReal, ← integral_sub hi1 hi2]
  have hC : 0 ≤ 2 * ‖f‖ + δ := by positivity
  have hb : ∀ x, ‖eval r c x - f x‖ ≤ δ + Kᶜ.indicator (fun _ => 2 * ‖f‖ + δ) x := fun x => by
    by_cases hx : x ∈ K
    · rw [indicator_of_notMem (notMem_compl_iff.mpr hx), add_zero]
      exact h1 x hx
    · rw [indicator_of_mem (mem_compl hx)]
      have h3 : ‖(f x : ℂ)‖ ≤ ‖f‖ := by rw [Complex.norm_real]; exact f.norm_coe_le_norm x
      linarith [norm_sub_le (eval r c x) (f x : ℂ), h2 x]
  have hi3 : Integrable (Kᶜ.indicator fun _ : ι → ℝ => 2 * ‖f‖ + δ) ρ :=
    (integrable_const _).indicator hKm.compl
  refine (norm_integral_le_of_norm_le ((integrable_const δ).add hi3)
    (Eventually.of_forall hb)).trans ?_
  simp only [Pi.add_apply]
  rw [integral_add (integrable_const δ) hi3, integral_indicator_const _ hKm.compl, integral_const]
  simp only [measureReal_univ_eq_one, smul_eq_mul]
  have h4 : ρ.real Kᶜ ≤ δ := ENNReal.toReal_le_of_le_ofReal hδ hρ
  nlinarith

/-- **Tightness and convergence of exponential integrals give weak convergence.** -/
theorem tendsto_of_isTight_of_tendsto_integral_exp {μs : ℕ → ProbabilityMeasure (ι → ℝ)}
    {ν : ProbabilityMeasure (ι → ℝ)}
    (ht : IsTightMeasureSet (range fun n => (μs n : Measure (ι → ℝ))))
    (h : ∀ t : ι → ℝ, Tendsto (fun n => ∫ x, Complex.exp ((∑ i, t i * x i : ℝ) * Complex.I)
      ∂(μs n : Measure (ι → ℝ))) atTop (𝓝 (∫ x, Complex.exp ((∑ i, t i * x i : ℝ) * Complex.I)
        ∂(ν : Measure (ι → ℝ))))) :
    Tendsto μs atTop (𝓝 ν) := by
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  intro f
  rw [Metric.tendsto_atTop]
  intro η hη
  set δ : ℝ := min 1 (η / (4 * (2 * ‖f‖ + 2))) with hδ
  have hC : 0 < 2 * ‖f‖ + 2 := by positivity
  have hδ0 : 0 < δ := lt_min one_pos (by positivity)
  have hδ1 : δ ≤ 1 := min_le_left _ _
  have hδη : δ + (2 * ‖f‖ + δ) * δ ≤ η / 4 := by
    have h1 : δ * (2 * ‖f‖ + 2) ≤ η / 4 := by
      have := mul_le_mul_of_nonneg_right (min_le_right 1 (η / (4 * (2 * ‖f‖ + 2)))) hC.le
      refine this.trans (le_of_eq ?_)
      field_simp
    nlinarith
  obtain ⟨K, hK, hKμ⟩ := IsTightMeasureSet_iff_exists_isCompact_measure_compl_le.mp
    (ht.union (isTightMeasureSet_singleton (μ := (ν : Measure (ι → ℝ))))) (ENNReal.ofReal δ)
    (ENNReal.ofReal_pos.mpr hδ0)
  obtain ⟨r, c, h1, h2⟩ := exists_trigPoly_approx f hK hδ0
  have hP : Tendsto (fun n => ∫ x, eval r c x ∂(μs n : Measure (ι → ℝ))) atTop
      (𝓝 (∫ x, eval r c x ∂(ν : Measure (ι → ℝ)))) := by
    simp only [integral_eval]
    exact tendsto_finset_sum _ fun n _ => (h fun i => r * n i).const_mul (c n)
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hP (η / 4) (by positivity)
  refine ⟨N, fun n hn => ?_⟩
  have e1 := (norm_integral_sub_le (μs n : Measure (ι → ℝ)) f hK.measurableSet hδ0.le
    (hKμ _ (Or.inl ⟨n, rfl⟩)) h1 h2).trans hδη
  have e2 := (norm_integral_sub_le (ν : Measure (ι → ℝ)) f hK.measurableSet hδ0.le
    (hKμ _ (Or.inr rfl)) h1 h2).trans hδη
  have e3 := hN n hn
  rw [dist_eq_norm] at e3
  rw [dist_eq_norm, ← Complex.norm_real, Complex.ofReal_sub]
  generalize ∫ x, eval r c x ∂(μs n : Measure (ι → ℝ)) = P at e1 e3
  generalize ∫ x, eval r c x ∂(ν : Measure (ι → ℝ)) = Q at e2 e3
  generalize ((∫ x, f x ∂(μs n : Measure (ι → ℝ)) : ℝ) : ℂ) = a at e1 ⊢
  generalize ((∫ x, f x ∂(ν : Measure (ι → ℝ)) : ℝ) : ℂ) = b at e2 ⊢
  have e4 : a - b = (P - Q) - (P - a) + (Q - b) := by ring
  rw [e4]
  linarith [norm_add_le ((P - Q) - (P - a)) (Q - b), norm_sub_le (P - Q) (P - a)]

end TrigPoly
