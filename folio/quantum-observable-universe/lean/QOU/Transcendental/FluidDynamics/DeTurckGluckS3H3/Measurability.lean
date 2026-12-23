/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckHelicityBound
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.MeasureTheory.Integral.Prod

/-!
# DeTurck–Gluck on `S³` and `H³`: the Biot–Savart field is measurable

The parallel transport and the gradient of the distance are data of a `ConstCurvature3Space`. When
both are measurable in the two points, the Biot–Savart field of a measurable vector field is
measurable. `Sphere3/Measurable.lean` and `HyperbolicSpace3/Measurable.lean` prove the hypotheses for
the 3-sphere and for hyperbolic 3-space.

Archimedean step: T3 `aestronglyMeasurable_biotSavartM`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real

variable {g : Geometry}

/-- The parallel transport and the gradient of the distance are measurable. -/
structure ConstCurvature3Space.IsMeasurable (X : ConstCurvature3Space g) : Prop where
  transport : Measurable fun p : (X.M × X.M) × E3 => X.transport p.1.2 p.1.1 p.2
  gradDist : Measurable fun p : X.M × X.M => X.gradDist p.1 p.2

/-- The Biot–Savart field is measurable. -/
theorem aestronglyMeasurable_biotSavartM {X : ConstCurvature3Space g}
    [SecondCountableTopology X.M] (hX : X.IsMeasurable) {Ω : Set X.M}
    [SFinite (X.vol.restrict Ω)] {V : X.M → E3}
    (hV : AEStronglyMeasurable V (X.vol.restrict Ω)) :
    AEStronglyMeasurable (biotSavartM X Ω V) (X.vol.restrict Ω) := by
  have hcross : Measurable (Function.uncurry cross) := by
    have h : ∀ i : Fin 3, Measurable fun v : E3 => v i := fun i =>
      (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.measurable
    have h1 : ∀ i : Fin 3, Measurable fun p : E3 × E3 => p.1 i := fun i => (h i).comp measurable_fst
    have h2 : ∀ i : Fin 3, Measurable fun p : E3 × E3 => p.2 i := fun i => (h i).comp measurable_snd
    have e : Function.uncurry cross = fun p : E3 × E3 => WithLp.toLp 2
        ![p.1 1 * p.2 2 - p.1 2 * p.2 1, p.1 2 * p.2 0 - p.1 0 * p.2 2,
          p.1 0 * p.2 1 - p.1 1 * p.2 0] := by
      funext p
      simp [Function.uncurry, cross, cross_apply]
    rw [e]
    refine (PiLp.continuous_toLp 2 _).measurable.comp (measurable_pi_lambda _ fun i => ?_)
    fin_cases i
    · exact ((h1 1).mul (h2 2)).sub ((h1 2).mul (h2 1))
    · exact ((h1 2).mul (h2 0)).sub ((h1 0).mul (h2 2))
    · exact ((h1 0).mul (h2 1)).sub ((h1 1).mul (h2 0))
  have hV2 : AEMeasurable (fun p : X.M × X.M => V p.2)
      ((X.vol.restrict Ω).prod (X.vol.restrict Ω)) :=
    (hV.comp_quasiMeasurePreserving Measure.quasiMeasurePreserving_snd).aemeasurable
  have hT : AEMeasurable (fun p : X.M × X.M => X.transport p.1 p.2 (V p.2))
      ((X.vol.restrict Ω).prod (X.vol.restrict Ω)) :=
    hX.transport.comp_aemeasurable (measurable_swap.aemeasurable.prodMk hV2)
  have hG : Measurable fun p : X.M × X.M =>
      deriv (kernel g) (dist p.2 p.1) • X.gradDist p.2 p.1 :=
    ((measurable_deriv _).comp (measurable_snd.dist measurable_fst)).smul
      (hX.gradDist.comp measurable_swap)
  exact (hcross.comp_aemeasurable (hT.prodMk hG.aemeasurable)).aestronglyMeasurable.integral_prod_right'

end QOU.FluidDynamics.DeTurckGluck
