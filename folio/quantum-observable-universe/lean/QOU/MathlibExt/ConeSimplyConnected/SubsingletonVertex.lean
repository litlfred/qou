import QOU.Transcendental.MathlibExt.ConeSimplyConnected.SimplyConnectedSpace2

/-!
# ConeSimplyConnected: `subsingleton_vertex`

* `subsingleton_vertex`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace classifyingSpace

variable (G : Type u) [Group G]

theorem subsingleton_vertex : Subsingleton ((nerve (SingleObj G)) _⦋0⦌) :=
  ⟨fun _ _ => (groupHomology.barEquiv G 0).injective (Subsingleton.elim _ _)⟩

instance : PathConnectedSpace (classifyingSpace G) :=
  SSet.pathConnectedSpace (subsingleton_vertex G) ((groupHomology.barEquiv G 0).symm 1)

end classifyingSpace
