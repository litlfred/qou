/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Topology.ContinuousMap.Units
import Mathlib.Analysis.Complex.Liouville

/-!
# The parametrised circle and the pairing on the torus

The circle is parametrised by `[0, 2π]`, and a continuous function on the torus pairs two continuous functions on the circle. Definitions only.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

attribute [local instance] Measure.Subtype.measureSpace

/-- The parameter interval of the circle. -/
abbrev CircleParam := Icc (0:ℝ) (2 * Real.pi)

/-- The parameter interval has finite length. -/
instance isFiniteMeasure_circleParam : IsFiniteMeasure (volume : Measure CircleParam) :=
  ⟨by rw [Measure.Subtype.volume_univ measurableSet_Icc.nullMeasurableSet]; exact measure_Icc_lt_top⟩

/-- The torus has finite area. -/
instance isFiniteMeasure_circleParam_prod : IsFiniteMeasure (volume : Measure (CircleParam × CircleParam)) := by
  rw [Measure.volume_eq_prod]; infer_instance

/-- The parametrised circle, as a continuous function on the parameter interval. -/
noncomputable def circleKernel (c : ℂ) (r : ℝ) : C(CircleParam, ℂ) := ⟨fun θ => circleMap c r θ, by fun_prop⟩

/-- The bilinear pairing -/
noncomputable def torusPairing (expNegIntegral : C(CircleParam × CircleParam, ℂ)) : C(CircleParam, ℂ) →L[ℂ] C(CircleParam, ℂ) →L[ℂ] ℂ :=
  LinearMap.mkContinuous₂
    (LinearMap.mk₂ ℂ (fun k l => ∫ p : CircleParam × CircleParam, k p.1 * l p.2 * expNegIntegral p)
      (fun k k' l => by
        rw [← integral_add]
        · refine integral_congr_ae (Eventually.of_forall fun p => ?_); simp; ring
        all_goals exact (Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _)))
      (fun a k l => by
        rw [smul_eq_mul, ← integral_const_mul]; refine integral_congr_ae (Eventually.of_forall fun p => ?_); simp; ring)
      (fun k l l' => by
        rw [← integral_add]
        · refine integral_congr_ae (Eventually.of_forall fun p => ?_); simp; ring
        all_goals exact (Continuous.integrable_of_hasCompactSupport (by fun_prop) (HasCompactSupport.of_compactSpace _)))
      (fun a k l => by
        rw [smul_eq_mul, ← integral_const_mul]; refine integral_congr_ae (Eventually.of_forall fun p => ?_); simp; ring))
    (‖expNegIntegral‖ * (volume : Measure (CircleParam × CircleParam)).real univ) (fun k l => by
      simp only [LinearMap.mk₂_apply]
      refine (norm_integral_le_of_norm_le_const (C := ‖k‖ * ‖l‖ * ‖expNegIntegral‖) (Eventually.of_forall fun p => ?_)).trans
        (le_of_eq (by ring))
      rw [norm_mul, norm_mul]
      gcongr <;> exact ContinuousMap.norm_coe_le_norm _ _)

end Complex
