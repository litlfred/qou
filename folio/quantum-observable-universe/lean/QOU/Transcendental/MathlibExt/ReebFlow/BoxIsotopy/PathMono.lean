import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono

/-!
# BoxIsotopy, step 2 of 16: `Path.mono`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 Path.mono
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

theorem Path.mono {M M' : ℝ} (hM : M ≤ M') {L : List (ℝ × ℝ → ℝ)} {p q : ℝ × ℝ} (h : Path M L p q) :
    Path M' L p q := by
  induction L generalizing p with
  | nil => exact h
  | cons a L ih => obtain ⟨s, h1, h2⟩ := h; exact ⟨s, h1.mono hM, ih h2⟩

end MathlibExt.BoxIsotopy

end
