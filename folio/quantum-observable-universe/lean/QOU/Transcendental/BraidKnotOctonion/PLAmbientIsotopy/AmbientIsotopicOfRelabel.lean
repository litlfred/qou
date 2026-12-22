import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicTrans
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 10 of 10: `AmbientIsotopic.of_relabel`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 AmbientIsotopic.of_relabel
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]


omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **A relabelling is an ambient isotopy**, with `H t = id`. -/
theorem AmbientIsotopic.of_relabel {L L' : PolygonalLink ℝ E} (e : Fin L.k ≃ Fin L'.k)
    (r : Fin L.k → ℕ) (h : ∀ i, L'.comp (e i) = (L.comp i).rotateBy (r i)) :
    AmbientIsotopic L L' :=
  ⟨AmbientIsotopy.ofRelabel e r h⟩


end QOU.MathlibExt.PL
