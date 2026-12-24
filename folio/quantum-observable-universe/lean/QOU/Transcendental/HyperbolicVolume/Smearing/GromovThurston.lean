import QOU.Transcendental.HyperbolicVolume.Smearing.SimplicialVolumeLeVolume
import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.VolumeLeSimplicialVolume

/-!
# The theorem of Gromov and Thurston: `Vol(M) = v₃ ‖M‖`

Let `M = Γ\H³` be a closed 3-manifold, `Γ ⊂ SL₂(ℂ)`, with its hyperbolic orientation, and let
`v₃ = Cl₂(π/3)` be the volume of the regular ideal tetrahedron. Smearing gives `v₃ ‖M‖ ≤ Vol(M)`
(`mul_simplicialVolume_le`), and straightening gives `Vol(M) ≤ v₃ ‖M‖`
(`MathlibExt.StraightDegree.Hyperbolic.volume_le_simplicialVolume`).

Archimedean step: T3 volume_eq_mul_simplicialVolume
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set Filter Topology MeasureTheory QOU.FluidDynamics MathlibExt.StraightDegree
  MathlibExt.Smearing MathlibExt.LinearSimplices MathlibExt.CycleClass

variable {M : Type} [TopologicalSpace M] {p : C(H3, M)} [T2Space M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M]

/-- **The theorem of Gromov and Thurston: `Vol(M) = v₃ ‖M‖`** for a closed hyperbolic 3-manifold
`M = Γ\H³`, `Γ ⊂ SL₂(ℂ)`, with `v₃ = Cl₂(π/3)` the volume of the regular ideal tetrahedron. -/
theorem volume_eq_mul_simplicialVolume (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (Γ : Subgroup SL2) (hΓ : ∀ x y, p x = p y ↔ ∃ γ ∈ Γ, smulH γ x = y) {μ : Measure M}
    (hμ : Descends p H3.vol μ) {o : MathlibExt.FundamentalClass.Orientation ℝ M 2}
    (ho : ∀ (y : M) (τ : C(Δ 3, H3)) (x : H3) (H : Hyperbolic.geom.Marks p y τ x), o.μ y = H.cls)
    {z : absCyc (X := M) (k := ℝ) 2}
    (hz : absCls 2 z = (Hyperbolic.quot hc hs Γ hΓ).cover.fund Hyperbolic.full o) :
    μ univ = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) *
      GromovNorm.gromovNorm (TopCat.of M) 3 (MathlibExt.GromovSingularChains.toGromov ℝ M 3 z.1)) := by
  have h1 := Hyperbolic.volume_le_simplicialVolume (Hyperbolic.quot hc hs Γ hΓ) hμ ho hz
  exact le_antisymm h1 (ENNReal.ofReal_le_of_le_toReal (mul_simplicialVolume_le hc hs Γ hΓ hμ ho hz))

end QOU.HyperbolicVolume
