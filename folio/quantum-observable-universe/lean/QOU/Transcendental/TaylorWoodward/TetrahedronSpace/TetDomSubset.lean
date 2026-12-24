/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronSpace.MemDomIff

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries: `tetDom_subset`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem tetDom_subset : tetDom ⊆ edgeDom := fun _ h => (mem_dom_iff h.1.1 h.2.1.1 h.2.1.2.1).2 h.2.2

end EdgeSpace

end

end QOU.TaylorWoodward
