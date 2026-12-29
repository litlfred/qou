import MathlibExt.StraightDegree.MarkedFundamental
import QOU.Transcendental.MathlibExt.StraightDegree.SumVolume

/-!
# The signed volumes of a fundamental cycle

Archimedean step: T3 Quot.sum_svol_fund

For a closed quotient `M` of a geometry, oriented by marking simplices, and each real cycle `z = ∑
aσ σ` in the fundamental class, `∑ aσ vol(str σ) = Vol(M)`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass
  MathlibExt.FundamentalClass

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y]
  [BorelSpace Y] {ν : Measure Y}
  {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M] [MeasurableSpace M]
  [BorelSpace M] {p : C(Y, M)}
  (h : g.Quot ν p) (hg : g.Full) (hν : g.NullPlanes ν) (hf : g.FinHull ν)
  {μ : Measure M} (hμ : Descends p ν μ)
  {o : Orientation ℝ M m} (ho : ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x),
    o.μ y = H.cls) {z : absCyc (X := M) (k := ℝ) m} (hz : absCls m z = h.cover.fund hg o)

include hν hf hμ ho hz in
/-- **The signed volumes of the straightened simplices of a fundamental cycle sum to the volume of
the manifold**: `Σ aσ · vol(str σ) = Vol(M)`. -/
theorem Geom.Quot.sum_svol_fund (lft : C(Δ (m + 1), M) → C(Δ (m + 1), Y))
    (hl : ∀ σ, p.comp (lft σ) = σ) :
    (z.1.sum fun σ a => a * g.svol ν univ (vts (lft σ))) = (μ univ).toReal ∧ μ univ ≠ ⊤ := by
  have h1 := h.sum_svol_eq hν hf hμ z (h.cover.marks_of_fund hg ho hz) lft hl MeasurableSet.univ
  rwa [preimage_univ] at h1

end MathlibExt.StraightDegree
