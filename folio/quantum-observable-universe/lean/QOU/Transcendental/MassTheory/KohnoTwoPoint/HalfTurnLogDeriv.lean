import QOU.Transcendental.MassTheory.KohnoTwoPoint

/-!
# `KohnoTwoPoint`, step 1 of 5: `halfTurn_logDeriv`

Split from `QOU.Transcendental.MassTheory.KohnoTwoPoint` so that each module carries one archimedean step.
The file's overview is in `KohnoTwoPoint.lean`. Statement and proof unchanged.

Archimedean step: T3 halfTurn_logDeriv
-/

open Set
namespace QOU.Mass.KohnoTwoPoint
section Analysis

/-- Along the half-turn `w(t) = w₀ e^{iπt}`, the logarithmic derivative is `iπ`,
so `λ Ω dlog w` pulls back to `(iπλ) Ω dt`. -/
lemma halfTurn_logDeriv (w₀ : ℂ) (t : ℝ) :
    HasDerivAt (fun s : ℝ => w₀ * Complex.exp (Complex.I * Real.pi * s))
      ((Complex.I * Real.pi) * (w₀ * Complex.exp (Complex.I * Real.pi * t))) t := by
  have h : HasDerivAt (fun z : ℂ => w₀ * Complex.exp (Complex.I * Real.pi * z))
      (w₀ * (Complex.exp (Complex.I * Real.pi * t) * (Complex.I * Real.pi))) (t : ℂ) := by
    have := ((hasDerivAt_id (t : ℂ)).const_mul (Complex.I * Real.pi)).cexp
    simpa using this.const_mul w₀
  have := h.comp_ofReal
  convert this using 1
  ring

end Analysis
end QOU.Mass.KohnoTwoPoint
