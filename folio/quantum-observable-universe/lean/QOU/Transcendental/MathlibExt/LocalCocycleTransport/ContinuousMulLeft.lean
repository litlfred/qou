import QOU.Transcendental.MathlibExt.LocalCocycleTransport.ExtPt
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 5 of 23: `continuous_mulLeft`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_mulLeft
-/

set_option autoImplicit false


namespace MathlibExt

open Topology Set unitInterval Bundle
namespace LocalCocycle
variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)

theorem continuous_mulLeft (a : G) : Continuous (C.mulLeft a) := by
  refine continuous_iff_continuousAt.mpr fun p₀ => ?_
  rw [FiberBundle.continuousAt_totalSpace]
  refine ⟨(FiberBundle.continuous_proj (Disc G) C.core.Fiber).continuousAt, ?_⟩
  have h := ((FiberBundle.continuousAt_totalSpace (F := Disc G) (E := C.core.Fiber) id
    (x₀ := p₀)).mp continuousAt_id).2
  have hm : Continuous fun g : Disc G => Disc.of (a * g.val) := continuous_of_discreteTopology
  refine (hm.continuousAt.comp h).congr (Filter.Eventually.of_forall fun p => ?_)
  show Disc.of (a * (Disc.val (C.core.coordChange p.proj p₀.proj p.proj p.2))) =
    C.core.coordChange p.proj p₀.proj p.proj (Disc.of (a * C.fib p))
  simp only [core_coordChange, Disc.val_of, fib]
  congr 1
  group

/-- The lift of a path starting at fibre coordinate `g`. -/
noncomputable def lift {x y : X} (γ : Path x y) (g : G) : C(I, C.core.TotalSpace) :=
  C.isCoveringMap.liftPath γ.toContinuousMap (C.pt x g) γ.source

end LocalCocycle

end MathlibExt
