import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal.FibreQParamFibreB
import QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal

/-!
# `PhiBSArgumentIdentificationReal`, step 4 of 10: `to_exponentMatch`

Split from `QOU.Transcendental.Nuclear.PhiBSArgumentIdentificationReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 to_exponentMatch
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- Every `SArgumentIdentification` induces the algebraic `SArgumentExponentMatch` schema. -/
theorem to_exponentMatch (zArg S : ℝ → ℝ) [h : SArgumentIdentification zArg S] :
    SArgumentExponentMatch (fun q₀ z => phase (fibreB q₀) z) zArg S :=
  ⟨h.readout⟩

end QOU.QBeta.PhiBSArgumentIdentification
