/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.MeasurableAng

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `integrable_ang`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem integrable_ang (q : ℝ × ℝ × ℝ) (a b : ℝ) : IntervalIntegrable (fun t : ℝ => arcAngle ic ((t, q) : IsoSpace)) volume a b := by
  refine (intervalIntegrable_const (c := Real.pi)).mono_fun (measurable_ang q).aestronglyMeasurable
    (Eventually.of_forall fun t => ?_)
  dsimp only [arcAngle]
  rw [Real.norm_of_nonneg (Real.arccos_nonneg _), Real.norm_of_nonneg Real.pi_pos.le]
  exact Real.arccos_le_pi _

end IsoSpace

end

end QOU.TaylorWoodward
