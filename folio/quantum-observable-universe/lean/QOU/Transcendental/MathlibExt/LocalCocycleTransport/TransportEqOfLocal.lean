import QOU.Transcendental.MathlibExt.LocalCocycleTransport.LiftEqOfLocal
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 12 of 23: `transport_eq_of_local`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 transport_eq_of_local
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

/-- The transport of `γ` read off from a local description of its lift from `1`. -/
theorem transport_eq_of_local {x y : X} (γ : Path x y) (v : I → G) (hv0 : v 0 = 1)
    (hv : ∀ t₀, ∀ᶠ t in nhds t₀, v t = v t₀ * C.P (γ t₀) (γ t)) :
    C.transport γ = v 1 := by
  rw [transport, C.lift_eq_of_local γ 1 v hv0 hv]
  rfl

end LocalCocycle

end MathlibExt
