import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLoops.SwingAtLeLine

/-!
# Random curves that are spread out over the manifold: `equi_jn`

One step towards `Scatter.mean_dbl`; see `RandomLoops.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section equi

variable {M : Type*} [MetricSpace M] {J : Type*} {a b : J → ℝ → M}

/-- Joined curves are uniformly continuous with one modulus. -/
lemma equi_jn (ha : ∀ ε > 0, ∃ δ > 0, ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (a p s) (a p t) < ε)
    (hb : ∀ ε > 0, ∃ δ > 0, ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (b p s) (b p t) < ε) (h : ∀ p, a p 1 = b p 0) :
    ∀ ε > 0, ∃ δ > 0, ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
      dist (jn (a p) (b p) s) (jn (a p) (b p) t) < ε := by
  intro ε hε
  obtain ⟨δ, hδ, h1⟩ := ha (ε / 2) (by linarith)
  obtain ⟨δ', hδ', h2⟩ := hb (ε / 2) (by linarith)
  have hle : ∀ p, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, s ≤ t →
      dist s t < min δ δ' / 2 →
      dist (jn (a p) (b p) s) (jn (a p) (b p) t) < ε := by
    intro p s hs t ht hst hd
    rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)] at hd
    have d1 : 2 * (t - s) < δ := by linarith [min_le_left δ δ']
    have d2 : 2 * (t - s) < δ' := by linarith [min_le_right δ δ']
    have k1 : ∀ s t, s ∈ Icc (0 : ℝ) (1 / 2) → t ∈ Icc (0 : ℝ) (1 / 2) → s ≤ t →
        2 * (t - s) < δ → dist (a p (2 * s)) (a p (2 * t)) < ε / 2 := fun s t hs ht hst hd =>
      h1 p _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
        (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
    have k2 : ∀ s t, s ∈ Icc (1 / 2 : ℝ) 1 → t ∈ Icc (1 / 2 : ℝ) 1 → s ≤ t →
        2 * (t - s) < δ' → dist (b p (2 * s - 1)) (b p (2 * t - 1)) < ε / 2 :=
      fun s t hs ht hst hd =>
      h2 p _ ⟨by linarith [hs.1], by linarith [hs.2]⟩ _ ⟨by linarith [ht.1], by linarith [ht.2]⟩
        (by rw [Real.dist_eq, abs_sub_comm, abs_of_nonneg (by linarith)]; linarith)
    rcases le_total t (1 / 2) with h3 | h3
    · rw [jn_left _ _ (hst.trans h3), jn_left _ _ h3]
      linarith [k1 s t ⟨hs.1, hst.trans h3⟩ ⟨ht.1, h3⟩ hst d1]
    rcases le_total s (1 / 2) with h4 | h4
    · rw [jn_left _ _ h4, jn_right (h p) h3]
      have e1 := k1 s (1 / 2) ⟨hs.1, h4⟩ ⟨by norm_num, le_rfl⟩ h4 (by linarith)
      have e2 := k2 (1 / 2) t ⟨le_rfl, by norm_num⟩ ⟨h3, ht.2⟩ h3 (by linarith)
      have e3 : a p (2 * (1 / 2)) = b p (2 * (1 / 2) - 1) := by
        rw [show (2 : ℝ) * (1 / 2) = 1 by norm_num, sub_self]; exact h p
      rw [← e3] at e2
      linarith [dist_triangle (a p (2 * s)) (a p (2 * (1 / 2))) (b p (2 * t - 1))]
    · rw [jn_right (h p) h4, jn_right (h p) h3]
      linarith [k2 s t ⟨h4, hs.2⟩ ⟨h3, ht.2⟩ hst d2]
  refine ⟨min δ δ' / 2, by have := lt_min hδ hδ'; linarith, fun p s hs t ht hd => ?_⟩
  rcases le_total s t with h3 | h3
  · exact hle p s hs t ht h3 hd
  · rw [dist_comm]; exact hle p t ht s hs h3 (by rwa [dist_comm])

end equi

end

end MathlibExt.KhesinClosed
