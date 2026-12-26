/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.EqOfHasValue
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HasValueMap
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.HasValuePull
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv

set_option autoImplicit false

/-!
# Quotients of Riemann surfaces: `fixes_iff`

Archimedean step: T3 `fixes_iff`
-/

open Filter Topology RiemannSurfaceField

open scoped Manifold ContDiff

namespace RiemannSurfaceQuotient

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [ConnectedSpace X] [IsManifold 𝓘(ℂ) 1 X]

/-- An automorphism of the field that moves the orders like the map `φ` is `f ↦ f ∘ φ⁻¹`. -/
theorem fixes_iff (φ : biholo X) (e : MeroFun X ≃ₐ[ℂ] MeroFun X) (h : ∀ p f, MeroFun.ordAt (φ • p) (e f) = MeroFun.ordAt p f)
    {f : X → ℂ} (hf : ∀ p, MeroAt f p) : e (MeroFun.ofMap f hf) = MeroFun.ofMap f hf ↔ ∀ p, (fun x => f (φ • x)) =ᶠ[𝓝[≠] p] f := by
  have h1 : ∀ g, MeroFun.pull (biholoHomeo φ) φ.2.1 (e g) = g := fun g => by
    refine eq_of_hasValue fun q c hc => ?_
    have h2 := (hasValue_pull (biholoHomeo φ) φ.2.1).1 hc
    have h3 : ∀ q f, MeroFun.ordAt q (e f) = MeroFun.ordAt (φ⁻¹ • q) f := fun q f => by
      rw [← h (φ⁻¹ • q) f, smul_inv_smul]
    have h4 := (hasValue_map (e := (e : MeroFun X →ₐ[ℂ] MeroFun X)) h3).1 h2
    rwa [show φ⁻¹ • (biholoHomeo φ q) = q from inv_smul_smul φ q] at h4
  have h5 : MeroFun.pull (biholoHomeo φ) φ.2.1 (MeroFun.ofMap f hf) = MeroFun.ofMap f hf ↔ ∀ p, (fun x => f (φ • x)) =ᶠ[𝓝[≠] p] f := by
    rw [MeroFun.pull_ofMap, MeroFun.ofMap_eq]; rfl
  rw [← h5]
  refine ⟨fun h6 => ?_, fun h6 => ?_⟩
  · conv_lhs => rw [← h6]
    exact h1 _
  · exact (MeroFun.pull (biholoHomeo φ) φ.2.1).injective ((h1 _).trans h6.symm)

end RiemannSurfaceQuotient
