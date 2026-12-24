import QOU.MathlibExt.ConeSimplyConnected.SubsingletonVertex

/-!
# ConeSimplyConnected: `edge_null`

* `edge_null`: an edge of `BP` that comes from the acyclic cover is null-homotopic in `BP⁺`.

Archimedean step: T3 `edge_null`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace plusSpace

variable {P : Type u} [Group P]

open TopCat

/-- An edge of `BP` that comes from the acyclic cover is null-homotopic in `BP⁺`. -/
theorem edge_null (x : (nerve (SingleObj P)) _⦋1⦌)
    (hx : groupHomology.bar x 0 ∈ (AcyclicCover.proj P).range) :
    ∃ h, mapClass (SSet.along (incl P).hom x) (vertices 1 0) (vertices 1 1) = eqToHom h := by
  obtain ⟨a, ha⟩ := hx
  let z := (groupHomology.barEquiv (AcyclicCover P) 1).symm fun _ => a
  have hz : (nerveMap (SingleObj.mapHom _ _ (AcyclicCover.proj P))).app _ z = x := by
    refine groupHomology.bar_injective ?_
    rw [groupHomology.bar_map]
    funext i
    have : groupHomology.bar z = fun _ => a :=
      (groupHomology.barEquiv (AcyclicCover P) 1).apply_symm_apply _
    rw [Function.comp_apply, this, Subsingleton.elim i 0, ha]
  have h₀ := classifyingSpace.subsingleton_vertex (AcyclicCover P)
  let x₀ := (groupHomology.barEquiv (AcyclicCover P) 0).symm 1
  subst hz
  exact doubleCylinder.edge_null (classifyingSpace.map (AcyclicCover.proj P)) (terminal.from _)
    (𝟙 _) (𝟙 _) (nerveMap (SingleObj.mapHom _ _ (AcyclicCover.proj P))) rfl z
    ((SSet.pointOf_vertices h₀ x₀ z 1).trans (SSet.pointOf_vertices h₀ x₀ z 0).symm)
    fun _ => (homeoOfIso terminalIsoPUnit).injective rfl

end plusSpace
