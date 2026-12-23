import QOU.Transcendental.MathlibExt.HomogeneousForms.TransportMul

/-!
# Invariant forms on a homogeneous open set, step 4 of 14: `transport_one`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.transport_one`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

theorem transport_one {x : E} (hx : x ∈ U) (α : E [⋀^Fin n]→L[ℝ] F) :
    A.transport σ 1 x α = α := by
  have h₁ : A.act 1⁻¹ =ᶠ[𝓝 x] id :=
    Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) fun y hy => by
      rw [inv_one, A.one_act y hy]
      rfl
  unfold transport
  rw [h₁.fderiv_eq, fderiv_id, map_one]
  rfl

end SmoothAction

end MathlibExt.SmoothForms
