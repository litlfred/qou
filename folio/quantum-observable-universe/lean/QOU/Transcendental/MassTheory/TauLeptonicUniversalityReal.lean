import QOU.MassTheory.tau_leptonic_universality
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Real-logarithm specialisation of tau leptonic universality

Specialises the algebraic `QOU.Archimedean.phaseSpace` and
`QOU.Archimedean.tau_leptonic_universality` of
`QOU.MassTheory.tau_leptonic_universality` to `K = ℝ` and `logSym = Real.log`
inside the `QOU/Transcendental/` analytic boundary (`qou-dk7p`).

-- Ref: [leitner2026] predicted-spectra/tau-leptonic-universality.md; bean `qou-dk7p`.
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- Real-analytic leptonic phase-space factor `f(x) = phaseSpace Real.log x`. -/
noncomputable abbrev phaseSpaceReal (x : ℝ) : ℝ :=
  phaseSpace Real.log x

/-- Real boundary value `phaseSpaceReal 0 = 1`. -/
theorem phaseSpaceReal_at_zero : phaseSpaceReal 0 = 1 :=
  phaseSpace_at_zero Real.log

/-- Real boundary value `phaseSpaceReal 1 = 0`. -/
theorem phaseSpaceReal_at_one : phaseSpaceReal 1 = 0 :=
  phaseSpace_at_one Real.log Real.log_one

/-- Real-analytic tau leptonic universality specialised to `Real.log`. -/
theorem tau_leptonic_universality_real [ctx : TauLeptonicContext ℝ Real.log] :
    ctx.BR_e / ctx.BR_μ
      = phaseSpaceReal ((ctx.m_e / ctx.m_τ) ^ 2)
        / phaseSpaceReal ((ctx.m_μ / ctx.m_τ) ^ 2) :=
  tau_leptonic_universality

end QOU.Archimedean
