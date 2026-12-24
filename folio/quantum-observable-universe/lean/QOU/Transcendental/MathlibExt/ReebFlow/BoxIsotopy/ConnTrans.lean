import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.ConnRefl

/-!
# BoxIsotopy, step 7 of 16: `Conn.trans`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 Conn.trans
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

theorem Conn.trans {b b' b'' : ι → Box} (h : Conn b b') (h' : Conn b' b'') : Conn b b'' := by
  obtain ⟨M, L, hL, h⟩ := h
  obtain ⟨M', L', hL', h'⟩ := h'
  exact ⟨max M M', L ++ L', fun x hx => (List.mem_append.1 hx).elim (hL x) (hL' x),
    fun i s hs t ht => ((h i s hs t ht).mono (le_max_left _ _)).append
      ((h' i s hs t ht).mono (le_max_right _ _))⟩

end MathlibExt.BoxIsotopy

end
