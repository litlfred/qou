/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffAngleNum

set_option autoImplicit false

/-!
# EdgeSpace: `contDiff_F1`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

section

variable {n : ℕ∞}

theorem contDiff_F1 : ContDiff ℝ n fun y : EdgeSpace => triDet y.1 y.2.2.1 y.2.2.2.1 := contDiff_tri (by fun_prop) (by fun_prop) (by fun_prop)

end

end EdgeSpace

end

end QOU.TaylorWoodward
