import QOU.Transcendental.MathlibExt.LocalCocycleTransport.GaugeEqAlong
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 23 of 23: `gauge_local`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_local
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)
section Gauge
variable (C₁ C₂ : LocalCocycle X G) (x₀ : X) (c : G)
variable {C₁ C₂ x₀ c}

/-- **Local formula for the gauge.**  If a path from `y` to `z` stays in both cocycle
neighbourhoods of `y`, then `g z = P₁(y,z)⁻¹ · g y · P₂(y,z)`. -/
theorem gauge_local [PathConnectedSpace X] (h : ConjMonodromy C₁ C₂ x₀ c) {y z : X}
    (δ : Path y z) (h₁ : ∀ t, δ t ∈ C₁.U y) (h₂ : ∀ t, δ t ∈ C₂.U y) :
    gauge C₁ C₂ x₀ c z = (C₁.P y z)⁻¹ * gauge C₁ C₂ x₀ c y * C₂.P y z := by
  rw [gauge_eq_along h ((PathConnectedSpace.somePath x₀ y).trans δ), gaugeAlong, C₁.transport_trans, C₂.transport_trans,
    C₁.transport_of_subset δ h₁, C₂.transport_of_subset δ h₂, gauge, gaugeAlong]
  group

end Gauge


end LocalCocycle



end MathlibExt
