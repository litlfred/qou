import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportEqOfLocal
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 13 of 23: `transport_of_subset`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 transport_of_subset
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

/-- A path inside `U x` from `x` to `y` has transport `P x y`. -/
theorem transport_of_subset {x y : X} (γ : Path x y) (hγ : ∀ t, γ t ∈ C.U x) :
    C.transport γ = C.P x y := by
  have h := C.lift_of_subset γ 1 x hγ 1
  rw [C.lift_one_eq, γ.target, C.P_self] at h
  have h2 := congrArg C.fib h
  simpa using h2

/-- The lift of a path from `g`, as a path in the total space. -/
noncomputable def liftAsPath {x y : X} (γ : Path x y) (g : G) :
    Path (C.pt x g) (C.pt y (g * C.transport γ)) where
  toContinuousMap := C.lift γ g
  source' := C.lift_zero γ g
  target' := C.lift_one_eq γ g

end LocalCocycle

end MathlibExt
