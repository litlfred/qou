import QOU.Transcendental.MathlibExt.HomogeneousForms.DifferentiableAtAct

/-!
# Invariant forms on a homogeneous open set, step 3 of 14: `transport_mul`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.transport_mul`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

theorem transport_mul (g h : G) {x : E} (hx : x ∈ U) (α : E [⋀^Fin n]→L[ℝ] F) :
    A.transport σ (g * h) x α = A.transport σ g x (A.transport σ h (A.act g⁻¹ x) α) := by
  have h₁ : A.act (g * h)⁻¹ =ᶠ[𝓝 x] A.act h⁻¹ ∘ A.act g⁻¹ :=
    Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) fun y hy => by
      rw [mul_inv_rev, A.mul_act _ _ y hy]
      rfl
  have h₂ : fderiv ℝ (A.act (g * h)⁻¹) x =
      (fderiv ℝ (A.act h⁻¹) (A.act g⁻¹ x)).comp (fderiv ℝ (A.act g⁻¹) x) :=
    h₁.fderiv_eq.trans (fderiv_comp x (A.differentiableAt_act _ (A.mapsTo g⁻¹ hx))
      (A.differentiableAt_act _ hx))
  unfold transport
  rw [h₂, map_mul]
  rfl

end SmoothAction

end MathlibExt.SmoothForms
