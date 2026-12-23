import QOU.Transcendental.MathlibExt.HomogeneousForms.FormsRhoComap

/-!
# Invariant forms on a homogeneous open set, step 2 of 14: `differentiableAt_act`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.differentiableAt_act`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

/-- The transport by `g` of an alternating form at `g⁻¹ x` to an alternating form at `x`. -/
noncomputable def transport (g : G) (x : E) (α : E [⋀^Fin n]→L[ℝ] F) : E [⋀^Fin n]→L[ℝ] F :=
  (σ g).compContinuousAlternatingMap (α.compContinuousLinearMap (fderiv ℝ (A.act g⁻¹) x))

theorem differentiableAt_act (g : G) {x : E} (hx : x ∈ U) : DifferentiableAt ℝ (A.act g) x :=
  ((A.contDiffOn g).contDiffAt (U.isOpen.mem_nhds hx)).differentiableAt (by simp)

end SmoothAction

end MathlibExt.SmoothForms
