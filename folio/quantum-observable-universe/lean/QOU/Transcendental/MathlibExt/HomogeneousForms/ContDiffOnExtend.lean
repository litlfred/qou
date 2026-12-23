import QOU.Transcendental.MathlibExt.HomogeneousForms.IsBoundedBilinearMapCompAlternating

/-!
# Invariant forms on a homogeneous open set, step 10 of 14: `contDiffOn_extend`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.contDiffOn_extend`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

variable {A σ}

theorem contDiffOn_extend (hp : p ∈ U) (ht : ∀ x ∈ U, ∃ g, A.act g p = x)
    (S : A.LocalSection σ p) {α : E [⋀^Fin n]→L[ℝ] F} (hα : α ∈ A.isotropyInvariants σ n p) :
    ContDiffOn ℝ ∞ (A.extend σ p α) U := by
  have hS : ContDiffOn ℝ ∞ (fun y => A.transport σ (S.s y) y α) S.V := by
    have h₂ : ContDiffOn ℝ ∞
        (fun y => α.compContinuousLinearMap (fderiv ℝ (A.act (S.s y)⁻¹) y)) S.V :=
      contDiffOn_compContinuousLinearMap contDiffOn_const S.contDiffOn_fderiv
    exact ContDiff.comp_contDiffOn (g := fun q : (F →L[ℝ] F) × (E [⋀^Fin n]→L[ℝ] F) =>
      q.1.compContinuousAlternatingMap q.2) isBoundedBilinearMap_compAlternating.contDiff
      (S.contDiffOn_coeff.prodMk h₂)
  intro x₀ hx₀
  obtain ⟨g, rfl⟩ := ht x₀ hx₀
  have hW : IsOpen ((U : Set E) ∩ A.act g⁻¹ ⁻¹' S.V) :=
    (A.contDiffOn g⁻¹).continuousOn.isOpen_inter_preimage U.isOpen S.isOpen
  have hxW : A.act g p ∈ (U : Set E) ∩ A.act g⁻¹ ⁻¹' S.V :=
    ⟨hx₀, by rw [mem_preimage, A.act_inv_act g hp]; exact S.mem⟩
  have h₁ : ContDiffOn ℝ ∞ (fun x => A.transport σ g x
      (A.transport σ (S.s (A.act g⁻¹ x)) (A.act g⁻¹ x) α)) ((U : Set E) ∩ A.act g⁻¹ ⁻¹' S.V) :=
    ((ContinuousLinearMap.compContinuousAlternatingMapCLM ℝ E F F
      (ι := Fin n)) (σ g)).contDiff.comp_contDiffOn (contDiffOn_compContinuousLinearMap
        (hS.comp ((A.contDiffOn g⁻¹).mono inter_subset_left) fun _ h => h.2)
        (((A.contDiffOn g⁻¹).fderiv_of_isOpen U.isOpen (by simp)).mono inter_subset_left))
  refine ((h₁.contDiffAt (hW.mem_nhds hxW)).congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [hW.mem_nhds hxW] with x hx
  have h₂ : A.act (g * S.s (A.act g⁻¹ x)) p = x := by
    rw [A.mul_act _ _ p hp, S.act_s _ hx.2, A.act_act_inv g hx.1]
  have h₃ := extend_act hp hα (g * S.s (A.act g⁻¹ x))
  rw [h₂] at h₃
  exact h₃.trans (A.transport_mul σ _ _ hx.1 α)

end SmoothAction

end MathlibExt.SmoothForms
