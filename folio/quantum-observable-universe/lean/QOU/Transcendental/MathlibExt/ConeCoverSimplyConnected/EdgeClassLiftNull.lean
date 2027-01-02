import QOU.Transcendental.MathlibExt.ConeCoverSimplyConnected.EdgeClassTuple

/-!
# ConeCoverSimplyConnected: `edgeClass_lift_null`

* `incl`: the inclusion of the covering of `BP`.
* `edgeClass_lift_null`: the edges of a copy of `BA` are null-homotopic.

Archimedean step: T3 `edgeClass_lift_null`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.coneCover

open SSet nerveCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q} (a : A →* P)
  (h : ∀ x, π (a x) = 1)

/-- The inclusion of the covering of `BP`. -/
noncomputable abbrev incl : toTop.obj (nerveCover π) ⟶ coneCover a h :=
  doubleCylinder.incl (left a h) (right Q A)

/-- The edges of a copy of `BA` are null-homotopic. -/
theorem edgeClass_lift_null (q : Q) (z : (nerve (SingleObj A)) _⦋1⦌)
    (y : (copies Q (nerve (SingleObj A))) _⦋1⦌) (hy : y = (copies.incl q _).app _ z)
    {v v' : (nerveCover π) _⦋0⦌} (k : vert ((nerveCover.lift a h).app _ y) 0 = v)
    (k' : vert ((nerveCover.lift a h).app _ y) 1 = v') :
    ∃ H, edgeClass (incl a h).hom ((nerveCover.lift a h).app _ y) 0 1 k k' = eqToHom H := by
  have pt (t) : pointOf y t = toTop.map (copies.incl q _) (pointOf z t) := by
    rw [hy]; exact (toTop_map_pointOf _ z t).symm
  have h₀ := classifyingSpace.subsingleton_vertex A
  let x₀ := (groupHomology.barEquiv A 0).symm 1
  have ends : pointOf y (vertices 1 1) = pointOf y (vertices 1 0) :=
    (pt _).trans ((congrArg _ ((pointOf_vertices h₀ x₀ z 1).trans
      (pointOf_vertices h₀ x₀ z 0).symm)).trans (pt _).symm)
  obtain ⟨H, main⟩ := doubleCylinder.edge_null (left a h) (right Q A) (𝟙 _) (𝟙 _)
    (nerveCover.lift a h) rfl y ends
    (fun t => (congrArg (right Q A) (pt t)).trans ((copies.map_toPoint_incl _ _ _).trans
      (congrArg (right Q A) (pt _)).symm))
  have hv : vertexPoint v' = vertexPoint v := by
    rw [← k, ← k', pointOf_vert, pointOf_vert, ← toTop_map_pointOf, ← toTop_map_pointOf, ends]
  refine ⟨fg_congr (congrArg _ hv.symm), (congrArg (fun f => eqToHom _ ≫ f ≫ eqToHom _) main).trans ?_⟩
  exact (congrArg (eqToHom _ ≫ ·) (eqToHom_trans _ _)).trans (eqToHom_trans _ _)

end TopCat.coneCover
