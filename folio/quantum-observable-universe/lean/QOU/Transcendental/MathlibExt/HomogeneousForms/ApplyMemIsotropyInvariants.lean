import QOU.Transcendental.MathlibExt.HomogeneousForms.EqOfApplyEq

/-!
# Invariant forms on a homogeneous open set, step 7 of 14: `apply_mem_isotropyInvariants`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.apply_mem_isotropyInvariants`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

/-- The alternating forms at `p` fixed by the stabiliser of `p`. -/
def isotropyInvariants (n : ℕ) (p : E) : Submodule ℝ (E [⋀^Fin n]→L[ℝ] F) where
  carrier := {α | ∀ k, A.act k p = p → A.transport σ k p α = α}
  zero_mem' k _ := (map_zero ((ContinuousLinearMap.compContinuousAlternatingMapₗ ℝ E F F (σ k)) ∘ₗ
    ContinuousAlternatingMap.compContinuousLinearMapₗ (fderiv ℝ (A.act k⁻¹) p)))
  add_mem' {α β} hα hβ k hk :=
    (map_add ((ContinuousLinearMap.compContinuousAlternatingMapₗ ℝ E F F (σ k)) ∘ₗ
      ContinuousAlternatingMap.compContinuousLinearMapₗ (fderiv ℝ (A.act k⁻¹) p)) α β).trans
      (congrArg₂ (· + ·) (hα k hk) (hβ k hk))
  smul_mem' c α hα k hk :=
    (map_smul ((ContinuousLinearMap.compContinuousAlternatingMapₗ ℝ E F F (σ k)) ∘ₗ
      ContinuousAlternatingMap.compContinuousLinearMapₗ (fderiv ℝ (A.act k⁻¹) p)) c α).trans
      (congrArg (c • ·) (hα k hk))

theorem apply_mem_isotropyInvariants (hp : p ∈ U) {η : smoothForms F U n}
    (hη : η ∈ (A.formsρ σ n).invariants) : η.1 p ∈ A.isotropyInvariants σ n p := fun k hk => by
  have h := (A.mem_invariants_iff σ η).1 hη k p hp
  rwa [hk] at h

end SmoothAction

end MathlibExt.SmoothForms
