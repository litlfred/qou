import QOU.Transcendental.MathlibExt.LocalCocycleTransport.IsCoveringMap
import Mathlib.Topology.FiberBundle.Basic
import Mathlib.Topology.Covering.Basic
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Tactic.Group
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

/-!
# `LocalCocycleTransport`, step 4 of 23: `ext_pt`

Split from `QOU.Transcendental.MathlibExt.LocalCocycleTransport` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ext_pt
-/


namespace MathlibExt

open Topology Set unitInterval Bundle

namespace LocalCocycle

variable {X : Type*} [TopologicalSpace X] {G : Type*} [Group G] (C : LocalCocycle X G)


theorem ext_pt (p : C.core.TotalSpace) : C.pt p.proj (C.fib p) = p := rfl

/-- Left multiplication on the fibres: an automorphism of the bundle over `X`. -/
def mulLeft (a : G) (p : C.core.TotalSpace) : C.core.TotalSpace := C.pt p.proj (a * C.fib p)


end LocalCocycle
end MathlibExt
