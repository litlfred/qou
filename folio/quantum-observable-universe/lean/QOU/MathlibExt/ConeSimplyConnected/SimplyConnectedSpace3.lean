import QOU.Transcendental.MathlibExt.ConeSimplyConnected.EdgeNull2

/-!
# ConeSimplyConnected: `simplyConnectedSpace`

* `simplyConnectedSpace`: **The plus construction of a perfect group is simply connected.**
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace plusSpace

variable {P : Type u} [Group P]

open TopCat

/-- **The plus construction of a perfect group is simply connected.** -/
theorem simplyConnectedSpace (hP : commutator P = ⊤) : SimplyConnectedSpace (plusSpace P) := by
  have hr := AcyclicCover.range_proj_eq_top_iff.mpr hP
  obtain ⟨W, hW⟩ := SSet.exists_section (incl P).hom (classifyingSpace.subsingleton_vertex P)
    ((groupHomology.barEquiv P 0).symm 1)
    fun x => edge_null x (hr ▸ Subgroup.mem_top _)
  exact mappingCone.simplyConnectedSpace (f := classifyingSpace.map (AcyclicCover.proj P)) W hW

end plusSpace
