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
        / phaseSpaceReal ((ctx.m_μ / ctx.m_τ) ^ 2) :=
  tau_leptonic_universality

end QOU.Archimedean
