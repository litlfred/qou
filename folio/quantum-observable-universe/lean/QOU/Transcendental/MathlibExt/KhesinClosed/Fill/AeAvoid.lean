import QOU.Transcendental.MathlibExt.KhesinClosed.Fill.PiecewiseC1Bent

/-!
# Filling a loop by small cells: `ae_avoid`

One step towards `exists_cells`; see `Fill.lean`.

Archimedean step: T2 ae_avoid
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- Almost every edge from `p` to `q` avoids a curve that misses the end points. -/
lemma ae_avoid {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {c : ℝ → M}
    (hc : PiecewiseC1 I c 1) {p q : R3} (hp : ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm p)
    (hq : ∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm q) :
    ∀ᵐ m : R3, ∀ s, ∀ t ∈ Icc (0 : ℝ) 1, k.symm (bent p m q s) ≠ c t := by
  obtain ⟨C, hC, hCd⟩ := exists_countable_mdiff hc
  let S : Set ℝ := {t | t ∈ Icc (0 : ℝ) 1 ∧ c t ∈ k.source}
  have h1 : ∀ p : R3, volume {m | ∃ t ∈ S, ∃ l : ℝ, m = p + l • (k (c t) - p)} = 0 := fun p =>
    volume_cone p (γ := fun t => k (c t)) hC fun t ht => mdifferentiableAt_iff_differentiableAt.1
      ((hk.mdiff ht.1.2).comp t (hCd t ⟨ht.1.1, ht.2⟩))
  have key : ∀ (p m : R3), (∀ t ∈ Icc (0 : ℝ) 1, c t ≠ k.symm p) →
      m ∉ {m | ∃ t ∈ S, ∃ l : ℝ, m = p + l • (k (c t) - p)} → ∀ r : ℝ, ∀ t ∈ Icc (0 : ℝ) 1,
        k.symm (p + r • (m - p)) ≠ c t := fun p m hp hm r t ht h => by
    have h2 : c t ∈ k.source := by rw [← h]; exact hk.symm_mem _
    have h3 : k (c t) = p + r • (m - p) := by rw [← h, hk.right_inv]
    have hr : r ≠ 0 := by
      rintro rfl
      rw [zero_smul, add_zero] at h
      exact hp t ht h.symm
    exact hm ⟨t, ⟨ht, h2⟩, r⁻¹, by rw [h3, add_sub_cancel_left, inv_smul_smul₀ hr,
      add_sub_cancel]⟩
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 (h1 p), measure_eq_zero_iff_ae_notMem.1 (h1 q)]
    with m m1 m2 s t ht
  rcases le_total s (1 / 2) with hs | hs
  · rw [bent_of_le hs]; exact key p m hp m1 _ t ht
  · rw [bent_of_ge hs]; exact key q m hq m2 _ t ht

end MathlibExt.KhesinClosed
