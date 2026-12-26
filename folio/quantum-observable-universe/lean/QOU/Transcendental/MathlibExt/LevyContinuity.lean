/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.LevyContinuity.TightPi
import QOU.Transcendental.MathlibExt.LevyContinuity.Tightness
import QOU.Transcendental.MathlibExt.LevyContinuity.WeakOfTight

/-!
# Lévy's continuity theorem in finitely many variables

Let `μₙ` and `ν` be probability measures on `ℝ^ι`, `ι` finite. If
`∫ e^{i ⟨t, x⟩} dμₙ → ∫ e^{i ⟨t, x⟩} dν` for every `t`, then `μₙ → ν` weakly.

The coordinates have convergent characteristic functions, so each is tight, so the sequence is.

Archimedean step: T3 `tendsto_of_tendsto_integral_exp`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

open Filter Topology Set MeasureTheory

namespace MeasureTheory

variable {ι : Type*} [Fintype ι]

/-- **Lévy's continuity theorem in finitely many variables.** -/
theorem ProbabilityMeasure.tendsto_of_tendsto_integral_exp [DecidableEq ι]
    {μs : ℕ → ProbabilityMeasure (ι → ℝ)} {ν : ProbabilityMeasure (ι → ℝ)}
    (h : ∀ t : ι → ℝ, Tendsto (fun n => ∫ x, Complex.exp ((∑ i, t i * x i : ℝ) * Complex.I)
      ∂(μs n : Measure (ι → ℝ))) atTop (𝓝 (∫ x, Complex.exp ((∑ i, t i * x i : ℝ) * Complex.I)
        ∂(ν : Measure (ι → ℝ))))) :
    Tendsto μs atTop (𝓝 ν) := by
  have hcf : ∀ (μ : Measure (ι → ℝ)) (i : ι) (s : ℝ),
      charFun (μ.map fun x : ι → ℝ => x i) s =
        ∫ x, Complex.exp ((∑ j, (Pi.single i s : ι → ℝ) j * x j : ℝ) * Complex.I) ∂μ :=
    fun μ i s => by
      rw [charFun_apply_real, integral_map (measurable_pi_apply i).aemeasurable
        (Continuous.aestronglyMeasurable (by fun_prop))]
      refine integral_congr_ae (Eventually.of_forall fun x => ?_)
      have : ∑ j, (Pi.single i s : ι → ℝ) j * x j = s * x i := by
        rw [Finset.sum_eq_single i (fun j _ hj => by rw [Pi.single_eq_of_ne hj, zero_mul])
          fun hi => (hi (Finset.mem_univ i)).elim, Pi.single_eq_same]
      simp only [this, Complex.ofReal_mul]
  refine TrigPoly.tendsto_of_isTight_of_tendsto_integral_exp (isTightMeasureSet_pi fun i => ?_) h
  rw [← range_comp]
  have : ∀ ρ : ProbabilityMeasure (ι → ℝ),
      IsProbabilityMeasure ((ρ : Measure (ι → ℝ)).map fun x : ι → ℝ => x i) := fun ρ =>
    Measure.isProbabilityMeasure_map (measurable_pi_apply i).aemeasurable
  have hν := this ν
  have hμ : ∀ n, IsProbabilityMeasure (((Measure.map fun x : ι → ℝ => x i) ∘
      fun n => (μs n : Measure (ι → ℝ))) n) := fun n => this (μs n)
  refine isTightMeasureSet_of_tendsto_charFun
    (ν := (ν : Measure (ι → ℝ)).map fun x : ι → ℝ => x i) fun s => ?_
  simp only [Function.comp_apply, hcf]
  exact h (Pi.single i s)

end MeasureTheory
