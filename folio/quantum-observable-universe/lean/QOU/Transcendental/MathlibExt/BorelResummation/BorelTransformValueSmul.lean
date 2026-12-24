import QOU.Transcendental.MathlibExt.BorelResummation.BorelTransformValueAdd

/-!
# `BorelResummation`, step 5 of 11: `borelTransformValue_smul`

Split from `QOU.Transcendental.MathlibExt.BorelResummation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 borelTransformValue_smul
-/

namespace Borel

open scoped Nat
open Filter

/-- **The convergence class is closed under scalar multiplication.** -/
instance instBorelTransformConverges_smul (c : ℝ) (a : ℕ → ℝ) (z : ℝ)
    [ha : BorelTransformConverges a z] :
    BorelTransformConverges (fun k => c * a k) z where
  converges := by
    obtain ⟨L, hL⟩ := ha.converges
    exact ⟨c * L, by simpa only [partialBorel_smul] using hL.const_mul c⟩

/-- **The Borel-transform value is homogeneous** — the scalar leg of linearity. -/
theorem borelTransformValue_smul (c : ℝ) (a : ℕ → ℝ) (z : ℝ)
    [BorelTransformConverges a z] :
    borelTransformValue (fun k => c * a k) z = c * borelTransformValue a z := by
  refine tendsto_nhds_unique (borelTransform_tendsto _ z) ?_
  simpa only [partialBorel_smul] using (borelTransform_tendsto a z).const_mul c

end Borel
