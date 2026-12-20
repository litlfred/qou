import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover.OstarNonempty
import QOU.Transcendental.BraidKnotOctonion.CechSubdivCover
import QOU.Transcendental.BraidKnotOctonion.CechEdgeSubdiv
import QOU.Transcendental.BraidKnotOctonion.CechSameNerve

/-!
# `CechSubdivCover`, step 3 of 6: `fam_subdiv`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSubdivCover` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fam_subdiv
-/

set_option linter.unusedSectionVars false

open CategoryTheory Opposite TopologicalSpace
open CentralExtension.CechGerbe

namespace CentralExtension.Cech.PL

variable {X : Type} [TopologicalSpace X]

section StepCover

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
  {ι₀ : Type} {U₀ : ι₀ → Opens X}

namespace Tri

variable (T : Tri X) {a b : T.V} (hab : a ≠ b)


theorem fam_subdiv (x : Option T.V) : (T.subdiv hab).fam x = tr T.H (T.nstar (a := a) (b := b) x) :=
  rfl


end Tri
end StepCover
end CentralExtension.Cech.PL
