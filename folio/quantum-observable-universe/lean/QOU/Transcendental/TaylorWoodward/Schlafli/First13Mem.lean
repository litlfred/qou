/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.First03Mem

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `first13_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem first13_mem (h : y ∈ tetDom) : first13 y ∈ tetDom := swap02_mem (swap23_mem h)

end EdgeSpace

end

end QOU.TaylorWoodward
