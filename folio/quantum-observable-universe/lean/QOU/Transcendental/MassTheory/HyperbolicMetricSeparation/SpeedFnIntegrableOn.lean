import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.SpeedFnAesm

/-!
# `HyperbolicMetricSeparation`, step 3 of 10: `speedFn_integrableOn`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T1 speedFn_integrableOn
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- On a finite-length admissible path, the speed integrand is integrable on
`Icc 0 1`. -/
theorem speedFn_integrableOn {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y)
    (hL : pathLenH γ 0 1 ≠ ∞) : IntegrableOn (speedFn γ) (Set.Icc (0:ℝ) 1) := by
  refine ⟨speedFn_aesm hγ, ?_⟩
  have hgnn : 0 ≤ᵐ[volume.restrict (Set.Icc (0:ℝ) 1)] speedFn γ :=
    (ae_restrict_iff' measurableSet_Icc).mpr (ae_of_all _ (fun t ht => speedFn_nonneg hγ ht))
  rw [hasFiniteIntegral_iff_ofReal hgnn]
  -- pathLenH γ = ∫⁻ ofReal (speedFn γ) on Icc, which is < ∞
  have : ∫⁻ t in Set.Icc (0:ℝ) 1, ENNReal.ofReal (speedFn γ t) = pathLenH γ 0 1 := rfl
  rw [this]; exact lt_top_iff_ne_top.mpr hL

end QOU.Archimedean.HyperbolicMetric
