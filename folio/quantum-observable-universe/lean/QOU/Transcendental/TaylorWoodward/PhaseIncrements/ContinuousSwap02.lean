/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseIncrements.IsPhaseS02

set_option autoImplicit false

/-!
# Moving two labels at a vertex: `continuous_swap02`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

section increments

variable {ι : Type*} {l : Filter ι} {Φ : EdgeSpace → ℝ} {h : ι → ℝ} {y : ι → EdgeSpace} {p : EdgeSpace}

/-- shifting the edge `12` -/
def shiftB (y : EdgeSpace) (s : ℝ) : EdgeSpace := swap02 (shift (swap02 y) s)

/-- shifting the edge `13` -/
def shiftD (y : EdgeSpace) (s : ℝ) : EdgeSpace := swap23 (shiftB (swap23 y) s)

theorem continuous_swap02 : Continuous swap02 := by unfold swap02; fun_prop

end increments

end

end QOU.TaylorWoodward
