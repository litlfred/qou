import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv.Homeo
import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv

/-!
# `CechEdgeSubdiv`, step 4 of 4: `homeo_symm_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 homeo_symm_apply
-/

open Topology TopologicalSpace

set_option linter.unusedSectionVars false

namespace CentralExtension.Cech.PL

variable {V : Type} [Fintype V] [DecidableEq V]

variable {F : Finset (Finset V)} {a b : V}

theorem homeo_symm_apply (hab : a ≠ b) (p : PSpace F) :
    ((homeo F hab).symm p).1 = bwd a b p.1 := rfl

end CentralExtension.Cech.PL
