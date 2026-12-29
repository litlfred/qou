import QOU.Transcendental.MathlibExt.LocalCocycleTransport.LiftOfSubset
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 11 of 23: `lift_eq_of_local`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lift_eq_of_local
-/


namespace MathlibExt

open Topology Set unitInterval Bundle

namespace LocalCocycle

variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)


/-- **Recognising a lift.**  If `v : I → G` starts at `g` and is locally of the form
`v t = v t₀ · P (γ t₀) (γ t)`, then `t ↦ (γ t, v t)` is the lift of `γ` from `g`. -/
theorem lift_eq_of_local {x y : X} (γ : Path x y) (g : G) (v : I → G) (hv0 : v 0 = g)
    (hv : ∀ t₀, ∀ᶠ t in nhds t₀, v t = v t₀ * C.P (γ t₀) (γ t)) (t : I) :
    C.lift γ g t = C.pt (γ t) (v t) := by
  have hcont : Continuous fun s => C.pt (γ s) (v s) := by
    refine continuous_iff_continuousAt.mpr fun t₀ => ?_
    rw [FiberBundle.continuousAt_totalSpace]
    refine ⟨γ.continuous.continuousAt, ?_⟩
    refine (continuousAt_const (y := (Disc.of (v t₀) : Disc G))).congr ?_
    filter_upwards [hv t₀] with s hs
    show Disc.of (v t₀) = C.core.coordChange (γ s) (γ t₀) (γ s) (Disc.of (v s))
    rw [core_coordChange, C.P_self, hs]
    simp
  have := (C.isCoveringMap.eq_liftPath_iff (Γ := fun s => C.pt (γ s) (v s))
    (γ := γ.toContinuousMap) (e := C.pt x g) γ.source).mpr
    ⟨hcont, funext fun s => rfl, by
      show C.pt (γ 0) (v 0) = C.pt x g
      rw [γ.source, hv0]⟩
  exact (congrFun this t).symm


end LocalCocycle
end MathlibExt
