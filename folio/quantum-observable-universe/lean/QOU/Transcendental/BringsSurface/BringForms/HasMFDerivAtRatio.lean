/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Calculus.Deriv.Prod
import QOU.Transcendental.BringsSurface.BringForms.ResidueOfLift

/-!
# The derivative of a quotient of two linear forms in homogeneous coordinates

Archimedean step: T2 `hasMFDerivAt_ratio`
-/

set_option autoImplicit false

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {n : ℕ}

theorem hasMFDerivAt_ratio {F : X → X → Fin n → ℂ} (hF : IsEmbedding F) (a b : (Fin n → ℂ) →ₗ[ℂ] ℂ)
    {p : X} (hb : b (F p p) ≠ 0) :
    HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => a (F x x) / b (F x x)) p
      (((a (tangent F p) * b (F p p) - a (F p p) * b (tangent F p)) / b (F p p) ^ 2) •
        ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) := by
  have hp := mem_chart_source ℂ p
  have hs : (chartAt ℂ p).symm (chartAt ℂ p p) = p := (chartAt ℂ p).left_inv hp
  have h1 : ∀ e : (Fin n → ℂ) →ₗ[ℂ] ℂ, HasDerivAt (fun z => e (F p ((chartAt ℂ p).symm z)))
      (e (tangent F p)) (chartAt ℂ p p) := fun e => by
    have h2 : HasDerivAt (fun z => F p ((chartAt ℂ p).symm z)) (tangent F p) (chartAt ℂ p p) :=
      hasDerivAt_pi.2 fun i => (hF.holo p i).differentiableAt.hasDerivAt
    exact (LinearMap.toContinuousLinearMap e).hasFDerivAt.comp_hasDerivAt _ h2
  have h3 := (h1 a).div (h1 b) (by rw [hs]; exact hb)
  rw [hs] at h3
  have h4 : (fun x => a (F x x) / b (F x x)) =ᶠ[𝓝 p] fun x => a (F p x) / b (F p x) := by
    filter_upwards [hF.scale p] with x hx
    obtain ⟨c, hc, e⟩ := hx
    rw [e, map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_div_mul_left _ _ hc]
  suffices h0 : HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => a (F p x) / b (F p x)) p
      (((a (tangent F p) * b (F p p) - a (F p p) * b (tangent F p)) / b (F p p) ^ 2) •
        ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) from (h0.congr_of_eventuallyEq h4).congr_mfderiv rfl
  have h5 : HasFDerivAt (fun z => a (F p ((chartAt ℂ p).symm z)) / b (F p ((chartAt ℂ p).symm z)))
      (((a (tangent F p) * b (F p p) - a (F p p) * b (tangent F p)) / b (F p p) ^ 2) •
        ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) (chartAt ℂ p p) := by
    refine h3.hasFDerivAt.congr_fderiv ?_
    ext
    simp
  refine ⟨?_, ?_⟩
  · have h6 := h5.continuousAt.comp (f := chartAt ℂ p) ((chartAt ℂ p).continuousAt hp)
    refine h6.congr ?_
    filter_upwards [(chartAt ℂ p).open_source.mem_nhds hp] with x hx
    show a (F p ((chartAt ℂ p).symm (chartAt ℂ p x))) / _ = _
    rw [(chartAt ℂ p).left_inv hx]
  · simp only [mfld_simps]
    exact h5.hasFDerivWithinAt

end RiemannSurfaceField
