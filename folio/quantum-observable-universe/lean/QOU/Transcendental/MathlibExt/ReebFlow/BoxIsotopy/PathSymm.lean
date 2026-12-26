import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsSymm

/-!
# BoxIsotopy, step 5 of 16: `Path.symm`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 Path.symm
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

theorem Path.symm {L : List (ℝ × ℝ → ℝ)} {p q : ℝ × ℝ} (h : Path M L p q) :
    Path M (L.map fun h x => -h x).reverse q p := by
  induction L generalizing p with
  | nil => exact (show p = q from h).symm
  | cons a L ih =>
    obtain ⟨s, h1, h2⟩ := h
    rw [List.map_cons, List.reverse_cons]
    exact (ih h2).append ⟨p, h1.symm, rfl⟩

end MathlibExt.BoxIsotopy

end
