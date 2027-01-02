/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimIsBigOChart
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import QOU.Transcendental.MathlibExt.FormPrimitive.Along

/-!
# The increments of two primitives near a point

Let `W` and `W₁` be primitives of two holomorphic forms near a point `p`, with the ratio `ρ` of the
forms at `p`, and the second form nonzero at `p`. Then `W x - W y` is `ρ (W₁ x - W₁ y)` up to a
smaller error, for `x, y` near `p`, and `W₁` is injective near `p`.

Archimedean step: T2 `IsPrim.increments`
-/

set_option autoImplicit false

open Filter Topology Asymptotics

open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [IsManifold 𝓘(ℂ) 1 X]
  {ω ω₁ : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {W W₁ : X → ℂ} {p : X} {a ρ : ℂ}

theorem IsPrim.increments (h : IsPrim ω W p) (h₁ : IsPrim ω₁ W₁ p)
    (ha : ω₁ p = (a • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) (h0 : a ≠ 0)
    (hρ : ω p = ((ρ * a) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)) :
    (fun q : X × X => W q.1 - W q.2 - ρ * (W₁ q.1 - W₁ q.2)) =o[𝓝 (p, p)]
      (fun q => W₁ q.1 - W₁ q.2) ∧ ∃ U ∈ 𝓝 p, Set.InjOn W₁ U := by
  have hO := h₁.isBigO_chart ha h0
  constructor
  · refine (((h.isLittleO hρ).sub ((h₁.isLittleO ha).const_mul_left ρ)).trans_isBigO hO).congr_left
      fun q => ?_
    ring
  · obtain ⟨C, hC⟩ := hO.bound
    have h3 := hC.and ((((chartAt ℂ p).open_source.prod (chartAt ℂ p).open_source).mem_nhds
      ⟨mem_chart_source ℂ p, mem_chart_source ℂ p⟩ : _ ∈ 𝓝 (p, p)))
    rw [nhds_prod_eq] at h3
    obtain ⟨U, hU, h4⟩ := (𝓝 p).basis_sets.prod_self.eventually_iff.1 h3
    refine ⟨U, hU, fun x hx y hy e => ?_⟩
    obtain ⟨h5, h6⟩ := h4 (show (x, y) ∈ U ×ˢ U from ⟨hx, hy⟩)
    rw [e, sub_self, norm_zero, mul_zero] at h5
    exact (chartAt ℂ p).injOn h6.1 h6.2 (sub_eq_zero.1 (norm_le_zero_iff.1 h5))

end MathlibExt.FormPrimitive
