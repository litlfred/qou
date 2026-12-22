import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 2 of 10: `fibreB_sq`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fibreB_sq
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- `b(q₀)² = ln q₀ / (2π)` on `q₀ ≥ 1`. -/
theorem fibreB_sq {q₀ : ℝ} (h : 1 ≤ q₀) :
    fibreB q₀ ^ 2 = Real.log q₀ / (2 * Real.pi) :=
  Real.sq_sqrt (div_nonneg (Real.log_nonneg h) (by positivity))

end QOU.QBeta.PhiBSArgumentIdentification
