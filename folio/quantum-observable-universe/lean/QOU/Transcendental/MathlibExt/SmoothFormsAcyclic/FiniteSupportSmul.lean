import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic.FormsRhoApply

/-!
# Smooth forms with a group action are acyclic, step 2 of 4: `finite_support_smul`

The overview is in `QOU.Transcendental.MathlibExt.SmoothFormsAcyclic`.

Archimedean step: T3 `SmoothForms.Cutoff.finite_support_smul`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

open CategoryTheory CategoryTheory.Limits

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {U : Opens E} (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F]
  [NormedSpace ℝ F] (σ : Γ →* (F →L[ℝ] F))

/-- A cutoff function for an action: a smooth function whose translates are locally finite and
have sum `1`. -/
structure Cutoff where
  /-- The cutoff function. -/
  χ : E → ℝ
  contDiffOn : ContDiffOn ℝ ∞ χ U
  locallyFinite (x : E) : x ∈ U →
    ∃ V ∈ 𝓝 x, {g : Γ | ∃ y ∈ V, y ∈ U ∧ χ (A.act g⁻¹ y) ≠ 0}.Finite
  sum_eq_one (x : E) : x ∈ U → ∑ᶠ g : Γ, χ (A.act g⁻¹ x) = 1

namespace Cutoff

variable {A} (c : Cutoff A) {n : ℕ}

/-- The average of a family of forms with respect to a cutoff function. -/
noncomputable def average (a : Γ → smoothForms F U n) (x : E) : E [⋀^Fin n]→L[ℝ] F :=
  ∑ᶠ g : Γ, c.χ (A.act g⁻¹ x) • (a g).1 x

theorem finite_support_smul (a : Γ → smoothForms F U n) {x : E} (hx : x ∈ U) :
    (Function.support fun g : Γ => c.χ (A.act g⁻¹ x) • (a g).1 x).Finite :=
  have ⟨_, hV, h⟩ := c.locallyFinite x hx
  h.subset fun g hg => ⟨x, mem_of_mem_nhds hV, hx, fun h => hg (show c.χ (A.act g⁻¹ x) • (a g).1 x = 0 by
    rw [h, zero_smul])⟩

end Cutoff

end MathlibExt.SmoothForms
