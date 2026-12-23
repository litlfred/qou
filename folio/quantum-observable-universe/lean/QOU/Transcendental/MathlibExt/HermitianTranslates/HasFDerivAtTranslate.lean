import QOU.Transcendental.MathlibExt.HermitianTranslates.SandwichOneEq

/-!
# Forms on the cone of Hermitian squares as functions on the group of units, step 6 of 7: `hasFDerivAt_translate`

The overview is in `QOU.Transcendental.MathlibExt.HermitianTranslates`.

Archimedean step: T3 `HermitianSquares.hasFDerivAt_translate`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms InvariantDerivative
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- The function of a form and a tuple is differentiable at the units, and its derivative at a unit
`g` in the direction `β g` is the derivative at `1` of `c ↦ (c g)`. -/
theorem hasFDerivAt_translate {η : Herm A → Herm A [⋀^Fin n]→L[ℝ] F} {g : Aˣ}
    (hη : DifferentiableAt ℝ η (sandwich (g : A) (star (g : A)) 1)) (v : Fin n → Herm A) :
    HasFDerivAt (translate η v) (fderiv ℝ (translate η v) g) g ∧ ∀ β : A,
      fderiv ℝ (translate η v) g (β * g) = fderiv ℝ (fun c : A => η
        (sandwich c (star c) (sandwich (g : A) (star (g : A)) 1)) fun j =>
          sandwich c (star c) (sandwich (g : A) (star (g : A)) (v j))) 1 β := by
  let φ : A → F := fun c => η (sandwich c (star c) (sandwich (g : A) (star (g : A)) 1)) fun j =>
    sandwich c (star c) (sandwich (g : A) (star (g : A)) (v j))
  obtain ⟨D, hD', -⟩ := hasFDerivAt_pullback_apply (L := fun c : A => sandwich c (star c)) hη
    hasFDerivAt_sandwich sandwich_one_eq fun j => sandwich (g : A) (star (g : A)) (v j)
  have h₁ : HasFDerivAt (fun c : A => c * (↑g⁻¹ : A))
      ((ContinuousLinearMap.mul ℝ A).flip (↑g⁻¹ : A)) g :=
    ((ContinuousLinearMap.mul ℝ A).flip (↑g⁻¹ : A)).hasFDerivAt
  have hD : HasFDerivAt φ D ((g : A) * ↑g⁻¹) := by
    rw [g.mul_inv]
    exact hD'
  have h₃ : HasFDerivAt (fun c : A => φ (c * ↑g⁻¹))
      (D.comp ((ContinuousLinearMap.mul ℝ A).flip (↑g⁻¹ : A))) (g : A) :=
    HasFDerivAt.comp (f := fun c : A => c * (↑g⁻¹ : A)) (g : A) hD h₁
  have h₄ : translate η v = fun c : A => φ (c * ↑g⁻¹) := funext fun c => by
    have h := translate_mul η v (c * ↑g⁻¹) g
    rwa [Units.inv_mul_cancel_right] at h
  have h₂ : HasFDerivAt (translate η v) (D.comp ((ContinuousLinearMap.mul ℝ A).flip (↑g⁻¹ : A)))
      (g : A) := by
    rw [h₄]
    exact h₃
  refine ⟨h₂.differentiableAt.hasFDerivAt, fun β => ?_⟩
  refine Eq.trans ?_ (DFunLike.congr_fun (show HasFDerivAt φ D 1 from hD').fderiv β).symm
  rw [h₂.fderiv]
  change D (β * g * ↑g⁻¹) = D β
  rw [Units.mul_inv_cancel_right]

end MathlibExt.HermitianSquares
