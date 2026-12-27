import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums.LinkEqWindingNo

/-!
# The linking number is additive

For a loop `a` and finitely many curves off `a` there is a number `N c` for each curve `c`, additive
for joined curves, with the opposite sign for the reversed curve, which is the linking number with
`a` for loops (`exists_crossFun`). So the linking number of `a` and `b` is the sum of those of `a`
and the cells of a filling of `b` (`link_fill_right`). If `b` lies in a chart, the same holds for a
filling of `a` (`link_fill_left`).

Archimedean step: T2 link_fill_left number as an intersection number and as a winding number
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
