/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesPhase.FlatPhaseDeriv

set_option autoImplicit false

/-!
# The phase of isosceles tetrahedra: `deriv_of_shift`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace MathlibExt.SlowOscillation MeasureTheory

noncomputable section

namespace IsoSpace

variable {y : IsoSpace}

/-- a derivative along the shift is a derivative in the first coordinate -/
theorem deriv_of_shift {F : IsoSpace → ℝ} {t v : ℝ} {q : ℝ × ℝ × ℝ} (h : HasDerivAt (fun s => F (shift ((t, q) : IsoSpace) s)) v 0) :
    HasDerivAt (fun u => F (u, q)) v t := by
  have := HasDerivAt.comp_sub_const (f := fun s => F (shift ((t, q) : IsoSpace) s)) t t (by rwa [sub_self])
  refine this.congr_of_eventuallyEq (Eventually.of_forall fun u => ?_)
  simp [shift]

end IsoSpace

end

end QOU.TaylorWoodward
