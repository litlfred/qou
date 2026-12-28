/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Tight
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import QOU.Transcendental.MathlibExt.LevyContinuity.TrigPolyError
import QOU.Transcendental.MathlibExt.LevyContinuity.TrigPolyIntegral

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
