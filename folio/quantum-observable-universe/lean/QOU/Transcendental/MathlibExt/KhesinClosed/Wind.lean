import QOU.Transcendental.MathlibExt.KhesinClosed.Wind.IsWindBdry

/-!
# The linking number with a loop, as an additive function of curves

Let `a` be a loop and let finitely many curves be given that do not meet `a`. There is a function
`N` on the curves in the union `S` of the given curves that adds up when curves are joined, changes
its sign when a curve is reversed, and takes the value `Lk(a, b)` at every loop `b` in `S`
(`exists_wind`). It is a sum of winding numbers of the cells of a filling of `a`.

Archimedean step: T1 exists_wind angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]

/-- **The linking number as an additive function of curves.** -/
theorem exists_wind (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {a : ℝ → M} (ha : IsLoop I a) {J : Type*} [Finite J] {c : J → ℝ → M}
    (hc : ∀ j, PiecewiseC1 I (c j) 1) (hd : ∀ j, Apart a (c j)) :
    ∃ N, IsWind μ a (⋃ j, c j '' Icc 0 1) N := by
  obtain ⟨ε, hε, hch, -⟩ := link_small_symm (I := I) (M := M) hI hμ
  obtain ⟨ι, _, K, t, e, he, hea⟩ := exists_cells (c := c) hI hc ha hd hε
  choose z hz using he.small
  choose k hk hzk using hch
  choose σ hσ0 hσ using fun x => exists_chart_sign (hk x) hμ
  have hcell : ∀ q, ∀ s ∈ Icc (0 : ℝ) 1, cellBdry e q s ∈ (k (z q)).source := fun q =>
    have h1 : ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, e q i s ∈ (k (z q)).source := fun i s hs =>
        hzk _ (hz q i s hs)
    bdry_mem (h1 0) (h1 1) (h1 2) (h1 3)
  let η : ι → ℝ → R3 := fun q s => k (z q) (cellBdry e q s)
  have hη : ∀ q, ClosedCurve 1 (η q) := fun q => by
    have h1 := preg_of_piecewise (he.isLoop q).piecewise 0 1 le_rfl one_pos le_rfl
    have h2 : piece (cellBdry e q) 0 1 = cellBdry e q := funext fun s => by simp [piece]
    rw [h2] at h1
    exact (h1 _ (hk _) (hcell q)).closedCurve zero_le_one (congrArg _ (he.isLoop q).closed)
  set S : Set M := ⋃ j, c j '' Icc 0 1
  have hSd : ∀ q, ∀ x ∈ S, ∀ s ∈ Icc (0 : ℝ) 1, x ≠ cellBdry e q s := fun q x hx s hs => by
    obtain ⟨j, r, hr, rfl⟩ := mem_iUnion.1 hx
    exact (apart_cellBdry fun i => (hea q i j).symm) r hr s hs
  have hd' : ∀ q e', InS S e' → ∀ s ∈ Icc (0 : ℝ) 1, ∀ r ∈ Icc (0 : ℝ) 1,
      e' s ≠ (k (z q)).symm (η q r) := fun q e' h s hs r hr => by
    rw [(k (z q)).left_inv (hcell q r hr)]; exact hSd q _ (h.2 s hs) r hr
  refine ⟨fun e' => ∑ q, ((σ (z q) : ℤ) : ℝ) * windingNo (k (z q)) 1 (η q) e' 1, ?_, ?_, ?_, ?_, ?_,
    ?_⟩
  · intro P
    exact Finset.sum_eq_zero fun q _ => by rw [windingNo_const_curve, mul_zero]
  · intro e₁ e₂ h₁ h₂ h12
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [windingNo_jn (hk _).target (hη q) h12 h₁.1 h₂.1 (hd' q _ h₁) (hd' q _ h₂), mul_add]
  · intro e₁ h₁
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [windingNo_rev (hk _).target (hη q) h₁.1 (hd' q _ h₁), mul_neg]
  · intro e₁ e₂ h₁ h12
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [windingNo_congr (hk _).target (hη q) h₁.1 (hd' q _ h₁) h12]
  · intro e₁ h₁ K t t0 tK ht hlt
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [windingNo_pieces (hk _).target (hη q) h₁.1 (hd' q _ h₁) t0 tK ht hlt, Finset.mul_sum]
  · intro b hb hbS n hn
    have h1 : ∀ q i, Apart b (e q i) := fun q i s hs r hr => by
      obtain ⟨j, u, hu, h2⟩ := mem_iUnion.1 (hbS.2 s hs)
      rw [← h2]; exact ((hea q i j).symm) u hu r hr
    choose m hm using fun q => exists_link hI hμ hb (he.isLoop q) (apart_cellBdry (h1 q))
    have h2 := link_fill_right hI hμ hb ha he h1 (hn.symm hI hμ ha hb) hm
    rw [h2, Int.cast_sum]
    refine Finset.sum_congr rfl fun q _ => ?_
    exact ((hm q).eq_windingNo (hk _) (hσ0 _) (hσ _) (he.isLoop q) (hcell q)).2.symm

end MathlibExt.KhesinClosed
