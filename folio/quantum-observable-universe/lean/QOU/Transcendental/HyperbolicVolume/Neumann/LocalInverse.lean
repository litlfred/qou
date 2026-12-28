import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv

/-!
# The local inverse of a smooth function of one variable

Archimedean step: T3 exists_local_inverse
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

/-- **The local inverse.** -/
theorem exists_local_inverse {φ : ℝ → ℝ} {φ' x₀ : ℝ} (hφ : ContDiffAt ℝ 2 φ x₀) (hd : HasDerivAt φ φ' x₀) (h0 : φ' ≠ 0) :
    ∃ g : ℝ → ℝ, ContDiffAt ℝ 2 g (φ x₀) ∧ ∀ᶠ x in 𝓝 x₀, g (φ x) = x := by
  have h1 : HasFDerivAt φ ((ContinuousLinearEquiv.unitsEquivAut ℝ (Units.mk0 φ' h0) : ℝ ≃L[ℝ] ℝ) : ℝ →L[ℝ] ℝ) x₀ := hd.hasFDerivAt_equiv h0
  have h2 := hφ.hasStrictFDerivAt' h1 (by norm_num)
  let T := h2.toOpenPartialHomeomorph φ
  have hm : x₀ ∈ T.source := h2.mem_toOpenPartialHomeomorph_source
  have hs : T.symm (φ x₀) = x₀ := T.left_inv hm
  refine ⟨T.symm, T.contDiffAt_symm (T.map_source hm) (f₀' := ContinuousLinearEquiv.unitsEquivAut ℝ (Units.mk0 φ' h0)) ?_ ?_, ?_⟩
  · show HasFDerivAt φ _ (T.symm (φ x₀)); rw [hs]; exact h1
  · show ContDiffAt ℝ 2 φ (T.symm (φ x₀)); rw [hs]; exact hφ
  · filter_upwards [T.open_source.mem_nhds hm] with x hx using T.left_inv hx

end QOU.HyperbolicVolume.Neumann
