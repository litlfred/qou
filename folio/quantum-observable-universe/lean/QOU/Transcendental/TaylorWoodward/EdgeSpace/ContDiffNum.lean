/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffDd

set_option autoImplicit false

/-!
# EdgeSpace: `contDiff_num`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

section

variable {n : ℕ∞}

theorem contDiff_num : ContDiff ℝ n (fun z : ℝ × EdgeSpace => angleTop z.1 z.2) :=
  contDiff_angleNum contDiff_fst (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)

end

end EdgeSpace

end

end QOU.TaylorWoodward
