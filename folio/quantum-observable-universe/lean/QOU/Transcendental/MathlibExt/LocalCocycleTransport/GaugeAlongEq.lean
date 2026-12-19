import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportQComp
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 20 of 23: `gaugeAlong_eq`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gaugeAlong_eq
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)
section Gauge
variable (C₁ C₂ : LocalCocycle X G) (x₀ : X) (c : G)
variable {C₁ C₂ x₀ c}

theorem gaugeAlong_eq (h : ConjMonodromy C₁ C₂ x₀ c) {y : X} (γ γ' : Path x₀ y) :
    gaugeAlong C₁ C₂ x₀ c γ = gaugeAlong C₁ C₂ x₀ c γ' := by
  have hl := h (γ.trans γ'.symm)
  rw [C₁.transport_trans, C₂.transport_trans, C₁.transport_symm, C₂.transport_symm] at hl
  unfold gaugeAlong
  nth_rewrite 2 [← hl]
  group

end Gauge
end LocalCocycle

end MathlibExt
