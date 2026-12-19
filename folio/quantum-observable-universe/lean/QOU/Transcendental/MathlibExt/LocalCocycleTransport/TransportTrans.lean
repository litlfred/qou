import QOU.Transcendental.MathlibExt.LocalCocycleTransport.TransportOfSubset
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 14 of 23: `transport_trans`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 transport_trans
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

/-- Transport is multiplicative under concatenation. -/
theorem transport_trans {x y z : X} (γ : Path x y) (δ : Path y z) :
    C.transport (γ.trans δ) = C.transport γ * C.transport δ := by
  let Γ := (C.liftAsPath γ 1).trans (C.liftAsPath δ (1 * C.transport γ))
  have hT : C.pt z (1 * C.transport γ * C.transport δ) = Γ 1 := Γ.target.symm
  have hproj : Γ.map (FiberBundle.continuous_proj (Disc G) C.core.Fiber) = γ.trans δ := by
    rw [Path.map_trans]
    congr 1 <;> ext t <;> exact C.lift_proj _ _ t
  have hl := (C.isCoveringMap.eq_liftPath_iff (Γ := Γ) (γ := (γ.trans δ).toContinuousMap)
    (e := C.pt x 1) (γ.trans δ).source).mpr
    ⟨Γ.continuous, funext fun t => congrArg (fun p : Path x z => p t) hproj, Γ.source⟩
  have h1 : C.lift (γ.trans δ) 1 1 = Γ 1 := (congrFun hl 1).symm
  rw [← hT, C.lift_one_eq] at h1
  have h2 := congrArg C.fib h1
  simpa using h2

end LocalCocycle

end MathlibExt
