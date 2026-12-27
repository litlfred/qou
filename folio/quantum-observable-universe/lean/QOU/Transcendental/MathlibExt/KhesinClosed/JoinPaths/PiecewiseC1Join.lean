import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.ContMDiffOnAffine

/-!
# Paths that move every small set into one place: `piecewiseC1_join`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 piecewiseC1_join
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- Two piecewise `C¹` paths, one after the other. -/
lemma piecewiseC1_join {τ ρ : ℝ → M → M} {x : M} (h1 : PiecewiseC1 I (fun s => τ s x) 1)
    (h2 : PiecewiseC1 I (fun s => ρ s (τ 1 x)) 1) (h0 : ρ 0 (τ 1 x) = τ 1 x) :
    PiecewiseC1 I (fun s => joinPath τ ρ s x) 1 := by
  obtain ⟨S, hS⟩ := h1
  obtain ⟨T, hT⟩ := h2
  refine ⟨S.image (fun s => s / 2) ∪ T.image (fun s => (s + 1) / 2) ∪ {1 / 2},
    fun s t hs hst ht hd => ?_⟩
  rw [disjoint_left] at hd
  have hhalf : ¬ (s < 1 / 2 ∧ 1 / 2 < t) := fun h => hd (mem_Ioo.2 h) (by simp)
  rcases le_or_gt t (1 / 2) with h | h
  · have h3 : ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun s => τ (2 * s + 0) x) (Icc s t) := by
      refine contMDiffOn_affine (c := fun s => τ s x) two_pos
        (hS _ _ (by linarith) (by linarith) (by linarith) (disjoint_left.2 fun z hz hzS => ?_))
      refine hd (a := z / 2) ⟨by linarith [hz.1], by linarith [hz.2]⟩ ?_
      simp only [Finset.coe_union, Finset.coe_image, Finset.coe_singleton]
      exact Or.inl (Or.inl ⟨z, hzS, rfl⟩)
    refine h3.congr fun z hz => ?_
    rw [joinPath_left _ _ (hz.2.trans h), add_zero]
  · have hs2 : 1 / 2 ≤ s := by by_contra h3; exact hhalf ⟨not_le.1 h3, h⟩
    have h3 : ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun s => ρ (2 * s + (-1)) (τ 1 x)) (Icc s t) := by
      refine contMDiffOn_affine (c := fun s => ρ s (τ 1 x)) two_pos
        (hT _ _ (by linarith) (by linarith) (by linarith) (disjoint_left.2 fun z hz hzS => ?_))
      refine hd (a := (z + 1) / 2) ⟨by linarith [hz.1], by linarith [hz.2]⟩ ?_
      simp only [Finset.coe_union, Finset.coe_image, Finset.coe_singleton]
      exact Or.inl (Or.inr ⟨z, hzS, rfl⟩)
    refine h3.congr fun z hz => ?_
    rw [joinPath_right (hs2.trans hz.1) h0, sub_eq_add_neg]

end

end MathlibExt.KhesinClosed
