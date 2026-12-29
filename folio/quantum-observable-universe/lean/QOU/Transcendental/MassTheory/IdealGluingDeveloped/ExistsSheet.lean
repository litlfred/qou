import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevPtEqIff

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The developed space of an ideal gluing: `exists_sheet`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `exists_sheet`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The developed space is locally finite**: every point has a neighbourhood that meets only finitely
many developed tetrahedra. -/
theorem exists_sheet {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    (x : DevSpace D) : ∃ (St : Finset (TetIdx D.toGluing D.pair 0)) (V : Set (DevSpace D)),
      IsOpen V ∧ x ∈ V ∧ ∀ k y (hy : y ∈ D.devTile k), devPt k y hy ∈ V → k ∈ St := by
  letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
  haveI : DiscreteTopology (TetIdx D.toGluing D.pair 0) := ⟨rfl⟩
  obtain ⟨⟨⟨j, y⟩, hy⟩, rfl⟩ := Quotient.exists_rep x
  obtain ⟨St, U, hU, hyU, -, hcov, -, hcl, hjoin⟩ := placed_dev_star D hC j y hy
  have hsymm : ∀ {z k k'}, D.devRel z k k' → D.devRel z k' k := fun h =>
    Relation.EqvGen.symm _ _ h
  refine ⟨St, {e | dev D e ∈ U ∧ ∀ k z (hz : z ∈ D.devTile k), devPt k z hz = e → k ∈ St}, ?_,
    ⟨hyU, fun k z hz e => ?_⟩, fun k z hz h => h.2 k z hz rfl⟩
  · refine (isQuotientMap_quot_mk (r := (devSetoid D.devTile D.devRel).r)).isOpen_preimage.1 ?_
    have : (Quot.mk (devSetoid D.devTile D.devRel).r ⁻¹' {e : DevSpace D | dev D e ∈ U ∧
        ∀ k z (hz : z ∈ D.devTile k), devPt k z hz = e → k ∈ St} : Set (TilePt D.devTile)) =
        Subtype.val ⁻¹' ((St : Set (TetIdx D.toGluing D.pair 0)) ×ˢ U) := by
      ext ⟨⟨k, z⟩, hz⟩
      constructor
      · exact fun h => ⟨h.2 k z hz rfl, h.1⟩
      · rintro ⟨h1, h2⟩
        refine ⟨h2, fun k' z' hz' e => ?_⟩
        obtain ⟨rfl, h3⟩ := (devPt_eq_iff hz' hz).1 e
        exact hcl k h1 _ h2 hz k' (hsymm h3)
    rw [this]
    exact ((isOpen_discrete _).prod hU).preimage continuous_subtype_val
  · obtain ⟨rfl, h3⟩ := (devPt_eq_iff hz hy).1 e
    obtain ⟨k₀, hk₀, hz₀⟩ := Set.mem_iUnion₂.1 (hcov hyU)
    exact hcl k₀ hk₀ _ hyU hz₀ k
      (hsymm (Relation.EqvGen.trans _ _ _ h3 (hjoin k₀ hk₀)))

end QOU.Archimedean.IdealPoincareGlobalStep
