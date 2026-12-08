import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.EnvelopeSTotalOfIoo

/-!
# `FiveTwoEnvelopeInstance`, step 43 of 61: `envelopeS_total_concrete`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 envelopeS_total_concrete
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **The transport, reduced to continuity alone.**

Given a collision point `c` and continuity of `S` on the closed interval, the
whole of `S(π) − S(0) = π²` follows. Every other hypothesis
`hasDerivAt_envelopeS` and `envelopeS_total` between them asked for is now a
theorem about the concrete labelling.

⚠ What is *not* here: `hcont`. Its hard point is `φ = π`, where two of the `Li₂`
arguments land on the cut — the `Li₂` half of that is proved
(`continuousAt_re_cLiTwoExt`, 2-D), but composing it along the arc is not
written. -/
theorem envelopeS_total_concrete {c : ℝ} (hc0 : 0 < c) (hcπ : c < π)
    (hcoll : ∀ φ ∈ Set.Ioo (0 : ℝ) π, φ ≠ c → pairDisc φ ≠ 0)
    (hcont : ContinuousOn (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2))
      (Set.Icc 0 π)) :
    envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) π
      = envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) 0 + π ^ 2 :=
  envelopeS_total_of_ioo hc0 hcπ hcont
    (fun φ hφ hne => hasDerivAt_envelopeS_concrete_of_ne (hcoll φ hφ hne) hφ.1 hφ.2)

end QOU.QBeta.FiveTwoDeformedSaddle
