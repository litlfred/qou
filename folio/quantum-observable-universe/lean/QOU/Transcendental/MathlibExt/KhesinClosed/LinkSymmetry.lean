import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry.LinkSmallSymm

/-!
# The linking number is symmetric

`Link μ a b n` implies `Link μ b a n` (`Link.symm`). Both loops are filled by small cells. The
linking number of two small loops is symmetric: near loops lie in one chart, where it is Gauss's
integral, and distant loops have the linking number `0` (`link_small_symm`).

Archimedean step: T2 Link.symm number as an intersection number and as Gauss's integral
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [CompactSpace M] [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {μ : ThreeForm I M} (hμ : IsVolumeForm μ)
include hI hμ

/-- **The linking number is symmetric.** -/
theorem Link.symm [SimplyConnectedSpace M] {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) {n : ℤ}
    (hn : Link μ a b n) : Link μ b a n := by
  obtain ⟨ε, hε, hch, hsmall⟩ := link_small_symm hI hμ
  obtain ⟨n', hn'⟩ := exists_link hI hμ hb ha hn.1.symm
  -- the cells of `b` avoid `a`, and the cells of `a` avoid `b` and the cells of `b`
  obtain ⟨ι, _, K, t, e, he, hea⟩ := exists_cells (J := Unit) (c := fun _ => a) hI
    (fun _ => ha.piecewise) hb (fun _ => hn.1.symm) hε
  obtain ⟨ι', _, K', t', e', he', hea'⟩ := exists_cells (J := Unit ⊕ ι × Fin 4)
    (c := Sum.elim (fun _ => b) fun p => e p.1 p.2) hI (by
      rintro (_ | ⟨q, i⟩)
      · exact hb.piecewise
      · exact he.smooth q i) ha (by
      rintro (_ | ⟨q, i⟩)
      · exact hn.1
      · exact (hea q i ()).symm) hε
  have hpb : ∀ p i, Apart (e' p i) b := fun p i => hea' p i (Sum.inl ())
  have hpq : ∀ p i q j, Apart (e' p i) (e q j) := fun p i q j => hea' p i (Sum.inr (q, j))
  have hbox : ∀ {κ : Type} [Fintype κ] {c : ℝ → M} {K : ℕ} {t : ℕ → ℝ} {f : κ → Fin 4 → ℝ → M},
      IsFill I c ε K t f → ∀ q, ∃ x, ∀ s ∈ Icc (0 : ℝ) 1, cellBdry f q s ∈ Metric.ball x ε :=
    fun {κ _ c K t f} h q => by
      obtain ⟨x, hx⟩ := h.small q
      exact ⟨x, bdry_mem (hx 0) (hx 1) (hx 2) (hx 3)⟩
  have hex : ∀ {c d : ℝ → M}, IsLoop I c → IsLoop I d → Apart c d → ∃ n, Link μ c d n :=
    fun hc hd h => exists_link hI hμ hc hd h
  have hqa : ∀ q, Apart a (cellBdry e q) := fun q => apart_cellBdry fun i => (hea q i ()).symm
  have hpb' : ∀ p, Apart b (cellBdry e' p) := fun p => apart_cellBdry fun i => (hpb p i).symm
  have hpq' : ∀ p q, Apart (cellBdry e' p) (cellBdry e q) := fun p q =>
    apart_cellBdry fun j => (apart_cellBdry fun i => (hpq p i q j).symm).symm
  choose m hm using fun q => hex ha (he.isLoop q) (hqa q)
  choose m' hm' using fun p => hex hb (he'.isLoop p) (hpb' p)
  choose l hl using fun p q => hex (he'.isLoop p) (he.isLoop q) (hpq' p q)
  choose l' hl' using fun p q => hex (he.isLoop q) (he'.isLoop p) (hpq' p q).symm
  have h1 : n = ∑ q, m q := link_fill_right hI hμ ha hb he (fun q i => (hea q i ()).symm) hn hm
  have h2 : n' = ∑ p, m' p := link_fill_right hI hμ hb ha he' (fun p i => (hpb p i).symm) hn' hm'
  have h3 : ∀ q, m q = ∑ p, l p q := fun q => by
    obtain ⟨x, hx⟩ := hbox he q
    obtain ⟨k, hk, hkx⟩ := hch x
    exact link_fill_left hμ hk ha (he.isLoop q) (fun t ht => hkx (hx t ht)) he'
      (fun p i => (apart_cellBdry fun j => hpq p i q j)) (hm q) fun p => hl p q
  have h4 : ∀ p, m' p = ∑ q, l' p q := fun p => by
    obtain ⟨x, hx⟩ := hbox he' p
    obtain ⟨k, hk, hkx⟩ := hch x
    exact link_fill_left hμ hk hb (he'.isLoop p) (fun t ht => hkx (hx t ht)) he
      (fun q j => (apart_cellBdry fun i => (hpq p i q j).symm)) (hm' p) fun q => hl' p q
  have h5 : ∀ p q, l p q = l' p q := fun p q =>
    hsmall _ _ (he'.isLoop p) (he.isLoop q) (hbox he' p) (hbox he q) _ _ (hl p q) (hl' p q)
  have h6 : n = n' := by
    rw [h1, h2]
    simp only [h3, h4, h5]
    exact Finset.sum_comm
  rw [h6]; exact hn'

end MathlibExt.KhesinClosed
