import MathlibExt.SimplexLift
import QOU.Transcendental.MathlibExt.SingularAffine
import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Singular simplices of a totally disconnected space

A simplex is convex, hence connected, so every singular simplex of a totally disconnected space is
constant.
-/

set_option autoImplicit false

namespace MathlibExt.SimplexConstant

open Set MathlibExt.LinearSimplices

/-- Singular simplices of a totally disconnected space are constant. -/
theorem eq_const {X : Type*} [TopologicalSpace X] [TotallyDisconnectedSpace X] {n : ℕ}
    (σ : C(Δ n, X)) (t : Δ n) : σ = ContinuousMap.const _ (σ t) := by
  exact ContinuousMap.ext fun s =>
    (isPreconnected_range σ.continuous).subsingleton (mem_range_self s) (mem_range_self t)

end MathlibExt.SimplexConstant
