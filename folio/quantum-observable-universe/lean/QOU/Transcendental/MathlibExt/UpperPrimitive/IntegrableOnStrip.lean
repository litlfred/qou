import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.MeasureTheory.Integral.ExpDecay

/-!
# A continuous function on the strip with exponential decay is integrable

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 integrableOn_strip
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

/-- A continuous function on the strip with exponential decay is integrable. -/
theorem integrableOn_strip {F : ℝ × ℝ → ℂ} {K : ℝ}
    (hc : ContinuousOn F (Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0))
    (hb : ∀ p ∈ Icc (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ), ‖F p‖ ≤ K * Real.exp (-p.2)) :
    IntegrableOn F (Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0) := by
  have hm : MeasurableSet (Icc (-(1 / 2) : ℝ) (1 / 2) ×ˢ Ioi (0 : ℝ)) :=
    measurableSet_Icc.prod measurableSet_Ioi
  have h1 : IntegrableOn (fun p : ℝ × ℝ => K * Real.exp (-p.2))
      (Icc (-(1 / 2)) (1 / 2) ×ˢ Ioi 0) := by
    rw [IntegrableOn, Measure.volume_eq_prod, ← Measure.prod_restrict]
    have h2 : Integrable (fun _ : ℝ => K) (volume.restrict (Icc (-(1 / 2)) (1 / 2))) :=
      integrable_const K
    have h3 : Integrable (fun t : ℝ => Real.exp (-t)) (volume.restrict (Ioi 0)) := by
      have h := exp_neg_integrableOn_Ioi 0 one_pos
      simp only [neg_mul, one_mul] at h
      exact h
    exact h2.mul_prod h3
  refine Integrable.mono' h1 (hc.aestronglyMeasurable hm) ?_
  filter_upwards [ae_restrict_mem hm] with p hp using hb p hp

end UpperPrimitive
