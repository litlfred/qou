/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.LevyContinuity.Tightness
import QOU.Transcendental.MathlibExt.ProkhorovSelection

/-!
# Lévy's continuity theorem on the line

If the characteristic functions of probability measures `μₙ` on `ℝ` converge pointwise to the
characteristic function of a probability measure `ν`, then `μₙ → ν` weakly.

The family is tight, so every subsequence has a weakly convergent further subsequence. Its limit has
the characteristic function of `ν`, so it is `ν`.

Archimedean step: T3 `tendsto_of_tendsto_charFun`

-- Ref: [billingsley1995]
-/

set_option autoImplicit false

open Filter Topology MeasureTheory

namespace MeasureTheory.ProbabilityMeasure

/-- **Lévy's continuity theorem.** -/
theorem tendsto_of_tendsto_charFun {μs : ℕ → ProbabilityMeasure ℝ} {ν : ProbabilityMeasure ℝ}
    (h : ∀ t : ℝ, Tendsto (fun n => charFun (μs n : Measure ℝ) t) atTop
      (𝓝 (charFun (ν : Measure ℝ) t))) :
    Tendsto μs atTop (𝓝 ν) := by
  refine tendsto_of_subseq_tendsto fun ns hns => ?_
  obtain ⟨φ, hφ, ρ, hρ⟩ := exists_subseq_tendsto_of_isTightMeasureSet (fun n => μs (ns n))
    (isTightMeasureSet_of_tendsto_charFun fun t => (h t).comp hns)
  suffices e : ρ = ν from ⟨φ, e ▸ hρ⟩
  refine toMeasure_injective (Measure.ext_of_charFun (funext fun t => ?_))
  refine tendsto_nhds_unique ?_ ((h t).comp (hns.comp hφ.tendsto_atTop))
  let f : BoundedContinuousFunction ℝ ℂ := BoundedContinuousFunction.innerProbChar t
  have hf := (tendsto_iff_forall_integral_rclike_tendsto ℂ).mp hρ f
  simpa only [charFun_eq_integral_innerProbChar] using hf

end MeasureTheory.ProbabilityMeasure
