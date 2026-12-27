import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums

/-!
# The linking number is symmetric

`Link μ a b n` implies `Link μ b a n` (`Link.symm`). Both loops are filled by small cells. The
linking number of two small loops is symmetric: near loops lie in one chart, where it is Gauss's
integral, and distant loops have the linking number `0` (`link_small_symm`).

Archimedean step: T2 linking number as an intersection number and as Gauss's integral
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

/-- Gauss's integral is symmetric. -/
lemma gaussInt_symm (a b : ℝ) (γ η : ℝ → R3) : gaussInt a b γ η = gaussInt b a η γ := by
  rw [gaussInt, gaussInt]
  have h1 : MeasurePreserving (Prod.swap : ℝ × ℝ → ℝ × ℝ) := Measure.measurePreserving_swap
  have h2 := h1.setIntegral_preimage_emb (MeasurableEquiv.prodComm.measurableEmbedding)
    (fun p => gauss (γ p.1) (η p.2) (deriv γ p.1) (deriv η p.2)) (Ioc 0 a ×ˢ Ioc 0 b)
  rw [← h2, preimage_swap_prod]
  refine setIntegral_congr_fun (measurableSet_Ioc.prod measurableSet_Ioc) fun p _ => ?_
  exact gauss_symm _ _ _ _

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- Loops in one chart. -/
lemma Link.symm_chart {μ : ThreeForm I M} {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {σ : SignType} (hσ0 : σ ≠ 0) (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ)
    {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hak : ∀ t ∈ Icc (0 : ℝ) 1, a t ∈ k.source)
    (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source) {n n' : ℤ} (hn : Link μ a b n)
    (hn' : Link μ b a n') : n = n' := by
  obtain ⟨cb, h1⟩ := hn.eq_windingNo hk hσ0 hσ hb hbk
  obtain ⟨ca, h2⟩ := hn'.eq_windingNo hk hσ0 hσ ha hak
  have hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, k (a s) ≠ k (b t) := fun s hs t ht h =>
    hn.1 s hs t ht (k.injOn (hak s hs) (hbk t ht) h)
  rw [windingNo_eq_gaussInt ca cb hd hk.target fun s hs => (k.left_inv (hak s hs)).symm] at h1
  rw [windingNo_eq_gaussInt cb ca (fun s hs t ht => (hd t ht s hs).symm) hk.target
    fun s hs => (k.left_inv (hbk s hs)).symm, gaussInt_symm, ← h1] at h2
  exact_mod_cast h2.symm

/-- A loop in a chart whose domain does not meet the other loop. -/
lemma Link.eq_zero_of_far {μ : ThreeForm I M} {k k' : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) (hk' : SmoothChart I k')
    {σ : SignType} (hσ0 : σ ≠ 0) (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ)
    {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source)
    (hak : ∀ t ∈ Icc (0 : ℝ) 1, a t ∈ k'.source) (hbk' : ∀ t ∈ Icc (0 : ℝ) 1, b t ∉ k'.source)
    {n : ℤ} (hn : Link μ a b n) : n = 0 := by
  obtain ⟨cb, h1⟩ := hn.eq_windingNo hk hσ0 hσ hb hbk
  have hac := continuousOn_of_piecewise ha.piecewise
  let F : ℝ → ℝ → M := fun τ s => k'.symm ((1 - τ) • k' (a s))
  have h2 : windingNo k 1 (fun t => k (b t)) (F 0) 1 = windingNo k 1 (fun t => k (b t)) (F 1)
      1 := by
    refine windingNo_deform hk.target cb zero_le_one ?_ (fun τ _ => ?_) fun τ _ s _ t ht => ?_
    · refine hk'.smooth_symm.continuous.comp_continuousOn ?_
      exact ((continuous_const.sub continuous_fst).continuousOn).smul
        ((k'.continuousOn.comp hac hak).comp continuousOn_snd fun p hp => hp.2)
    · simp only [F, ha.closed]
    · rw [k.left_inv (hbk t ht)]
      exact fun h => hbk' t ht (h ▸ hk'.symm_mem _)
  have h3 : F 1 = fun _ => k'.symm 0 := funext fun s => by simp only [F, sub_self, zero_smul]
  rw [h3, windingNo_const_curve] at h2
  have h4 : windingNo k 1 (fun t => k (b t)) (F 0) 1 = windingNo k 1 (fun t => k (b t)) a 1 :=
    windingNo_congr hk.target cb hac (fun s hs t ht => by
      rw [k.left_inv (hbk t ht)]; exact hn.1 s hs t ht) fun s hs => by
        simp only [F, sub_zero, one_smul, k'.left_inv (hak s hs)]
  rw [← h4, h2, mul_zero] at h1
  exact_mod_cast h1

variable [CompactSpace M] [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  {μ : ThreeForm I M} (hμ : IsVolumeForm μ)

include hI hμ

/-- **Small loops**: the linking number is symmetric. -/
theorem link_small_symm : ∃ ε : ℝ, 0 < ε ∧ (∀ x : M, ∃ k : OpenPartialHomeomorph M R3,
    SmoothChart I k ∧ Metric.ball x ε ⊆ k.source) ∧ ∀ a b : ℝ → M, IsLoop I a → IsLoop I b →
      (∃ x, ∀ t ∈ Icc (0 : ℝ) 1, dist (a t) x < ε) → (∃ x, ∀ t ∈ Icc (0 : ℝ) 1, dist (b t) x < ε) →
        ∀ n n', Link μ a b n → Link μ b a n' → n = n' := by
  obtain ⟨δ, hδ, hch⟩ := exists_chart_radius (I := I) (M := M) hI one_pos
  obtain ⟨δ', hδ', hch'⟩ := exists_chart_radius (I := I) (M := M) hI (show 0 < δ / 4 by linarith)
  let ε := min δ' (δ / 4)
  have h0 : 0 < ε := lt_min hδ' (by linarith)
  have e1 : ε ≤ δ' := min_le_left _ _
  have e2 : ε ≤ δ / 4 := min_le_right _ _
  refine ⟨ε, h0, fun x => ?_, ?_⟩
  · obtain ⟨k, hk, h1, -⟩ := hch' x
    exact ⟨k, hk, (Metric.ball_subset_ball e1).trans h1⟩
  rintro a b ha hb ⟨x, hx⟩ ⟨y, hy⟩ n n' hn hn'
  rcases lt_or_ge (dist y x) (δ / 2) with h1 | h1
  · obtain ⟨k, hk, h2, -⟩ := hch x
    obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
    refine hn.symm_chart hk hσ0 hσ ha hb (fun t ht => h2 ?_) (fun t ht => h2 ?_) hn'
    · rw [Metric.mem_ball]; linarith [hx t ht]
    · rw [Metric.mem_ball]; linarith [hy t ht, dist_triangle (b t) y x]
  · have key : ∀ (a b : ℝ → M) (x y : M), IsLoop I a → IsLoop I b →
        (∀ t ∈ Icc (0 : ℝ) 1, dist (a t) x < ε) → (∀ t ∈ Icc (0 : ℝ) 1, dist (b t) y < ε) →
          δ / 2 ≤ dist y x → ∀ n, Link μ a b n → n = 0 := fun a b x y ha hb hx hy h1 n hn => by
      obtain ⟨k, hk, h2, -⟩ := hch' y
      obtain ⟨k', hk', h3, h4⟩ := hch' x
      obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
      refine hn.eq_zero_of_far hk hk' hσ0 hσ ha hb (fun t ht => h2 ((hy t ht).trans_le e1))
        (fun t ht => h3 ((hx t ht).trans_le e1)) fun t ht h => ?_
      have h5 := h4 h
      rw [Metric.mem_ball] at h5
      have h6 := hy t ht
      rw [dist_comm] at h6
      linarith [dist_triangle y (b t) x]
    rw [key a b x y ha hb hx hy h1 n hn, key b a y x hb ha hy hx (by rwa [dist_comm]) n' hn']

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
