import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.PathAppend

/-!
# BoxIsotopy, step 4 of 16: `Flows.symm`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 Flows.symm
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

theorem Flows.symm {h : ℝ × ℝ → ℝ} {p q : ℝ × ℝ} (H : Flows M h p q) :
    Flows M (fun x => -h x) q p := by
  obtain ⟨γ, h0, h1, h2⟩ := H
  refine ⟨fun t => γ (1 - t), by simpa using h1, by simpa using h0, fun t ht => ?_⟩
  obtain ⟨h3, h4⟩ := h2 (1 - t) ⟨by linarith [ht.2], by linarith [ht.1]⟩
  have := h3.scomp t ((hasDerivAt_id t).const_sub 1)
  refine ⟨?_, h4⟩
  rw [field_neg]
  simpa [Function.comp_def] using this

end MathlibExt.BoxIsotopy

end
