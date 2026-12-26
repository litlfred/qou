/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShiftTaylor
import QOU.Transcendental.TaylorWoodward.HyperbolicRecurrence
import QOU.Transcendental.TaylorWoodward.OscillatingSolution
import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.SpecialFunctions.Sqrt

set_option autoImplicit false

/-!
# EdgeSpace: `contDiff_tri`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

/-- the lengths `x; f, a, b, c, d` of the edges `01; 23, 02, 12, 03, 13` -/
abbrev EdgeSpace := ℝ × (ℝ × ℝ × ℝ × ℝ × ℝ)

namespace EdgeSpace

/-- the product of the two face determinants at the edge `x` -/
def faceProd (y : EdgeSpace) : ℝ :=
  triDet y.1 y.2.2.1 y.2.2.2.1 * triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2

/-- the numerator of the cosine of the exterior angle at `x`, with step `h` -/
def angleTop (h : ℝ) (y : EdgeSpace) : ℝ := angleNum h y.1 y.2.1 y.2.2.1 y.2.2.2.1 y.2.2.2.2.1 y.2.2.2.2.2

/-- nondegenerate tetrahedra, as seen from the edge `x` -/
def edgeDom : Set EdgeSpace :=
  {y | 0 < y.1 ∧ 0 < triDet y.1 y.2.2.1 y.2.2.2.1 ∧ 0 < triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2 ∧ angleTop 0 y ^ 2 < faceProd y}

/-- `cos` of the exterior angle at `x` -/
def edgeCos (y : EdgeSpace) : ℝ := angleTop 0 y / √(faceProd y)

/-- `sin` of the exterior angle at `x` -/
def sn (y : EdgeSpace) : ℝ := √(1 - edgeCos y ^ 2)

/-- the exterior angle at `x` -/
def edgeAngle (y : EdgeSpace) : ℝ := Real.arccos (edgeCos y)

/-- the coefficient of the recurrence -/
def gg (y : EdgeSpace) : ℝ := √(faceProd y) / Real.sinh y.1

/-- the amplitude -/
def waveAmp (y : EdgeSpace) : ℝ := (√(sn y))⁻¹

section

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {n : ℕ∞} {h x f a b c d : V → ℝ}

theorem contDiff_tri (hx : ContDiff ℝ n x) (ha : ContDiff ℝ n a) (hb : ContDiff ℝ n b) :
    ContDiff ℝ n (fun z => triDet (x z) (a z) (b z)) := by
  have x' := Real.contDiff_cosh.comp hx
  have a' := Real.contDiff_cosh.comp ha
  have b' := Real.contDiff_cosh.comp hb
  exact (((contDiff_const.add (((contDiff_const.mul x').mul a').mul b')).sub (x'.pow 2)).sub (a'.pow 2)).sub (b'.pow 2)

end

end EdgeSpace

end

end QOU.TaylorWoodward
