import QOU.Transcendental.MathlibExt.Dolbeault.DzOfHasDerivAt
import QOU.Transcendental.MathlibExt.Dolbeault

/-!
# `Dolbeault`, step 6 of 23: `hasFDerivAt_comp_holo`

Split from `QOU.Transcendental.MathlibExt.Dolbeault` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasFDerivAt_comp_holo
-/

open Complex

namespace Dolbeault

/-- The derivative of `f ∘ g`, `g` holomorphic, as a real-linear map. -/
theorem hasFDerivAt_comp_holo {f g : ℂ → ℂ} {g' z : ℂ} (hf : DifferentiableAt ℝ f (g z))
    (hg : HasDerivAt g g' z) :
    HasFDerivAt (fun w => f (g w))
      ((fderiv ℝ f (g z)).comp
        ((ContinuousLinearMap.smulRight (1 : ℂ →L[ℂ] ℂ) g').restrictScalars ℝ)) z :=
  hf.hasFDerivAt.comp z (hg.hasFDerivAt.restrictScalars ℝ)

end Dolbeault
