import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.PathMono

/-!
# BoxIsotopy, step 3 of 16: `Path.append`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 Path.append
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

theorem Path.append {L L' : List (ℝ × ℝ → ℝ)} {p q r : ℝ × ℝ} (h : Path M L p q)
    (h' : Path M L' q r) : Path M (L ++ L') p r := by
  induction L generalizing p with
  | nil => rw [show p = q from h]; exact h'
  | cons a L ih => obtain ⟨s, h1, h2⟩ := h; exact ⟨s, h1, ih h2⟩

end MathlibExt.BoxIsotopy

end
