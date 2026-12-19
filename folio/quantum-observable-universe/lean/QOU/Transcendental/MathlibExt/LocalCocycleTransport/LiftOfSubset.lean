import QOU.Transcendental.MathlibExt.LocalCocycleTransport.LiftOneEq
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 10 of 23: `lift_of_subset`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lift_of_subset
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

/-- A path inside `U i` lifts with constant chart-`i` coordinate. -/
theorem lift_of_subset {x y : X} (γ : Path x y) (g : G) (i : X) (hγ : ∀ t, γ t ∈ C.U i) (t : I) :
    C.lift γ g t = C.pt (γ t) (g * (C.P i x)⁻¹ * C.P i (γ t)) := by
  let c : Disc G := Disc.of (g * (C.P i x)⁻¹)
  let e := (C.core.localTriv i).toOpenPartialHomeomorph
  have hval : ∀ s, e.symm (γ s, c) = C.pt (γ s) (g * (C.P i x)⁻¹ * C.P i (γ s)) := by
    intro s
    show (⟨γ s, C.core.coordChange i (γ s) (γ s) c⟩ : C.core.TotalSpace) = _
    rw [core_coordChange, C.P_self]
    simp [c, pt]
  have hcont : Continuous fun s => e.symm (γ s, c) :=
    e.continuousOn_symm.comp_continuous (γ.continuous.prodMk continuous_const)
      fun s => (C.core.mem_localTriv_target i _).mpr (hγ s)
  have := (C.isCoveringMap.eq_liftPath_iff (Γ := fun s => e.symm (γ s, c))
    (γ := γ.toContinuousMap) (e := C.pt x g) γ.source).mpr
    ⟨hcont, funext fun s => by rw [Function.comp_apply, hval]; rfl, by
      rw [hval, γ.source]; simp⟩
  rw [← hval t]
  exact (congrFun this t).symm

end LocalCocycle

end MathlibExt
