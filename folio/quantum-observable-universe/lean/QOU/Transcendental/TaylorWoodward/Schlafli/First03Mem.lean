/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.Quartic

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `first03_mem`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

/-- the edges `03, 13, 23` moved to the first place -/
def first03 (y : EdgeSpace) : EdgeSpace := swap12 (swap23 y)

def first13 (y : EdgeSpace) : EdgeSpace := swap02 (swap23 y)

def first23 (y : EdgeSpace) : EdgeSpace := swap12 (swap23 (swap02 y))

theorem first03_mem (h : y ∈ tetDom) : first03 y ∈ tetDom := swap12_mem (swap23_mem h)

end EdgeSpace

end

end QOU.TaylorWoodward
