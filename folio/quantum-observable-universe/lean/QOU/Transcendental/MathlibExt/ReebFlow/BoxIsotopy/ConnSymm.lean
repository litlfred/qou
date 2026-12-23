import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnTrans

/-!
# BoxIsotopy, step 8 of 16: `Conn.symm`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 Conn.symm
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

theorem Conn.symm {b b' : ι → Box} (h : Conn b b') : Conn b' b := by
  obtain ⟨M, L, hL, h⟩ := h
  refine ⟨M, _, fun x hx => ?_, fun i s hs t ht => (h i s hs t ht).symm⟩
  simp only [List.mem_reverse, List.mem_map] at hx
  obtain ⟨g, hg, rfl⟩ := hx
  exact ⟨(hL g hg).1.neg, by simpa [Function.comp_def] using (hL g hg).2.comp_left (g := fun x : ℝ => -x) neg_zero⟩

end MathlibExt.BoxIsotopy

end
