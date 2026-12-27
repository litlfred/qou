import QOU.Transcendental.BringsSurface.CartanJet.CommutingFamily
import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.TendstoEulerOrderedProdIsFundSol
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The multiplicative integral in commuting directions is an exponential

The ordered products of a connection `∑ aᵢ(t) Eᵢ`, with the `Eᵢ` pairwise commuting and the `aᵢ`
continuous on `[0, 1]`, converge to `exp (∑ (∫ aᵢ) Eᵢ)`. `tendsto_orderedProd_cartan` is the case
of one direction.

Archimedean step: T3 tendsto_orderedProd_commuting

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormOneClass A]

/-- **Abelianisation in the limit, for commuting directions.** -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem tendsto_orderedProd_commuting {ι : Type*} (I : Finset ι) (E : ι → A)
    (hE : ∀ i ∈ I, ∀ j ∈ I, Commute (E i) (E j)) {a : ι → ℝ → ℂ}
    (ha : ∀ i ∈ I, ContinuousOn (a i) (Icc 0 1)) :
    Tendsto (eulerOrderedProd fun t => ∑ i ∈ I, a i t • E i) atTop
      (𝓝 (exp ℂ (∑ i ∈ I, (∫ t in (0 : ℝ)..1, a i t) • E i))) := by
  let b : ι → ℝ → ℂ := fun i => IccExtend zero_le_one ((Icc (0 : ℝ) 1).restrict (a i))
  have hb : ∀ i ∈ I, Continuous (b i) := fun i hi =>
    (continuousOn_iff_continuous_restrict.mp (ha i hi)).Icc_extend'
  have hab : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, b i t = a i t := fun i t ht => by
    simp [b, IccExtend_of_mem _ _ ht]
  let F : ι → ℝ → ℂ := fun i t => ∫ s in (0 : ℝ)..t, b i s
  have hU : IsLinearFundSol (fun t => ∑ i ∈ I, a i t • E i)
      fun t => exp ℂ (∑ i ∈ I, F i t • E i) := by
    refine ⟨by simp [F], fun t ht => ?_⟩
    have h := hasDerivWithinAt_exp_sum I E hE F (fun i => b i t) (s := Icc 0 1) (t := t)
      fun i hi => ((hb i hi).integral_hasStrictDerivAt 0 t).hasDerivAt.hasDerivWithinAt
    simpa only [hab _ t ht] using h
  have hF1 : ∀ i, F i 1 = ∫ t in (0 : ℝ)..1, a i t := fun i =>
    intervalIntegral.integral_congr fun t ht => hab i t (by rwa [uIcc_of_le zero_le_one] at ht)
  simp only [← hF1]
  exact tendsto_eulerOrderedProd_isFundSol
    (continuousOn_finset_sum _ fun i hi => (ha i hi).smul continuousOn_const) hU

end QOU.Transcendental.BringsSurface
