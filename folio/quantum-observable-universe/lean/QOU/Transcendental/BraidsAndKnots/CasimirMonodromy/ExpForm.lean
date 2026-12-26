import QOU.Transcendental.BraidsAndKnots.AssociatorLaws.FiniteNorm
import Mathlib.Analysis.Normed.Algebra.Exponential

/-!
# The exponential series of a finite-dimensional algebra, under a linear form

Let `A` be a finite-dimensional complex algebra, with the norm `finNormedRing`. All its norms are equivalent. For a linear form
`F` on `A` the series `Σ_r F(x^r / r!)` converges to `F(exp x)`.

Archimedean step: T3 `hasSum_exp_form`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

/-- **The exponential of an operator** on a finite-dimensional complex vector space. All norms on `End V` give the same series. -/
noncomputable def expEnd {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] (x : Module.End ℂ V) : Module.End ℂ V :=
  NormedSpace.exp ℂ x

theorem hasSum_exp_form {A : Type*} [Ring A] [Algebra ℂ A] [Module.Finite ℂ A] (F : A →ₗ[ℂ] ℂ) (x : A) :
    HasSum (fun r : ℕ => F ((r.factorial : ℂ)⁻¹ • x ^ r)) (F (NormedSpace.exp ℂ x)) :=
  (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) x).mapL ⟨F, F.continuous_of_finiteDimensional⟩

end KZHolonomy
