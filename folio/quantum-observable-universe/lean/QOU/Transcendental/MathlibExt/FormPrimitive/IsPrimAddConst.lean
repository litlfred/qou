/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.Path
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# A primitive plus a constant

Archimedean step: T2 `IsPrim.add_const`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y z : X} {c d : ℂ}

theorem IsPrim.add_const {W : X → ℂ} (h : IsPrim ω W x) (c : ℂ) : IsPrim ω (fun x =>
    W x + c) x := by
  filter_upwards [h] with y hy
  have := hy.add (hasMFDerivAt_const (I := 𝓘(ℂ)) (I' := 𝓘(ℂ)) c y)
  exact this.congr_mfderiv (add_zero _)

end MathlibExt.FormPrimitive
