import QOU.Transcendental.MathlibExt.StraightDegree.QuotientChart

/-!
# The fundamental cycle is marked

Archimedean step: T3 Cover.marks_of_fund

Let `o` be the orientation of a compact quotient by marking simplices. The class at each point of a
cycle `z` that represents the fundamental class for `o` is that of a marking simplex.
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

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : Geom (m + 1) V Y}
  {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] {p : C(Y, M)}
  (h : g.Cover p) (hg : g.Full) 
  {o : Orientation ℝ M m} (ho : ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
    o.μ y = H.cls) {z : absCyc (X := M) (k := ℝ) m} (hz : absCls m z = h.fund hg o)

include ho hz in
/-- A fundamental cycle has the class of a marking simplex at each point. -/
theorem Geom.Cover.marks_of_fund (y : M) : ∃ (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
    (toRelHS ℝ {y} (m + 1)).hom (absCls m z) = H.cls := by
  obtain ⟨x, rfl⟩ := h.surj y
  obtain ⟨τ, H, -⟩ := hg.exists_marks h.cov.isLocalHomeomorph x isOpen_univ (mem_univ _)
  refine ⟨τ, x, H, ?_⟩
  rw [hz, ← ho _ _ _ H]
  exact toPoint_fundamentalClass _ _ o _

end MathlibExt.StraightDegree
