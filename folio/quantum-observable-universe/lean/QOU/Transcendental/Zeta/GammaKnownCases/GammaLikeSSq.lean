import QOU.Transcendental.Zeta.GammaKnownCases.IsAlgebraicTwoCpowTwoThirds

/-!
# `GammaKnownCases`, step 5 of 14: `gammaLike_s_sq`

Split from `QOU.Transcendental.Zeta.GammaKnownCases` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaKnownCases.lean`.

Archimedean step: T1 gammaLike_s_sq
-/

namespace QOU.Transcendental.Zeta.GammaStandard
open GammaRational Complex
open scoped Real
noncomputable section

/-- **The archimedean step.** `(a ↦ Γ(a), π^{1/2})` is a Γ-like pair: translation, reflection,
integer values and Legendre duplication at `1/6` give nonzero algebraic numbers. -/
def gammaLike : GammaLike where
  γ := fun a : ℚ => Gamma (a : ℂ)
  s := (π : ℂ) ^ ((1 : ℂ) / 2)
  s_ne := by rw [sqrtPi_eq]; exact sqrtPi_ne_zero
  γ_ne := fun a ha => gamma_ne_zero_of_admissible ha
  translation a ha := by
    rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_translationRel ha]
    refine ⟨?_, fun h => ha 0 (by simpa using h)⟩
    have : ((a : ℂ)) = algebraMap ℚ ℂ a := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  reflection a ha := by
    have h0 := admissible_of_not_int a ha
    have h1 := admissible_of_not_int (1 - a) (fun z hz => ha (1 - z) (by push_cast; linarith))
    rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_reflectionRel h0 h1]
    refine ⟨(isAlgebraic_sin_pi_rat a).inv, ?_⟩
    apply inv_ne_zero
    intro hs
    obtain ⟨k, hk⟩ := Complex.sin_eq_zero_iff.mp hs
    have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
    have : (a : ℂ) = k := by
      apply mul_left_cancel₀ hpi; rw [hk]; ring
    exact ha k (by exact_mod_cast this)
  integer n := by
    rw [← gammaMonomialValue_eq_monoEval, gammaMonomialValue_integerRel]
    refine ⟨?_, by exact_mod_cast n.factorial_ne_zero⟩
    have : ((n.factorial : ℂ)) = algebraMap ℚ ℂ n.factorial := by simp
    rw [this]; exact isAlgebraic_algebraMap _
  multiplication_sixth := by
    show IsAlgebraic ℚ (monoEval (fun a : ℚ => Gamma (a : ℂ)) ((π : ℂ) ^ ((1 : ℂ) / 2))
        (multiplicationRel 2 (1 / 6))) ∧ _ ≠ 0
    rw [monoEval_multiplicationRel_two_one_sixth]
    exact ⟨isAlgebraic_two_cpow_two_thirds,
      (cpow_ne_zero_iff_of_exponent_ne_zero (by norm_num)).mpr two_ne_zero⟩

theorem gammaLike_s_sq : gammaLike.s ^ 2 = (π : ℂ) := by
  show ((π : ℂ) ^ ((1 : ℂ) / 2)) ^ 2 = π
  rw [sqrtPi_eq, ← Complex.ofReal_pow, Real.sq_sqrt Real.pi_pos.le]

end
end QOU.Transcendental.Zeta.GammaStandard
