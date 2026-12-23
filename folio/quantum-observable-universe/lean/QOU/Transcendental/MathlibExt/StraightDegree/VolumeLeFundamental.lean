import QOU.Transcendental.MathlibExt.StraightDegree.MarkedFundamental
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeLeNorm

/-!
# Volume and the norm of a fundamental cycle

Archimedean step: T3 Quot.volume_le_fund

If all geodesic simplices have volume at most `v`, then `Vol(M) ≤ v ‖z‖₁` for each real fundamental
cycle `z`.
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
/-- **Volume and the `ℓ¹` norm of a fundamental cycle.** -/
theorem Geom.Quot.volume_le_fund {v : ℝ}
    (hv : ∀ u : Fin (m + 2) → Y, ν (g.hull u) ≤ ENNReal.ofReal v)
    (hv0 : 0 ≤ v) : μ univ ≤ ENNReal.ofReal (v * z.1.sum fun _ a => |a|) :=
  h.volume_le hν hf hμ hv hv0 z (h.cover.marks_of_fund hg ho hz)

end MathlibExt.StraightDegree
