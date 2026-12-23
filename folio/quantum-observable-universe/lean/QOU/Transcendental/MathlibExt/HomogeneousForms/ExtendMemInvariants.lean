import QOU.Transcendental.MathlibExt.HomogeneousForms.ContDiffOnExtend

/-!
# Invariant forms on a homogeneous open set, step 11 of 14: `extend_mem_invariants`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.extend_mem_invariants`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

variable {A σ}

theorem extend_mem_invariants (hp : p ∈ U) (ht : ∀ x ∈ U, ∃ g, A.act g p = x)
    (S : A.LocalSection σ p) {α : E [⋀^Fin n]→L[ℝ] F} (hα : α ∈ A.isotropyInvariants σ n p) :
    ofFun (A.extend σ p α) (contDiffOn_extend hp ht S hα) ∈ (A.formsρ σ n).invariants := by
  refine (A.mem_invariants_iff σ _).2 fun g x hx => ?_
  rw [ofFun_apply _ hx, ofFun_apply _ (A.mapsTo g hx)]
  obtain ⟨h, rfl⟩ := ht x hx
  have h₁ := A.transport_mul σ g h (A.mapsTo g hx) α
  rw [A.act_inv_act g hx] at h₁
  rw [extend_act hp hα h, ← A.mul_act _ _ p hp, extend_act hp hα (g * h), A.mul_act _ _ p hp, h₁]

end SmoothAction

end MathlibExt.SmoothForms
