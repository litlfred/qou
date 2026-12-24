/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatTurning.ShiftMem

set_option autoImplicit false

/-!
# The turning point near a flat tetrahedron: `phase_shift_deriv`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r σ C c ρ : ℝ}

theorem phase_shift_deriv {s : ℝ} (h : shift y s ∈ tetDom) : HasDerivAt (fun s => phase (shift y s)) (edgeAngle (shift y s)) s := by
  have := HasDerivAt.comp_sub_const (f := fun t => phase (shift (shift y s) t)) s s (by simpa using phase_deriv h)
  refine this.congr_of_eventuallyEq (.of_forall fun u => ?_)
  simp [shift_shift]

end EdgeSpace

end

end QOU.TaylorWoodward
