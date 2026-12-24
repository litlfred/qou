import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.IntegralSpeedFnNonneg

/-!
# `HyperbolicMetricSeparation`, step 5 of 10: `realLen_eq_integral`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T3 realLen_eq_integral
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **`realLen γ = ∫_{Ioc 0 1} g`** — the real length is the Bochner integral of the
speed (the `ofReal`↔`lintegral` bridge). -/
theorem realLen_eq_integral {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y)
    (hL : pathLenH γ 0 1 ≠ ∞) :
    realLen γ = ∫ t in Set.Ioc (0:ℝ) 1, speedFn γ t := by
  have hgintIoc : IntegrableOn (speedFn γ) (Set.Ioc (0:ℝ) 1) :=
    (speedFn_integrableOn hγ hL).mono_set Set.Ioc_subset_Icc_self
  have hgnnIoc : 0 ≤ᵐ[volume.restrict (Set.Ioc (0:ℝ) 1)] speedFn γ :=
    (ae_restrict_iff' measurableSet_Ioc).mpr
      (ae_of_all _ (fun t ht => speedFn_nonneg hγ (Set.Ioc_subset_Icc_self ht)))
  have hbridge : ENNReal.ofReal (∫ t in Set.Ioc (0:ℝ) 1, speedFn γ t) = pathLenH γ 0 1 := by
    rw [ofReal_integral_eq_lintegral_ofReal hgintIoc hgnnIoc]
    exact MeasureTheory.setLIntegral_congr Ioc_ae_eq_Icc
  rw [realLen, ← hbridge, ENNReal.toReal_ofReal (integral_speedFn_nonneg hγ)]

/-! ### The height ceiling `z t ≤ x₂ · e^L` -/

end QOU.Archimedean.HyperbolicMetric
