/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.TriDetAbs

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `absE_dom`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace EdgeSpace

theorem absE_dom {y : EdgeSpace} (h : y ∈ edgeDom) : absE y ∈ edgeDom := by
  refine ⟨h.1, ?_, ?_, ?_⟩
  · simpa only [absE, triDet_abs] using h.2.1
  · simpa only [absE, triDet_abs] using h.2.2.1
  · have := h.2.2.2
    simpa only [absE, angleTop, faceProd, angleNum, triDet_abs, Real.cosh_abs] using this

end EdgeSpace

end

end QOU.TaylorWoodward
