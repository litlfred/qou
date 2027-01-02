import QOU.Transcendental.QCalculus.ModularLawObstruction.ThetaNeZero
import QOU.Transcendental.QCalculus.ModularLawObstruction.WeightOfLaw

/-!
# The theta function is not a function of the nome

Archimedean step: T3 theta_law_and_not_function
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- The theta function obeys the law of weight one half, and it is not a function of `q`. -/
theorem theta_law_and_not_function :
    (∀ τ : ℂ, 0 < τ.im → jacobiTheta (-1 / τ) = (-I * τ) ^ (1 / 2 : ℂ) * jacobiTheta τ) ∧
      ¬ ∃ f : ℂ → ℂ, ∀ τ : ℂ, 0 < τ.im → jacobiTheta τ = f (nome τ) := by
  have law (τ : ℂ) (h : 0 < τ.im) :
      jacobiTheta (-1 / τ) = (-I * τ) ^ (1 / 2 : ℂ) * jacobiTheta τ := by
    have := jacobiTheta_S_smul ⟨τ, h⟩
    rw [UpperHalfPlane.modular_S_smul] at this
    simpa [neg_div, one_div, inv_neg] using this
  refine ⟨law, ?_⟩
  rintro ⟨f, hf⟩
  have hI : 0 < (I : ℂ).im := by simp
  obtain ⟨n, hn⟩ := weight_of_law (f := f) (k := 1 / 2)
    (fun σ hs => by rw [← hf _ (S_im_pos hs), ← hf _ hs, law σ hs])
    ⟨I, hI, by rw [← hf _ hI]; exact jacobiTheta_I_ne_zero⟩
  have h8 : (8 * n : ℂ) = (1 : ℤ) := by push_cast; linear_combination -2 * hn
  have : (8 * n : ℤ) = 1 := by exact_mod_cast h8
  omega

end QOU.Transcendental.QCalculus.ModularLaw
