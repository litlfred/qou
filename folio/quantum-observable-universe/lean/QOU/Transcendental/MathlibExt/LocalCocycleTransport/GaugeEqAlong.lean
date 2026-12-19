import QOU.Transcendental.MathlibExt.LocalCocycleTransport.ConjMonodromyOfClosure
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 22 of 23: `gauge_eq_along`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_eq_along
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)
section Gauge
variable (C₁ C₂ : LocalCocycle X G) (x₀ : X) (c : G)
variable {C₁ C₂ x₀ c}

theorem gauge_eq_along [PathConnectedSpace X] (h : ConjMonodromy C₁ C₂ x₀ c) {y : X}
    (γ : Path x₀ y) : gauge C₁ C₂ x₀ c y = gaugeAlong C₁ C₂ x₀ c γ :=
  gaugeAlong_eq h _ _

end Gauge
end LocalCocycle

end MathlibExt
