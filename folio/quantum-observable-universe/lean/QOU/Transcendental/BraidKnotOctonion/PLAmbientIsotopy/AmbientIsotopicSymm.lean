import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.AmbientIsotopicRefl
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 8 of 10: `AmbientIsotopic.symm`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 AmbientIsotopic.symm
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]


omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **Ambient isotopy is symmetric.** Run the isotopy backwards and undo its end. -/
theorem AmbientIsotopic.symm {L L' : PolygonalLink ℝ E} (h : AmbientIsotopic L L') :
    AmbientIsotopic L' L :=
  let ⟨I⟩ := h; ⟨I.symm⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- Both isotopies run at once, `t ↦ J.H t ∘ I.H t`. -/
def AmbientIsotopy.trans {L L' L'' : PolygonalLink ℝ E} (I : AmbientIsotopy L L')
    (J : AmbientIsotopy L' L'') : AmbientIsotopy L L'' := by
  refine { H := fun t => (I.H t).trans (J.H t)
           continuous := ?_
           continuous_symm := ?_
           start := ?_
           e := I.e.trans J.e
           finish := ?_ }
  · exact J.continuous.comp (continuous_fst.prodMk I.continuous)
  · exact I.continuous_symm.comp (continuous_fst.prodMk J.continuous_symm)
  · intro x
    simp [I.start, J.start]
  · intro i
    obtain ⟨φ, hφ, hH⟩ := I.finish i
    obtain ⟨ψ, hψ, hK⟩ := J.finish (I.e i)
    exact ⟨ψ ∘ φ, hψ.comp hφ, fun t => by
      simp only [Homeomorph.trans_apply, hH, hK, Equiv.trans_apply, Function.comp]⟩


end QOU.MathlibExt.PL
