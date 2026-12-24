/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.First13Mem

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `first23_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem first23_mem (h : y ∈ tetDom) : first23 y ∈ tetDom := swap12_mem (swap23_mem (swap02_mem h))

end EdgeSpace

end

end QOU.TaylorWoodward
