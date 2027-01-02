import QOU.Transcendental.QCalculus.ModularLawObstruction.NormNome

/-!
# Every point of the punctured disc is a nome

Archimedean step: T3 exists_nome
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- Every point of the punctured disc is a nome. -/
theorem exists_nome {z : ℂ} (h0 : z ≠ 0) (h1 : ‖z‖ < 1) : ∃ τ : ℂ, 0 < τ.im ∧ nome τ = z := by
  have hpi : (2 * Real.pi * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have hz : nome (log z / (2 * Real.pi * I)) = z := by
    rw [nome, mul_div_cancel₀ _ hpi, exp_log h0]
  refine ⟨_, ?_, hz⟩
  by_contra hn
  rw [← hz, norm_nome, Real.exp_lt_one_iff] at h1
  have := mul_nonneg (mul_pos two_pos Real.pi_pos).le (neg_nonneg.mpr (not_lt.mp hn))
  linarith

end QOU.Transcendental.QCalculus.ModularLaw
