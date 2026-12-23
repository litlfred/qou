import QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.IsCompactSet

/-!
# BoxIsotopy, step 11 of 16: `conn_update`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.BoxIsotopy.FlowsMono`.

Archimedean step: T3 conn_update
-/

open Set Topology

open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

variable {M : ℝ}

variable {ι : Type*}

/-- **Moving one box.** The box `i` flows inside the box `C`, and the other boxes do not meet `C`. -/
theorem conn_update [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 ≤ (b i).w ∧ 0 ≤ (b i).h) (i : ι)
    (c C : Box) (hd : ∀ j ≠ i, Disjoint C.set (b j).set) {g : ℝ × ℝ → ℝ} (hg : ContDiff ℝ ∞ g)
    (H : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, ∃ γ : ℝ → ℝ × ℝ, γ 0 = (b i).pt s t ∧
      γ 1 = c.pt s t ∧ ∀ r ∈ Icc (0 : ℝ) 1, HasDerivAt γ (field g (γ r)) r ∧ γ r ∈ C.set) :
    Conn b (Function.update b i c) := by
  have hF : IsClosed (⋃ j : {j // j ≠ i}, (b j).set) :=
    isClosed_iUnion_of_finite fun j => (isCompact_set _).isClosed
  obtain ⟨h, hh, h1, h2⟩ := exists_cutoff (isCompact_set C) hF
    (disjoint_iUnion_right.2 fun j => hd j j.2) hg
  obtain ⟨M, hM⟩ := ((isCompact_set C).union (isCompact_iUnion fun j => isCompact_set (b j))).isBounded
    |>.exists_norm_le
  refine ⟨M, [h], by simpa using hh, fun j s hs t ht => ⟨_, ?_, rfl⟩⟩
  by_cases hj : j = i
  · subst hj
    obtain ⟨γ, h0, h1', h3⟩ := H s hs t ht
    exact ⟨γ, h0, by simpa using h1', fun r hr =>
      ⟨by rw [h1 _ (h3 r hr).2]; exact (h3 r hr).1, hM _ (Or.inl (h3 r hr).2)⟩⟩
  · refine ⟨fun _ => (b j).pt s t, rfl, by simp [Function.update_of_ne hj], fun r _ => ?_⟩
    have hp := Box.pt_mem (hb j).1 (hb j).2 hs ht
    rw [h2 _ (mem_iUnion.2 ⟨⟨j, hj⟩, hp⟩)]
    exact ⟨hasDerivAt_const _ _, hM _ (Or.inr (mem_iUnion.2 ⟨j, hp⟩))⟩

end MathlibExt.BoxIsotopy

end
