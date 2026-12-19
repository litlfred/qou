import QOU.Transcendental.MathlibExt.LocalCocycleTransport.LiftProj
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 7 of 23: `lift_zero`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lift_zero
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

theorem lift_zero {x y : X} (γ : Path x y) (g : G) : C.lift γ g 0 = C.pt x g :=
  C.isCoveringMap.liftPath_zero γ.toContinuousMap (C.pt x g) γ.source

end LocalCocycle

end MathlibExt
