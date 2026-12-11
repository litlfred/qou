import QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand.HasDerivAtRhoR

/-!
# `RingMassLinkingThreeStrand`, step 3 of 5: `hasDerivAt_traceR`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `RingMassLinkingThreeStrand.lean`.

Archimedean step: T3 hasDerivAt_traceR
-/

namespace QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand

open QOU.Observations.RingMassLinkingThreeStrand QOU.QBeta.WeightSpaceMarkov
theorem hasDerivAt_traceR (w : List Letter) :
    HasDerivAt (fun q => (rhoR q w).trace) ((Q w).trace : ℝ) 1 := by
  have := (hasDerivAt_rhoR w 0 0).add (hasDerivAt_rhoR w 1 1)
  simp only [Matrix.trace_fin_two]
  convert this using 1
  simp [toR]

end QOU.Transcendental.MassTheory.RingMassLinkingThreeStrand
