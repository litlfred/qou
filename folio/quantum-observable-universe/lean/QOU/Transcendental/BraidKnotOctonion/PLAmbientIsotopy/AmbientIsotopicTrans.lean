import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicSymm
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 9 of 10: `AmbientIsotopic.trans`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 AmbientIsotopic.trans
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]


omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **Ambient isotopy is transitive.** Run both isotopies at once and compose. -/
theorem AmbientIsotopic.trans {L L' L'' : PolygonalLink ℝ E} (h : AmbientIsotopic L L')
    (h' : AmbientIsotopic L' L'') : AmbientIsotopic L L'' :=
  let ⟨I⟩ := h; let ⟨J⟩ := h'; ⟨I.trans J⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **The ambient isotopy of a relabelling**: `H t = id`; re-indexing a polygon only shifts its
parameter. -/
def AmbientIsotopy.ofRelabel {L L' : PolygonalLink ℝ E} (e : Fin L.k ≃ Fin L'.k)
    (r : Fin L.k → ℕ) (h : ∀ i, L'.comp (e i) = (L.comp i).rotateBy (r i)) :
    AmbientIsotopy L L' :=
  { H := fun _ => Homeomorph.refl E
    continuous := continuous_snd
    continuous_symm := continuous_snd
    start := fun _ => rfl
    e := e
    finish := fun i => ⟨fun t => t + -((r i : ℝ) / ((L.comp i).n + 1)),
      OrientedReparam.add_const _, fun t => by
        rw [h i, Polygon.param_rotateBy]
        simp⟩ }


end QOU.MathlibExt.PL
