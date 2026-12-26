/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.AbsEDom

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `th_absE`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace EdgeSpace

theorem th_absE (y : EdgeSpace) : edgeAngle (absE y) = edgeAngle y := by
  simp only [edgeAngle, edgeCos, absE, angleTop, faceProd, angleNum, triDet_abs, Real.cosh_abs]

end EdgeSpace

end

end QOU.TaylorWoodward
