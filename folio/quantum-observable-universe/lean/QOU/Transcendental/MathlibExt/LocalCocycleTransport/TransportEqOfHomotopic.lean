import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportTrans
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 15 of 23: `transport_eq_of_homotopic`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 transport_eq_of_homotopic
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

/-- Homotopic paths have the same transport. -/
theorem transport_eq_of_homotopic {x y : X} {γ γ' : Path x y} (h : γ.Homotopic γ') :
    C.transport γ = C.transport γ' := by
  have := C.isCoveringMap.liftPath_apply_one_eq_of_homotopicRel h (C.pt x 1) γ.source γ'.source
  exact congrArg C.fib this

/-- Transport on homotopy classes of paths. -/
noncomputable def transportQ {x y : X} : Path.Homotopic.Quotient x y → G :=
  Quotient.lift C.transport fun _ _ h => C.transport_eq_of_homotopic h

end LocalCocycle

end MathlibExt
