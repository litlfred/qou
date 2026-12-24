import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.PairDiscEqZeroUnique

/-!
# `FiveTwoEnvelopeInstance`, step 60 of 61: `envelopeS_total_concrete_of_unique_collision`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 envelopeS_total_concrete_of_unique_collision
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **The transport at the concrete labelling, with continuity supplied.**

`S(π) − S(0) = π²` now rests on exactly one thing: that the collision `φ₀` is the
**only** zero of `pairDisc` on the open arc. That is a statement about a quartic
in `cos φ`, carried here as a hypothesis and discharged by `pairDisc_eq_zero_unique`.
The root is exact: `cos φ₀ = (3 − (5 + 4√2)·√(8√2 − 11))/4`
(inside `FiveTwoCollisionExact.collision_eq_arccos`). -/
theorem envelopeS_total_concrete_of_unique_collision {c : ℝ} (hc0 : 0 < c) (hcπ : c < π)
    (hcoll : ∀ φ ∈ Set.Ioo (0 : ℝ) π, φ ≠ c → pairDisc φ ≠ 0) :
    envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) π
      = envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2) 0 + π ^ 2 :=
  envelopeS_total_concrete hc0 hcπ hcoll continuousOn_envelopeS_concrete

end QOU.QBeta.FiveTwoDeformedSaddle
