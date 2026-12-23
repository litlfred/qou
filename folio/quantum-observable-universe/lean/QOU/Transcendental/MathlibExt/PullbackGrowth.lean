import QOU.Transcendental.MathlibExt.PullbackGrowth.ExistsContDiffAtCompContinuousLinearMap

/-!
# The derivatives of a pullback are bounded by the derivatives of the form

Let `φ` be a smooth map that is defined near `o`.  Then the derivatives at `o` of the pullback of a
form `η` along `φ` of order at most `j` are bounded by a constant, that does not depend on `η`,
times the largest derivative of `η` at `φ(o)` of order at most `j`.

* `SmoothForms.exists_norm_iteratedFDeriv_clm_comp_le_sum`: the bound for a composition.
* `SmoothForms.exists_norm_iteratedFDeriv_pull_le`: the bound for a pullback.

Archimedean step: T3 `SmoothForms.exists_norm_iteratedFDeriv_pull_le`
-/

namespace MathlibExt.SmoothForms

open Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

variable {E E' F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup E']
  [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ} {U : Opens E} {V : Opens E'}

/-- **The derivatives of a pullback are bounded by those of the form**, uniformly in the form. -/
theorem exists_norm_iteratedFDeriv_pull_le {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U)
    (h : MapsTo φ U V) {o : E} (ho : o ∈ U) (j : ℕ) : ∃ C, 0 ≤ C ∧
      ∀ (η : smoothForms F V n) (M : ℝ), (∀ i ≤ j, ‖iteratedFDeriv ℝ i η.1 (φ o)‖ ≤ M) →
        ‖iteratedFDeriv ℝ j (pull φ hφ h η).1 o‖ ≤ C * M := by
  have hφo := hφ.contDiffAt (U.isOpen.mem_nhds ho)
  obtain ⟨P, hP, hP'⟩ := exists_contDiffAt_compContinuousLinearMap (F := F) (n := n)
    (hφo.fderiv_right (m := ∞) (by simp))
  obtain ⟨C, hC, h₁⟩ := exists_norm_iteratedFDeriv_clm_comp_le_sum hφo hP j
  refine ⟨C, hC, fun η M hM => ?_⟩
  have he : (pull φ hφ h η).1 =ᶠ[𝓝 o] fun y => P y (η.1 (φ y)) := by
    filter_upwards [U.isOpen.mem_nhds ho] with y hy
    rw [pull_apply _ _ _ hy, hP']
  rw [(he.iteratedFDeriv ℝ j).eq_of_nhds]
  exact h₁ _ M (η.2.1.contDiffAt (V.isOpen.mem_nhds (h ho))) hM

end MathlibExt.SmoothForms
