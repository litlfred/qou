import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformValueFactorial

/-!
# `BorelResummation`, step 4 of 11: `borelTransformValue_add`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 borelTransformValue_add
-/

namespace Borel

open scoped Nat
open Filter

/-- **The convergence class is closed under addition.** If the Borel transforms
    of `a` and `b` both converge at `z`, so does the transform of `a + b`. -/
instance instBorelTransformConverges_add (a b : ℕ → ℝ) (z : ℝ)
    [ha : BorelTransformConverges a z] [hb : BorelTransformConverges b z] :
    BorelTransformConverges (fun k => a k + b k) z where
  converges := by
    obtain ⟨La, hLa⟩ := ha.converges
    obtain ⟨Lb, hLb⟩ := hb.converges
    exact ⟨La + Lb, by simpa only [partialBorel_add] using hLa.add hLb⟩

/-- **The Borel-transform value is additive** — linearity at the limit level. -/
theorem borelTransformValue_add (a b : ℕ → ℝ) (z : ℝ)
    [BorelTransformConverges a z] [BorelTransformConverges b z] :
    borelTransformValue (fun k => a k + b k) z
      = borelTransformValue a z + borelTransformValue b z := by
  refine tendsto_nhds_unique (borelTransform_tendsto _ z) ?_
  simpa only [partialBorel_add] using
    (borelTransform_tendsto a z).add (borelTransform_tendsto b z)

end Borel
