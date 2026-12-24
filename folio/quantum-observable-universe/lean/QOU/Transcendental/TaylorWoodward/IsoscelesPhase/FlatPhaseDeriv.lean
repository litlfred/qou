/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.FlatPhaseZero

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `flatPhase_deriv`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem flatPhase_deriv (h : y ∈ isoDom) : HasDerivAt (fun s => flatPhase (shift y s)) (arcAngle ic y) 0 := by
  have c : ContinuousAt (fun t : ℝ => arcAngle ic ((t, y.2) : IsoSpace)) y.1 :=
    (contDiffAt_ang (contDiffAt_ic (n := 0) h) (ic_sq_lt h)).continuousAt.comp (f := fun t : ℝ => ((t, y.2) : IsoSpace)) (by fun_prop)
  have d := intervalIntegral.integral_hasDerivAt_right (integrable_ang y.2 0 y.1)
    (measurable_ang y.2).stronglyMeasurable.stronglyMeasurableAtFilter c
  have e : HasDerivAt (fun s => ∫ t in (0 : ℝ)..(y.1 + s), arcAngle ic ((t, y.2) : IsoSpace)) (arcAngle ic y) 0 :=
    HasDerivAt.comp_const_add (f := fun u => ∫ t in (0 : ℝ)..u, arcAngle ic ((t, y.2) : IsoSpace)) y.1 0 (by rw [add_zero]; exact d)
  exact HasDerivAt.const_add (Real.pi * (y.2.1 + y.2.2.1 + y.2.2.2)) e

end IsoSpace

end

end QOU.TaylorWoodward
