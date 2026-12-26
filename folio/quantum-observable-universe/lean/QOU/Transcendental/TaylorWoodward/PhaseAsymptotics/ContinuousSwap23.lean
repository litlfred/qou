/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.ContinuousSwap01

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `continuous_swap23`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem continuous_swap23 : Continuous EdgeSpace.swap23 := by unfold EdgeSpace.swap23; fun_prop

end Lab

end

end QOU.TaylorWoodward
