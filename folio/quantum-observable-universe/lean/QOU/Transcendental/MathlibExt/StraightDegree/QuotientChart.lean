import QOU.Transcendental.MathlibExt.StraightDegree.ExistsChart
import MathlibExt.StraightDegree.Orientation

/-!
# A quotient of a geometry is a manifold

Archimedean step: T3 Full.exists_chart_quot

If the geometry fills its hyperplane locally and `p : Y → M` is a surjective local homeomorphism,
every point of `M` has an open neighbourhood homeomorphic to `ℝᵐ⁺¹`. So a compact Hausdorff
quotient has a fundamental class for each orientation (`Geom.Cover.fund`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass
  MathlibExt.FundamentalClass

variable {k : Type} [CommRing k] {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y}
  {M : Type} [TopologicalSpace M] {p : C(Y, M)}

/-- The quotient of a geometry is locally Euclidean. -/
theorem Geom.Full.exists_chart_quot [T2Space Y] (hg : g.Full) (hp : IsLocalHomeomorph p)
    (hs : Function.Surjective p) (y : M) :
    ∃ U : Set M, IsOpen U ∧ y ∈ U ∧ Nonempty (U ≃ₜ EuclideanSpace ℝ (Fin (m + 1))) := by
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨e, hx, he⟩ := hp x
  obtain ⟨U, hU, hxU, hUe, ⟨c⟩⟩ := hg.exists_chart x e.open_source hx
  have h := patch_isOpenEmbedding hp hU (by rw [he]; exact e.injOn.mono hUe)
  exact ⟨range (patch p U), h.isOpen_range, ⟨⟨x, hxU⟩, rfl⟩,
    ⟨h.isEmbedding.toHomeomorph.symm.trans c⟩⟩

/-- The fundamental class of the quotient for an orientation. -/
abbrev Geom.Cover.fund [T2Space Y] [T2Space M] [CompactSpace M] (h : g.Cover p) (hg : g.Full)
    (o : Orientation k M m) :
    (fullCpx k (singular M)).homology (m + 1) :=
  fundamentalClass (E := EuclideanSpace ℝ (Fin (m + 1))) (by simp)
    (hg.exists_chart_quot h.cov.isLocalHomeomorph h.surj) o

end MathlibExt.StraightDegree
