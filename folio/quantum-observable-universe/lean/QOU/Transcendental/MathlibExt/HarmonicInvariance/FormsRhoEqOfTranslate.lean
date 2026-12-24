import QOU.Transcendental.MathlibExt.LieCohomologyPlaces.Archimedean
import QOU.Transcendental.MathlibExt.ConeTransitive
import QOU.Transcendental.MathlibExt.FormsFromFunctions
import QOU.Transcendental.MathlibExt.HomogeneousForms
import QOU.Transcendental.MathlibExt.UnitaryInvariantForms

/-!
# Forms that are invariant under the identity component, step 1 of 4: `formsρ_eq_of_translate`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicInvariance`.

Archimedean step: T3 `HermitianSquares.formsρ_eq_of_translate`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms SmoothVectors LieCohomology
open scoped Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- Invariance under an element of the group in terms of the components. -/
theorem formsρ_eq_of_translate {η : smoothForms F (cone A) n} {a : Aˣ}
    (h : ∀ (g : Aˣ) v, translate η.1 v (↑a⁻¹ * g) = translate η.1 v g) :
    (action A).formsρ (1 : Aˣ →* (F →L[ℝ] F)) n a η = η := by
  refine ext fun x hx => ?_
  obtain ⟨g, hg⟩ := hx
  have hg' : square g = x := Subtype.ext ((sandwich_one (g : A)).trans hg.symm)
  rw [(action A).formsρ_apply _ a η ⟨g, hg⟩]
  refine ContinuousAlternatingMap.ext fun v => ?_
  let w (j : Fin n) : Herm A := sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (v j)
  have hw (j : Fin n) : sandwich (g : A) (star (g : A)) (w j) = v j := by
    have h₁ := sandwich_inv_sandwich g⁻¹ (v j)
    rwa [inv_inv] at h₁
  have h₁ := h g w
  rw [translate_mul] at h₁
  simp only [translate, hw] at h₁
  rw [← hg']
  refine Eq.trans ?_ h₁
  have h₂ : fderiv ℝ ((action A).act a⁻¹) (square g) =
      (sandwich (↑a⁻¹ : A) (star (↑a⁻¹ : A)) : Herm A →L[ℝ] Herm A) :=
    (sandwich (↑a⁻¹ : A) (star (↑a⁻¹ : A)) : Herm A →L[ℝ] Herm A).fderiv
  rw [h₂]
  rfl

end MathlibExt.HermitianSquares
