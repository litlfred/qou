import MathlibExt.EndDeterminant
import QOU.Transcendental.MathlibExt.GeneralLinearComparison

/-!
# The determinant of an element of `GL_n` at the archimedean places, step 1 of 6: `det_mulLeft_endAlgebra`

The overview is in `QOU.Transcendental.MathlibExt.PlacesModulus`.

Archimedean step: T3 `GeneralLinear.det_mulLeft_endAlgebra`
-/

namespace MathlibExt.GeneralLinear

open UnitModulus DiscreteLinearGroup

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {κ : Type} [Fintype κ]

/-- The determinant of an operator on `𝕜ⁿ`. -/
noncomputable def opDet {𝕜 : Type} [RCLike 𝕜] (x : EndAlgebra 𝕜 κ) : 𝕜 :=
  LinearMap.det (x : EuclideanSpace 𝕜 κ →L[𝕜] EuclideanSpace 𝕜 κ).toLinearMap

theorem det_mulLeft_endAlgebra {𝕜 : Type} [RCLike 𝕜] (x : EndAlgebra 𝕜 κ) :
    LinearMap.det (LinearMap.mulLeft ℝ x) = Algebra.norm ℝ (opDet x ^ Fintype.card κ) := by
  let e : EndAlgebra 𝕜 κ ≃ₗ[ℝ] Module.End 𝕜 (EuclideanSpace 𝕜 κ) :=
    (placeEquiv 𝕜 κ).toAlgEquiv.toLinearEquiv
  have h : ((LinearMap.mulLeft 𝕜 (placeEquiv 𝕜 κ x)).restrictScalars ℝ) =
      e.toLinearMap ∘ₗ LinearMap.mulLeft ℝ x ∘ₗ e.symm.toLinearMap := by
    refine LinearMap.ext fun y => ?_
    obtain ⟨z, rfl⟩ := e.surjective y
    change _ = e (x * e.symm (e z))
    rw [e.symm_apply_apply]
    exact (map_mul (placeEquiv 𝕜 κ) x z).symm
  have h₁ := LinearMap.det_conj (LinearMap.mulLeft ℝ x) e
  rw [← h, LinearMap.det_restrictScalars, EndDeterminant.det_mulLeft_end,
    finrank_euclideanSpace] at h₁
  exact h₁.symm

end MathlibExt.GeneralLinear
