import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCoord
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmulUpper

/-!
# An ideal vertex that can be moved away from infinity: `eq_one_of_upper`

Archimedean step: T3 eq_one_of_upper
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set

open QOU.Core.SlTwoEntries QOU.Core.VectorAction

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- An upper triangular element of a group that acts freely is trivial if its diagonal entries have absolute value `1` and it is not a translation, or if
it is `± 1`. -/
theorem eq_one_of_upper (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (δ : Γ) (h0 : (δ : SL2C) 1 0 = 0) (h1 : Complex.normSq ((δ : SL2C) 0 0) = 1)
    {z : ℂ} (hz : (δ : SL2C) 0 0 * ((δ : SL2C) 0 0 * z + (δ : SL2C) 0 1) = z) : δ = 1 := by
  have hp : (![z.re, z.im, 1] : Fin 3 → ℝ) ∈ upperHalfSpace := show (0 : ℝ) < 1 from one_pos
  refine hfree δ _ hp ?_
  obtain ⟨e1, e2⟩ := smul_of_upper h0 hp
  have e3 := e1.trans hz
  show (δ : SL2C) • (![z.re, z.im, 1] : Fin 3 → ℝ) = _
  funext i
  fin_cases i
  · exact congrArg Complex.re e3
  · exact congrArg Complex.im e3
  · rw [h1, one_mul] at e2; exact e2

end QOU.HyperbolicVolume.Neumann
