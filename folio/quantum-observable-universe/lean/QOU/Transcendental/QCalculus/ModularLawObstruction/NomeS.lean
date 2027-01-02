import QOU.Transcendental.QCalculus.ModularLawObstruction.NomeAddNat
import QOU.Transcendental.QCalculus.ModularLawObstruction.NormNomeLtOne

/-!
# The modular transform does not act on the nome

Archimedean step: T3 nome_S_not_function_of_nome
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- The modular transform does not act on `q`: no function sends `exp(2πiτ)` to `exp(-2πi/τ)`, and
`q̃` is never `q⁻¹`. -/
theorem nome_S_not_function_of_nome :
    (¬ ∃ f : ℂ → ℂ, ∀ τ : ℂ, 0 < τ.im → nome (-1 / τ) = f (nome τ)) ∧
      ∀ τ : ℂ, 0 < τ.im → nome (-1 / τ) ≠ (nome τ)⁻¹ := by
  constructor
  · rintro ⟨f, hf⟩
    have h1 := hf I (by simp)
    have h2 := hf (I + (1 : ℕ)) (by simp)
    rw [nome_add_nat, ← h1] at h2
    have h3 := congrArg norm h2
    rw [norm_nome, norm_nome, Real.exp_eq_exp] at h3
    have e1 : (-1 / I : ℂ).im = 1 := by simp
    have e2 : (-1 / (I + (1 : ℕ)) : ℂ).im = 1 / 2 := by
      rw [neg_div, one_div, neg_im, inv_im]; norm_num [normSq_apply]
    rw [e1, e2] at h3
    have := Real.pi_pos
    linarith
  · intro τ h he
    have h1 := norm_nome_lt_one_iff.mpr (S_im_pos h)
    have h2 := norm_nome_lt_one_iff.mpr h
    rw [he, norm_inv] at h1
    exact absurd h1 (not_lt.mpr ((one_le_inv₀ (norm_pos_iff.mpr (exp_ne_zero _))).mpr h2.le))

end QOU.Transcendental.QCalculus.ModularLaw
