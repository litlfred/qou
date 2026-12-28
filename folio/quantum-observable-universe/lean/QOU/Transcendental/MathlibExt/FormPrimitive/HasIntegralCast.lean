/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.HasIntegralRefl

/-!
# The integral along a path with renamed ends

Archimedean step: T2 `HasIntegral.cast`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
  {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {x y z : X} {c d : ℂ}

open unitInterval

theorem HasIntegral.cast {x' y' : X} {γ : Path x y} (h : HasIntegral ω γ c) (hx : x' = x) (hy : y' =
    y) :
    HasIntegral ω (γ.cast hx hy) c := h

end MathlibExt.FormPrimitive
