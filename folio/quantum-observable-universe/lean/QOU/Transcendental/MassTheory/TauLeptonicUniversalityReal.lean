import QOU.Transcendental.MassTheory.TauLeptonicUniversalityReal.PhaseSpaceRealAtOne

/-!
# Real-logarithm specialisation of tau leptonic universality

Specialises the algebraic `QOU.Archimedean.phaseSpace` and
`QOU.Archimedean.tau_leptonic_universality` of
`QOU.MassTheory.tau_leptonic_universality` to `K = ℝ` and `logSym = Real.log`
inside the `QOU/Transcendental/` analytic boundary (`qou-dk7p`).

-- Ref: [leitner2026] predicted-spectra/tau-leptonic-universality.md; bean `qou-dk7p`.

The earlier steps of this file are a chain of modules under `TauLeptonicUniversalityReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 tau_leptonic_universality_real
-/
set_option autoImplicit false

namespace QOU.Archimedean

/-- Real-analytic tau leptonic universality specialised to `Real.log`. -/
theorem tau_leptonic_universality_real [ctx : TauLeptonicContext ℝ Real.log] :
    ctx.BR_e / ctx.BR_μ
      = phaseSpaceReal ((ctx.m_e / ctx.m_τ) ^ 2)
        / phaseSpaceReal ((ctx.m_μ / ctx.m_τ) ^ 2) := by
  have hτ : ctx.m_τ ^ 2 ≠ 0 := pow_ne_zero 2 ctx.m_τ_pos.ne'
  have he : (ctx.m_e / ctx.m_τ) ^ 2 = ctx.x_e := by
    rw [div_pow, ← ctx.x_e_eq, mul_div_cancel_right₀ _ hτ]
  have hμ : (ctx.m_μ / ctx.m_τ) ^ 2 = ctx.x_μ := by
    rw [div_pow, ← ctx.x_μ_eq, mul_div_cancel_right₀ _ hτ]
  have hf : phaseSpace Real.log ctx.x_μ ≠ 0 := fun h0 =>
    ctx.BR_μ_ne_zero (by rw [ctx.BR_μ_factored, h0, mul_zero])
  rw [he, hμ, div_eq_div_iff ctx.BR_μ_ne_zero hf, tau_leptonic_universality, mul_comm]

end QOU.Archimedean
