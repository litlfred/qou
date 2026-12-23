import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic.FiniteSupportSmul

/-!
# Smooth forms with a group action are acyclic, step 3 of 4: `contDiffOn_average`

The overview is in `QOU.Transcendental.MathlibExt.SmoothFormsAcyclic`.

Archimedean step: T3 `SmoothForms.Cutoff.contDiffOn_average`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

open CategoryTheory CategoryTheory.Limits

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {U : Opens E} (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F]
  [NormedSpace ℝ F] (σ : Γ →* (F →L[ℝ] F))

namespace Cutoff

variable {A} (c : Cutoff A) {n : ℕ}

theorem contDiffOn_average (a : Γ → smoothForms F U n) : ContDiffOn ℝ ∞ (c.average a) U := by
  intro x hx
  obtain ⟨V, hV, h⟩ := c.locallyFinite x hx
  have hsum : ContDiffAt ℝ ∞
      (fun y => ∑ g ∈ h.toFinset, c.χ (A.act g⁻¹ y) • (a g).1 y) x :=
    ContDiffAt.sum fun g _ => ContDiffAt.smul
      ((c.contDiffOn.comp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)).contDiffAt (U.isOpen.mem_nhds hx))
      (contDiffAt (a g) hx)
  refine (hsum.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [hV, U.isOpen.mem_nhds hx] with y hy hyU
  refine finsum_eq_sum_of_support_subset _ fun g hg => ?_
  rw [Finite.coe_toFinset]
  exact ⟨y, hy, hyU, fun h => hg (show c.χ (A.act g⁻¹ y) • (a g).1 y = 0 by
    rw [h, zero_smul])⟩

end Cutoff

end MathlibExt.SmoothForms
