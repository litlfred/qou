/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.FirstCoordinateShift
import QOU.Transcendental.TaylorWoodward.UniformTaylor
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Shift

set_option autoImplicit false

/-!
# ShiftTaylor: `hasDerivAt_shift`
-/

set_option linter.unusedSectionVars false

namespace MathlibExt

open Topology Filter Set

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]

/-- the derivative in the first coordinate -/
noncomputable def dx (f : ℝ × P → ℝ) (y : ℝ × P) : ℝ := fderiv ℝ f y (1, 0)

theorem hasDerivAt_shift {f : ℝ × P → ℝ} {y : ℝ × P} {s : ℝ} (h : DifferentiableAt ℝ f (shift y s)) :
    HasDerivAt (fun s => f (shift y s)) (dx f (shift y s)) s :=
  h.hasFDerivAt.comp_hasDerivAt s (((hasDerivAt_id s).const_add y.1).prodMk (hasDerivAt_const s y.2))

end MathlibExt
