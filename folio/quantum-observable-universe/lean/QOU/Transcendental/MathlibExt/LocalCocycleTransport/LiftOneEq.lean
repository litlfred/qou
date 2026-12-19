import QOU.Transcendental.MathlibExt.LocalCocycleTransport.LiftMul
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 9 of 23: `lift_one_eq`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lift_one_eq
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

theorem lift_one_eq {x y : X} (γ : Path x y) (g : G) :
    C.lift γ g 1 = C.pt y (g * C.transport γ) := by
  have h := C.lift_mul γ g 1 1
  rw [mul_one] at h
  rw [h, mulLeft, C.lift_proj, γ.target]
  rfl

end LocalCocycle

end MathlibExt
