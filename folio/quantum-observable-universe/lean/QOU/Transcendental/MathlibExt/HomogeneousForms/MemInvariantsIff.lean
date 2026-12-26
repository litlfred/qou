import QOU.Transcendental.MathlibExt.HomogeneousForms.TransportOne

/-!
# Invariant forms on a homogeneous open set, step 5 of 14: `mem_invariants_iff`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.mem_invariants_iff`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

theorem mem_invariants_iff (η : smoothForms F U n) :
    η ∈ (A.formsρ σ n).invariants ↔
      ∀ g, ∀ x ∈ U, A.transport σ g (A.act g x) (η.1 x) = η.1 (A.act g x) := by
  constructor
  · intro h g x hx
    have h₁ := A.formsρ_apply σ g η (A.mapsTo g hx)
    rw [h g, A.act_inv_act g hx] at h₁
    exact h₁.symm
  · intro h g
    refine ext fun x hx => ?_
    have h₁ := h g (A.act g⁻¹ x) (A.mapsTo g⁻¹ hx)
    rw [A.act_act_inv g hx] at h₁
    exact (A.formsρ_apply σ g η hx).trans h₁

end SmoothAction

end MathlibExt.SmoothForms
