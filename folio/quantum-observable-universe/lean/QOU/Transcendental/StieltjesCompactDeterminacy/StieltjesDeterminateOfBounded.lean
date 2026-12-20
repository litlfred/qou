import QOU.Transcendental.StieltjesCompactDeterminacy.StieltjesDeterminateOfMomentBound
import QOU.Transcendental.FrechetShohat
import Mathlib.Topology.ContinuousMap.Weierstrass
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# `StieltjesCompactDeterminacy`, step 8 of 10: `stieltjesDeterminate_of_bounded`

Split from `QOU.Transcendental.StieltjesCompactDeterminacy` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 stieltjesDeterminate_of_bounded
-/

namespace QOU.MathlibExt.StieltjesCompactDeterminacy
open MeasureTheory Filter Topology Set
open QOU.MathlibExt.FrechetShohat

/-- The special case `M k ≤ R ^ k`. -/
theorem stieltjesDeterminate_of_bounded {M : ℕ → ℝ} {R : ℝ} (hR : 0 ≤ R)
    (hM : ∀ k, M k ≤ R ^ k) : StieltjesDeterminate M :=
  stieltjesDeterminate_of_moment_bound (C := 1) hR (fun k => by simpa using hM k)
end QOU.MathlibExt.StieltjesCompactDeterminacy
