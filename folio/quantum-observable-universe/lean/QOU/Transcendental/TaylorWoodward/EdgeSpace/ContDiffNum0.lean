/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffNum

set_option autoImplicit false

/-!
# EdgeSpace: `contDiff_num0`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

section

variable {n : ℕ∞}

theorem contDiff_num0 : ContDiff ℝ n (fun y : EdgeSpace => angleTop 0 y) :=
  contDiff_angleNum contDiff_const (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)

end

end EdgeSpace

end

end QOU.TaylorWoodward
