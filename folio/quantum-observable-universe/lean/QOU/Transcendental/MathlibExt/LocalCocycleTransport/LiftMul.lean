import QOU.Transcendental.MathlibExt.LocalCocycleTransport.LiftZero
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 8 of 23: `lift_mul`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lift_mul
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

/-- Lifts are equivariant for left multiplication. -/
theorem lift_mul {x y : X} (γ : Path x y) (a g : G) (t : I) :
    C.lift γ (a * g) t = C.mulLeft a (C.lift γ g t) := by
  have := (C.isCoveringMap.eq_liftPath_iff (Γ := C.mulLeft a ∘ C.lift γ g)
    (γ := γ.toContinuousMap) (e := C.pt x (a * g)) γ.source).mpr
    ⟨(C.continuous_mulLeft a).comp (C.lift γ g).continuous,
     funext fun s => C.lift_proj γ g s,
     by simp only [Function.comp_apply, lift_zero]; rfl⟩
  exact (congrFun this t).symm

/-- **Transport** of a path: the fibre coordinate at the end of its lift from `1`. -/
noncomputable def transport {x y : X} (γ : Path x y) : G := C.fib (C.lift γ 1 1)

end LocalCocycle

end MathlibExt
