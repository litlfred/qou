import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformFactorialTendsto

/-!
# `BorelResummation`, step 3 of 11: `borelTransformValue_factorial`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 borelTransformValue_factorial
-/

namespace Borel

open scoped Nat
open Filter

/-- The factorial series `Σ n! zⁿ` has a convergent Borel transform on the unit
    disc — a nonvacuous instance of the conditional class. -/
instance instBorelTransformConverges_factorial {z : ℝ} (hz : |z| < 1) :
    BorelTransformConverges (fun k => (k ! : ℝ)) z where
  converges := ⟨(1 - z)⁻¹, borelTransform_factorial_tendsto hz⟩

/-- The Borel-transform value of the factorial series is `(1 − z)⁻¹` on the
    unit disc, confirming `borelTransformValue` computes the geometric sum. -/
theorem borelTransformValue_factorial {z : ℝ} (hz : |z| < 1) :
    @borelTransformValue (fun k => (k ! : ℝ)) z (instBorelTransformConverges_factorial hz)
      = (1 - z)⁻¹ :=
  tendsto_nhds_unique
    (@borelTransform_tendsto _ z (instBorelTransformConverges_factorial hz))
    (borelTransform_factorial_tendsto hz)

end Borel
