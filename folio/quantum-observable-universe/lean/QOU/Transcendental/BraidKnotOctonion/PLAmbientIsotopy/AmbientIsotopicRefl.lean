import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy.ApplySymm
import QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy
import BraidKnotOctonion.PLPolygonalLink
import QOU.Core.PLPolygonParam
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Defs

/-!
# `PLAmbientIsotopy`, step 7 of 10: `AmbientIsotopic.refl`

Split from `QOU.Transcendental.BraidKnotOctonion.PLAmbientIsotopy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 AmbientIsotopic.refl
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Int
variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]


omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- **Every link is ambient isotopic to itself.** -/
theorem AmbientIsotopic.refl (L : PolygonalLink ℝ E) : AmbientIsotopic L L :=
  ⟨AmbientIsotopy.refl L⟩

omit [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] in
/-- The reversed isotopy `t ↦ H (1 - t) ∘ (H 1)⁻¹`. -/
def AmbientIsotopy.symm {L L' : PolygonalLink ℝ E} (I : AmbientIsotopy L L') :
    AmbientIsotopy L' L := by
  refine { H := fun t => (I.H 1).symm.trans (I.H (unitInterval.symm t))
           continuous := ?_
           continuous_symm := ?_
           start := ?_
           e := I.e.symm
           finish := ?_ }
  · exact I.continuous.comp ((unitInterval.continuous_symm.comp continuous_fst).prodMk
      ((I.H 1).symm.continuous.comp continuous_snd))
  · exact (I.H 1).continuous.comp (I.continuous_symm.comp
      ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd))
  · intro x
    simp
  · intro j
    obtain ⟨φ, hφ, hH⟩ := I.finish (I.e.symm j)
    rw [Equiv.apply_symm_apply] at hH
    refine ⟨hφ.toOrderIso.symm, hφ.symm, fun t => ?_⟩
    have := hH (hφ.toOrderIso.symm t)
    rw [hφ.apply_symm] at this
    simp only [Homeomorph.trans_apply, unitInterval.symm_one, I.start]
    rw [← this, Homeomorph.symm_apply_apply]


end QOU.MathlibExt.PL
