import QOU.Transcendental.Zeta.ContinuationBoundary.Continuation
import QOU.Transcendental.Zeta.ContinuationBoundary
import QOU.Transcendental.Zeta.HasseConvergence
import QOU.Transcendental.Zeta.HasseConvergence.HasseZetaIdentity
import QOU.Transcendental.Zeta.HasseRate
import QOU.Core.CutLimit

/-!
# `ContinuationBoundary`, step 5 of 7: `continuation_of_mathlib`

Split from `QOU.Transcendental.Zeta.ContinuationBoundary` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ContinuationBoundary.lean`, which holds step 1.

Archimedean step: T1 continuation_of_mathlib
-/

namespace QOU.Transcendental.Zeta.ContinuationBoundary
open QOU.Transcendental.Zeta.HasseConvergence Filter Set

/-- The continuation, with every analytic input discharged. -/
theorem continuation_of_mathlib {s : ℂ} (hs : s ≠ 1) :
    HasSum (fun n : ℕ => (1 / 2 : ℂ) ^ (n + 1) * delta n s)
      ((1 - 2 ^ (1 - s)) * riemannZeta s) :=
  standardInputs.continuation hs

end QOU.Transcendental.Zeta.ContinuationBoundary
