import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums.ApartCellBdry

/-!
# The linking number is additive: `link_fill_right`

One step towards `link_fill_left`; see `LinkSums.lean`.

Archimedean step: T2 link_fill_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

section

variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
  (hμ : IsVolumeForm μ)
include hI hμ

/-- **Linking with a loop, by a filling of the loop.** -/
theorem link_fill_right {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) {ε : ℝ} {K : ℕ}
    {t : ℕ → ℝ} {ι : Type} [Fintype ι] {e : ι → Fin 4 → ℝ → M} (h : IsFill I b ε K t e)
    (hd : ∀ q i, Apart a (e q i)) {n : ℤ} (hn : Link μ a b n) {m : ι → ℤ}
    (hm : ∀ q, Link μ a (cellBdry e q) (m q)) : n = ∑ q, m q := by
  have hs : ∀ j, PiecewiseC1 I (cellCurves b e j) 1 := by
    rintro (_ | ⟨q, i | i⟩)
    · exact hb.piecewise
    · exact h.smooth q i
    · obtain ⟨j1, -⟩ := bdry_joints (h.ends q)
      fin_cases i
      · exact piecewiseC1_jn (h.smooth q 0) (h.smooth q 1) (h.ends q).h₁
      · exact piecewiseC1_rev (h.smooth q 2)
      · exact piecewiseC1_rev (h.smooth q 3)
      · exact piecewiseC1_jn (piecewiseC1_rev (h.smooth q 2)) (piecewiseC1_rev (h.smooth q 3)) j1
      · exact (h.isLoop q).piecewise
  have hap : ∀ j, Apart a (cellCurves b e j) := by
    rintro (_ | ⟨q, i | i⟩)
    · exact hn.1
    · exact hd q i
    · intro s hs t ht
      have h1 : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ∈ {x | a s ≠ x} := fun i t ht =>
        hd q i s hs t ht
      fin_cases i
      · exact jn_mem (h1 0) (h1 1) t ht
      · exact rev_mem (h1 2) t ht
      · exact rev_mem (h1 3) t ht
      · exact jn_mem (rev_mem (h1 2)) (rev_mem (h1 3)) t ht
      · exact bdry_mem (h1 0) (h1 1) (h1 2) (h1 3) t ht
  obtain ⟨N, hN, hNL⟩ := exists_crossFun hI hμ ha hs hap
  have h1 : N b = n := hNL (Sum.inl ()) hb n hn
  have h2 : ∀ q, N (e q 0) + N (e q 1) - N (e q 2) - N (e q 3) = m q := fun q => by
    obtain ⟨j1, j2⟩ := bdry_joints (h.ends q)
    have h3 := hNL (Sum.inr (q, Sum.inr 4)) (h.isLoop q) (m q) (hm q)
    have h4 := hN.join (Sum.inr (q, Sum.inr 0)) (Sum.inr (q, Sum.inr 3))
      (Sum.inr (q, Sum.inr 4)) j2 rfl
    have h5 := hN.join (Sum.inr (q, Sum.inl 0)) (Sum.inr (q, Sum.inl 1))
      (Sum.inr (q, Sum.inr 0)) (h.ends q).h₁ rfl
    have h6 := hN.join (Sum.inr (q, Sum.inr 1)) (Sum.inr (q, Sum.inr 2))
      (Sum.inr (q, Sum.inr 3)) j1 rfl
    have h7 := hN.reverse (Sum.inr (q, Sum.inl 2)) (Sum.inr (q, Sum.inr 1)) rfl
    have h8 := hN.reverse (Sum.inr (q, Sum.inl 3)) (Sum.inr (q, Sum.inr 2)) rfl
    change _ = N (e q 0) + N (e q 1) at h5
    change _ = -N (e q 2) at h7
    change _ = -N (e q 3) at h8
    linarith
  have h3 := h.sum N hN.const (hN.pieces (Sum.inl ()) K t h.t0 h.tK h.mem h.lt fun j hj => by
    obtain ⟨q, hq⟩ := h.pieces j hj
    exact ⟨Sum.inr (q, Sum.inl 0), hq⟩)
  rw [h1] at h3
  simp only [h2] at h3
  exact_mod_cast h3

end

end MathlibExt.KhesinClosed
