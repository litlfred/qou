/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimIsLittleO

/-!
# Increments of the chart are bounded by increments of a primitive

Archimedean step: T2 `IsPrim.isBigO_chart`
-/

set_option autoImplicit false

open Filter Topology Asymptotics

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  {ω ω₁ : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {W W₁ : X → ℂ} {p : X} {a ρ : ℂ}

theorem IsPrim.isBigO_chart (h : IsPrim ω W p)
    (ha : ω p = (a • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) (h0 : a ≠ 0) :
    (fun q : X × X => chartAt ℂ p q.1 - chartAt ℂ p q.2) =O[𝓝 (p, p)] fun q => W q.1 - W q.2 := by
  have h2 : (fun q : X × X => a * (chartAt ℂ p q.1 - chartAt ℂ p q.2)) ~[𝓝 (p, p)]
      fun q => W q.1 - W q.2 :=
    IsEquivalent.symm ((h.isLittleO ha).trans_isBigO (isBigO_self_const_mul h0 _ _))
  exact (isBigO_self_const_mul h0 _ _).trans h2.isBigO

end MathlibExt.FormPrimitive
