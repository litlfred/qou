import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.NullPlanes
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.FinHull
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.VolumeHullLe
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeLeSimplicialVolume

/-!
# Volume and simplicial volume of hyperbolic 3-manifolds

Archimedean step: T3 volume_le_simplicialVolume

For a closed oriented hyperbolic 3-manifold, `Vol(M) ≤ v₃ ‖M‖`. This is one half of the theorem of Gromov and
Thurston `Vol(M) = v₃ ‖M‖`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

variable {M : Type} [TopologicalSpace M] {p : C(H3, M)}
variable [T2Space M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]

/-- **Vol(M) ≤ v₃ ‖M‖ for a closed oriented hyperbolic 3-manifold** `M = Γ\H³`, `Γ ⊂ SL₂(ℂ)`, with
`v₃ = Cl₂(π/3)` the volume of the regular ideal tetrahedron and `‖M‖` the simplicial volume. The
measure `μ` on `M` is the hyperbolic volume (`p` is locally volume preserving), and `o` is the
orientation of `M` by small positively oriented straight simplices. -/
theorem volume_le_simplicialVolume (h : geom.Quot H3.vol p) {μ : Measure M}
    (hμ : Descends p H3.vol μ) {o : MathlibExt.FundamentalClass.Orientation ℝ M 2}
    (ho : ∀ (y : M) (τ : C(MathlibExt.LinearSimplices.Δ 3, H3)) (x : H3) (H : geom.Marks p y τ x),
      o.μ y = H.cls) {z : MathlibExt.CycleClass.absCyc (X := M) (k := ℝ) 2}
    (hz : MathlibExt.CycleClass.absCls 2 z = h.cover.fund full o) :
    μ univ ≤ ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) *
      GromovNorm.gromovNorm (TopCat.of M) 3 (GromovSingularChains.toGromov ℝ M 3 z.1)) :=
  h.volume_le_gromovNorm full nullPlanes finHull hμ ho hz vol_hull_le
    (by rw [← blochD_ω_eq_Cl_2]; exact blochD_ω_pos.le)

end MathlibExt.StraightDegree.Hyperbolic
