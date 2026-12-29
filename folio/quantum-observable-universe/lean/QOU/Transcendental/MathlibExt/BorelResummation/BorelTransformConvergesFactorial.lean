import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformFactorialTendsto

/-!
# `BorelResummation`: `instBorelTransformConverges_factorial`

Split from `BorelTransformValueFactorial` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged. Lean v4.35 does not take this as an `instance`, because `hz`
cannot be found by instance search; it is a theorem, passed by name.

Archimedean step: T2 instBorelTransformConverges_factorial
-/

namespace Borel

open scoped Nat
open Filter

/-- The factorial series `Σ n! zⁿ` has a convergent Borel transform on the unit
    disc — a nonvacuous instance of the conditional class. -/
theorem instBorelTransformConverges_factorial {z : ℝ} (hz : |z| < 1) :
    BorelTransformConverges (fun k => (k ! : ℝ)) z where
  converges := ⟨(1 - z)⁻¹, borelTransform_factorial_tendsto hz⟩

end Borel
