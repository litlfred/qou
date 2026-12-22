import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues.ClassEqOneIffNval
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron
import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2Injective
import QOU.Core.Cech.SplitCore
import QOU.Core.CutLimit

/-!
# `CechNerveValues`, step 5 of 6: `nval_ofNval`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveValues` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nval_ofNval
-/


open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {ι : Type} {U : ι → Opens X}


omit [DiscreteTopology G] in
theorem nval_ofNval (V : ι → ι → ι → G)
    (hV : ∀ i j k l, ((U i ⊓ U j ⊓ U k ⊓ U l : Opens X) : Set X).Nonempty →
      V i j k * V i k l = V j k l * V i j l) (i j k : ι)
    (hne : ((U i ⊓ U j ⊓ U k : Opens X) : Set X).Nonempty) :
    nval (ofNval V hV).toTwoCochain i j k = V i j k := by
  rw [nval, dif_pos hne]; rfl


end CentralExtension.Cech
