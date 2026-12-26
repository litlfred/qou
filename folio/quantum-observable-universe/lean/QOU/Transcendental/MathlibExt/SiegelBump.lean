import QOU.Transcendental.MathlibExt.SiegelBump.ExistsNormIteratedFDerivSiegelBumpLe

/-!
# A bump function on a Siegel set

A Siegel set is defined by bounds for finitely many functions: the Gram–Schmidt coefficients and the
ratios of the Gram–Schmidt lengths at the places.  A product of bump functions of these functions is
`1` on a Siegel set and vanishes outside a larger one.

* `GramCoordinates.IsSiegel`: the Siegel sets.
* `GramCoordinates.siegelBump`: the function.
* `GramCoordinates.exists_norm_iteratedFDeriv_siegelBump_le`: the growth of its derivatives.
* `GramCoordinates.contDiffOn_siegelBump`: its smoothness.

Archimedean step: T1 `GramCoordinates.contDiffOn_siegelBump`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms HermitianSquares
open scoped InnerProductSpace ContDiff Topology

variable {ι : Type} {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {N : ℕ}

section Growth

variable {A : Type} [NormedRing A] [NormOneClass A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {π : ∀ i, A →+* Op (𝕜 i) N}
  (hπ : ∀ i a, ‖π i a‖ ≤ ‖a‖) (hs : ∀ i a, π i (star a) = star (π i a))

include hπ hs

variable [Fintype ι]

omit [NormOneClass A] in
/-- The bump function is smooth on the cone. -/
theorem contDiffOn_siegelBump (β : ContDiffBump (0 : ℝ)) :
    ContDiffOn ℝ ∞ (fun x : Herm A => siegelBump π β (x : A)) (cone A) := fun x hx => by
  obtain ⟨a, ha⟩ := hx
  have h₁ : ContDiffAt ℝ ∞ (fun x : Herm A =>
      siegelBump π β (sandwich (a : A) (star (a : A)) x : Herm A)) 1 :=
    contDiffAt_prod fun j _ => β.contDiffAt.comp (1 : Herm A) (contDiffAt_siegelCoord hπ hs j a)
  have h₂ : sandwich (↑a⁻¹ : A) (star (↑a⁻¹ : A)) x = 1 := by
    rw [← sandwich_inv_sandwich a 1]
    exact congrArg _ (Subtype.ext (ha.trans (sandwich_one (a : A)).symm))
  have h₃ : (fun x : Herm A => siegelBump π β (x : A)) = (fun x : Herm A =>
      siegelBump π β (sandwich (a : A) (star (a : A)) x : Herm A)) ∘
        sandwich (↑a⁻¹ : A) (star (↑a⁻¹ : A)) := by
    funext y
    have h₄ := sandwich_inv_sandwich a⁻¹ y
    rw [inv_inv] at h₄
    exact congrArg (fun y : Herm A => siegelBump π β (y : A)) h₄.symm
  rw [h₃]
  refine (ContDiffAt.comp x ?_ (ContinuousLinearMap.contDiff _).contDiffAt).contDiffWithinAt
  rw [h₂]
  exact h₁

end Growth

end MathlibExt.GramCoordinates
