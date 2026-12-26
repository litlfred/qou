/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.TetrahedronLabels
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase
import QOU.Transcendental.TaylorWoodward.LabelSpread

set_option autoImplicit false

/-!
# The asymptotics nearLabels isosceles tetrahedra, for all labels
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation IsoSpace

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

theorem halfTanh_mul (x : ℝ) : halfTanh x * Real.sinh x = Real.cosh x - 1 := by
  have c := (Real.cosh_pos (x / 2)).ne'
  have s := Real.sinh_two_mul (x / 2)
  have k := Real.cosh_two_mul (x / 2)
  have q := Real.cosh_sq (x / 2)
  rw [show 2 * (x / 2) = x by ring] at s k
  rw [halfTanh, s, k]
  field_simp
  linear_combination -q

end IsoSpace

end

end QOU.TaylorWoodward
