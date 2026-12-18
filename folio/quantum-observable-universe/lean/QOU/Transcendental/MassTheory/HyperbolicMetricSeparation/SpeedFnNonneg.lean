import QOU.Transcendental.MassTheory.HyperbolicMetric
import QOU.Transcendental.MassTheory.HyperbolicMetric.DHEqZeroHeight

/-!
# `HyperbolicMetricSeparation`, step 1 of 10: `speedFn_nonneg`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T3 speedFn_nonneg
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-! ### Shared integrability packaging for a finite-length admissible path

The FTC arguments (height ceiling, horizontal bound) both need: the speed
integrand `g = ‖γ'‖/z` is integrable on `Icc 0 1` and its integral is the real
length `L`.  We package it once. -/

/-- The **real hyperbolic length** of a path: `(pathLenH γ).toReal`. -/
noncomputable def realLen (γ : ℝ → E) : ℝ := (pathLenH γ 0 1).toReal

/-- The speed integrand `g t = ‖γ' t‖ / (γ t)₂` whose lintegral is `pathLenH`. -/
noncomputable def speedFn (γ : ℝ → E) : ℝ → ℝ := fun t => ‖deriv γ t‖ / (γ t) 2

theorem speedFn_nonneg {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y)
    {t : ℝ} (ht : t ∈ Set.Icc (0:ℝ) 1) : 0 ≤ speedFn γ t :=
  div_nonneg (norm_nonneg _) (le_of_lt (hγ.mem t ht))

end QOU.Archimedean.HyperbolicMetric
