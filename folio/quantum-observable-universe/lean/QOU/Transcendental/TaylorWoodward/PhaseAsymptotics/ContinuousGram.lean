/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.IsOpenTetDom

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `continuous_gram`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace EdgeSpace

theorem continuous_gram : Continuous gram := by
  unfold gram; fun_prop

end EdgeSpace

end

end QOU.TaylorWoodward
