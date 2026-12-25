import QOU.Transcendental.Nuclear.FiveTwoCollisionExact
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance
import QOU.Core.FiveTwoCollisionAlgebra

/-!
# `FiveTwoCollisionExact`, step 2 of 2: `pairDisc_arccos_collCos`

Split from `QOU.Transcendental.Nuclear.FiveTwoCollisionExact` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `FiveTwoCollisionExact.lean`, which holds step 1.

Archimedean step: T2 pairDisc_arccos_collCos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real

/-- The collision exists and sits at `arccos c*`. -/
theorem pairDisc_arccos_collCos : pairDisc (Real.arccos collCos) = 0 := by
  obtain ⟨c, hc, hcz⟩ := exists_collision
  rwa [← collision_eq_arccos hc hcz]

end QOU.QBeta.FiveTwoDeformedSaddle
