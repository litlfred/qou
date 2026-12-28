/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.Along
import QOU.Transcendental.MathlibExt.QuotientCovering
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Algebra.Module.Submodule.Lattice

/-!
# A primitive is continuous

Archimedean step: T3 `IsPrim.continuousAt`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]

/-- **`u` is a primitive of `ω` modulo the group `Λ`.** -/
def IsTorusMap (Λ : AddSubgroup ℂ) (ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (u : X → ℂ) : Prop :=
  ∀ p, ∃ W, IsPrim ω W p ∧ ∀ᶠ x in 𝓝 p, u x - W x ∈ Λ

/-- A group of complex numbers in which zero is isolated. -/
def IsDiscreteGroup (Λ : AddSubgroup ℂ) : Prop := ∃ ε : ℝ, 0 < ε ∧ ∀ l ∈ Λ, ‖l‖ < ε → l = 0

variable {Λ : AddSubgroup ℂ} {ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {u : X → ℂ}

theorem IsPrim.continuousAt {W : X → ℂ} {p : X} (h : IsPrim ω W p) : ContinuousAt W p :=
  h.self_of_nhds.continuousAt

end MathlibExt.FormPrimitive
