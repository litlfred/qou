import QOU.Transcendental.MathlibExt.KhesinClosed.Fill

/-!
# The linking number is additive

For a loop `a` and finitely many curves off `a` there is a number `N c` for each curve `c`, additive
for joined curves, with the opposite sign for the reversed curve, which is the linking number with
`a` for loops (`exists_crossFun`). So the linking number of `a` and `b` is the sum of those of `a`
and the cells of a filling of `b` (`link_fill_right`). If `b` lies in a chart, the same holds for a
filling of `a` (`link_fill_left`).

Archimedean step: T2 linking number as an intersection number and as a winding number
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

/-- A number for every curve of the family `c`, additive over edges. -/
structure IsEdgeSum {J : Type*} (c : J → ℝ → M) (N : (ℝ → M) → ℝ) : Prop where
  const : ∀ P, N (fun _ => P) = 0
  join : ∀ i j l, c i 1 = c j 0 → c l = jn (c i) (c j) → N (c l) = N (c i) + N (c j)
  reverse : ∀ i j, c j = rev 1 (c i) → N (c j) = -N (c i)
  pieces : ∀ i (K : ℕ) (t : ℕ → ℝ), t 0 = 0 → t K = 1 → (∀ j, t j ∈ Icc (0 : ℝ) 1) →
    (∀ j < K, t j < t (j + 1)) → (∀ j < K, ∃ l, c l = piece (c i) (t j) (t (j + 1))) →
      N (c i) = ∑ j ∈ Finset.range K, N (piece (c i) (t j) (t (j + 1)))

section

variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
  (hμ : IsVolumeForm μ)

include hI hμ

/-- **The number of crossings with one disc.** -/
theorem exists_crossFun {a : ℝ → M} (ha : IsLoop I a) {J : Type*} [Finite J] {c : J → ℝ → M}
    (hc : ∀ j, PiecewiseC1 I (c j) 1) (hd : ∀ j, Apart a (c j)) :
    ∃ N : (ℝ → M) → ℝ, IsEdgeSum c N ∧ ∀ j, IsLoop I (c j) → ∀ n, Link μ a (c j) n →
      N (c j) = n := by
  obtain ⟨G, hG, hs, hX⟩ := exists_link_disc hI hμ ha hc hd
  have hex : ∀ e : ℝ → M, ∃ x : ℝ, (∀ X, MCross μ G e 1 X → x = mSum μ G e X) ∧
      ((∃ P, e = fun _ => P) → x = 0) := fun e => by
    by_cases h : ∃ X, MCross μ G e 1 X
    · obtain ⟨X, h⟩ := h
      refine ⟨mSum μ G e X, fun X' h' => by rw [h.unique h'], ?_⟩
      rintro ⟨P, rfl⟩
      have h1 : X = ∅ := h.unique (mcross_const μ (h.ends (Or.inl rfl)))
      rw [h1, mSum, Finset.sum_empty, Int.cast_zero]
    · exact ⟨0, fun X h' => absurd ⟨X, h'⟩ h, fun _ => rfl⟩
  choose N hN hN0 using hex
  choose X hX using hX
  have hval : ∀ j, N (c j) = mSum μ G (c j) (X j) := fun j => hN _ _ (hX j)
  refine ⟨N, ⟨fun P => hN0 _ ⟨P, rfl⟩, fun i j l h1 h2 => ?_, fun i j h => ?_,
    fun i K t t0 tK ht hlt hp => ?_⟩, fun j hj n hn => ?_⟩
  · have h3 := hX l
    rw [hval i, hval j, h2, hN _ _ (h2 ▸ h3), mSum_jn h1 (hX i) (hX j) (h2 ▸ h3), Int.cast_add]
  · have h3 := hX j
    rw [hval i, h, hN _ _ (h ▸ h3), mSum_rev (hX i) (h ▸ h3), Int.cast_neg]
  · have hpc : ∀ j < K, ∃ Y, MCross μ G (piece (c i) (t j) (t (j + 1))) 1 Y := fun j hj => by
      obtain ⟨l, hl⟩ := hp j hj
      exact ⟨X l, hl ▸ hX l⟩
    have hoff : ∀ j ≤ K, c i (t j) ∉ G '' Metric.closedBall 0 1 := fun j hj => by
      rcases Nat.eq_zero_or_pos j with rfl | hj0
      · rw [t0]; exact (hX i).ends (Or.inl rfl)
      · obtain ⟨Y, hY⟩ := hpc (j - 1) (by omega)
        have h1 := hY.ends (Or.inr rfl)
        rwa [piece_one, Nat.sub_add_cancel hj0] at h1
    have hXt : ∀ p ∈ X i, ∀ j ≤ K, p.2 ≠ t j := fun p hp j hj h => by
      have h1 := (hX i).inner p hp
      have h2 := ((hX i).mem p.1 (Metric.ball_subset_closedBall h1.1) p.2
        (Ioo_subset_Icc_self h1.2)).2 hp
      rw [h] at h2
      exact hoff j hj ⟨p.1, Metric.ball_subset_closedBall h1.1, h2⟩
    rw [hval i, mSum_pieces (hX i) t0 tK hlt hXt, Int.cast_sum]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hj' := Finset.mem_range.1 hj
    obtain ⟨Y, hY, sY⟩ := (hX i).piece (ht j).1 (hlt j hj') (ht (j + 1)).2
      (fun p hp => hXt p hp j hj'.le) fun p hp => hXt p hp (j + 1) hj'
    rw [hN _ _ hY, sY]
  · rw [hval j, Link.unique hI hμ hj hn ⟨hd j, G, X j, hG, hs, hX j, rfl⟩]

/-- The curves that are needed to add up over the cells of a filling. -/
noncomputable def cellCurves {ι : Type} (b : ℝ → M) (e : ι → Fin 4 → ℝ → M) :
    Unit ⊕ ι × (Fin 4 ⊕ Fin 5) → ℝ → M
  | Sum.inl _ => b
  | Sum.inr (q, Sum.inl i) => e q i
  | Sum.inr (q, Sum.inr i) => ![jn (e q 0) (e q 1), rev 1 (e q 2), rev 1 (e q 3),
      jn (rev 1 (e q 2)) (rev 1 (e q 3)), bdry (e q 0) (e q 1) (e q 2) (e q 3)] i

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [SimplyConnectedSpace M] hI hμ in
/-- The boundary of the cell `q`. -/
noncomputable def cellBdry {ι : Type} (e : ι → Fin 4 → ℝ → M) (q : ι) : ℝ → M :=
  bdry (e q 0) (e q 1) (e q 2) (e q 3)

omit hI hμ [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] in
lemma IsFill.isLoop {b : ℝ → M} {ε : ℝ} {K : ℕ} {t : ℕ → ℝ} {ι : Type} [Fintype ι]
    {e : ι → Fin 4 → ℝ → M} (h : IsFill I b ε K t e) (q : ι) : IsLoop I (cellBdry e q) :=
  isLoop_bdry (h.ends q) (h.smooth q 0) (h.smooth q 1) (h.smooth q 2) (h.smooth q 3)

omit [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [SimplyConnectedSpace M]
  hI hμ in
lemma apart_cellBdry {ι : Type} {e : ι → Fin 4 → ℝ → M} {q : ι} {a : ℝ → M}
    (h : ∀ i, Apart a (e q i)) : Apart a (cellBdry e q) := fun s hs t ht => by
  have h1 : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e q i t ∈ {x | a s ≠ x} := fun i t ht => h i s hs t ht
  exact bdry_mem (h1 0) (h1 1) (h1 2) (h1 3) t ht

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

omit [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] hI hμ in
/-- **The linking number with a loop in a chart is a winding number.** -/
theorem Link.eq_windingNo {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {σ : SignType}
    (hσ0 : σ ≠ 0) (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ) {a b : ℝ → M}
    (hb : IsLoop I b) (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source) {n : ℤ} (hn : Link μ a b n) :
    ClosedCurve 1 (fun t => k (b t)) ∧
      (n : ℝ) = ((σ : ℤ) : ℝ) * windingNo k 1 (fun t => k (b t)) a 1 := by
  have hreg : Reg 1 fun t => k (b t) := by
    have h1 := preg_of_piecewise hb.piecewise 0 1 le_rfl one_pos le_rfl
    have h2 : piece b 0 1 = b := funext fun s => by simp [piece]
    rw [h2] at h1
    exact h1 k hk hbk
  have hcl := hreg.closedCurve zero_le_one (congrArg k hb.closed)
  obtain ⟨hd, G, X, hG, hs, hX, rfl⟩ := hn
  refine ⟨hcl, ?_⟩
  obtain ⟨c1, c2⟩ := hX.chart hk hσ0 hσ (fun w hw => hG.mdiff hw) hbk
  have hC : ContDiffOn ℝ 1 (fun z => k (G z)) (Metric.ball 0 1 ∩ G ⁻¹' k.source) :=
    contMDiffOn_iff_contDiffOn.1
      (hk.smooth.comp (hG.smooth.mono inter_subset_left) fun z hz => hz.2)
  have key := windingNo_eq_crossings hk.target hcl hG.cont hC c1
  have hcont : ContinuousOn (fun s => G (ring 0 1 s)) (Icc 0 1) :=
    hG.cont.comp ((continuous_ring 0).comp (continuous_const.prodMk continuous_id)).continuousOn
      fun s _ => by
        have h1 := norm_ring_sub (z := 0) zero_le_one s
        rw [sub_zero] at h1
        exact mem_closedBall_zero_iff.2 h1.le
  have h1 : windingNo k 1 (fun t => k (b t)) a 1 =
      windingNo k 1 (fun t => k (b t)) (fun s => G (ring 0 1 s)) 1 :=
    windingNo_congr hk.target hcl hcont (fun s hs' t ht => by
      rw [hs s hs', k.left_inv (hbk t ht)]; exact hd s hs' t ht) fun s hs' => (hs s hs').symm
  change _ = ((crossSum k G (fun t => k (b t)) X : ℤ) : ℝ) at key
  rw [h1, key, c2, ← Int.cast_mul, ← mul_assoc]
  have h2 : (σ : ℤ) * σ = 1 := by revert hσ0; cases σ <;> decide
  rw [h2, one_mul]

omit [CompactSpace M] [SimplyConnectedSpace M] hI in
/-- **Linking with a loop in a chart, by a filling of the other loop.** -/
theorem link_fill_left {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {a b : ℝ → M}
    (ha : IsLoop I a) (hb : IsLoop I b) (hbk : ∀ t ∈ Icc (0 : ℝ) 1, b t ∈ k.source) {ε : ℝ} {K : ℕ}
    {t : ℕ → ℝ} {ι : Type} [Fintype ι] {e : ι → Fin 4 → ℝ → M} (h : IsFill I a ε K t e)
    (hd : ∀ q i, Apart (e q i) b) {n : ℤ} (hn : Link μ a b n) {m : ι → ℤ}
    (hm : ∀ q, Link μ (cellBdry e q) b (m q)) : n = ∑ q, m q := by
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  obtain ⟨hcl, h1⟩ := hn.eq_windingNo hk hσ0 hσ hb hbk
  have hdk : ∀ c : ℝ → M, Apart c b → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
      c s ≠ k.symm (k (b t)) := fun c hc s hs t ht => by
    rw [k.left_inv (hbk t ht)]; exact hc s hs t ht
  have h2 : ∀ q, (m q : ℝ) = ((σ : ℤ) : ℝ) * (windingNo k 1 (fun t => k (b t)) (e q 0) 1 +
      windingNo k 1 (fun t => k (b t)) (e q 1) 1 - windingNo k 1 (fun t => k (b t)) (e q 2) 1 -
        windingNo k 1 (fun t => k (b t)) (e q 3) 1) := fun q => by
    rw [((hm q).eq_windingNo hk hσ0 hσ hb hbk).2, cellBdry,
      windingNo_bdry hk.target hcl (h.ends q) fun c hc => ?_]
    rcases hc with rfl | rfl | rfl | rfl
    all_goals exact ⟨continuousOn_of_piecewise (h.smooth q _), hdk _ (hd q _)⟩
  have h3 := h.sum (fun c => windingNo k 1 (fun t => k (b t)) c 1)
    (fun P => windingNo_const_curve P)
    (windingNo_pieces hk.target hcl (continuousOn_of_piecewise ha.piecewise) (hdk _ hn.1)
      h.t0 h.tK h.mem h.lt)
  have h4 : (n : ℝ) = ((∑ q, m q : ℤ) : ℝ) := by
    beta_reduce at h3
    rw [h1, h3, Int.cast_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun q _ => (h2 q).symm
  exact_mod_cast h4

end

end MathlibExt.KhesinClosed
