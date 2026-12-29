import QOU.Transcendental.MathlibExt.KhesinClosed.Polygon.IsLoopPoly
import MathlibExt.CurvePieces.Grid

/-!
# Closed polygons and ladders with equal steps

`grid K j` is the time `j / K`. A curve is piecewise `C¹` if its pieces between the times of the
grid are (`piecewiseC1_of_pieces`), so edges that fit together form a loop (`isLoop_poly`). The
linking numbers of a loop with two loops that are joined by a ladder in charts differ at most by a
multiple of the absolute Gauss integrals with the edges of the cells (`ladder_le`).

Archimedean step: T1 the integer part of a real number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
  MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]
variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] {μ : ThreeForm I M}

/-- **The linking numbers along a ladder in charts.** -/
theorem ladder_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    {a b b' : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hb' : IsLoop I b') {K : ℕ} (hK : 0 < K)
    {r : Fin K → ℝ → M} (hr : ∀ j, PiecewiseC1 I (r j) 1) (r0 : ∀ j : Fin K, r j 0 = b (grid K j))
    (r1 : ∀ j : Fin K, r j 1 = b' (grid K j)) (hab : Apart a b) (hab' : Apart a b')
    (har : ∀ j, Apart a (r j)) {l : Fin K → OpenPartialHomeomorph M R3} {ρ E R : Fin K → ℝ}
    (hl : ∀ j, SmoothChart I (l j)) (hE0 : ∀ j, 0 ≤ E j) (hR : ∀ j, ρ j + 4 * E j < R j)
    (hin : ∀ (j : Fin K) i, ∀ t ∈ Icc (0 : ℝ) 1,
      ladder b b' (grid K) (fun j => r (wrap K hK j)) j i t ∈ chartCBall (l j) (ρ j))
    (hE : ∀ (j : Fin K) i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t =>
      l j (ladder b b' (grid K) (fun j => r (wrap K hK j)) j i t)) t) ≤ E j)
    {n n' : ℤ} (hn : Link μ a b n) (hn' : Link μ a b' n') :
    ENNReal.ofReal |(n : ℝ)| ≤ ENNReal.ofReal |(n' : ℝ)| + ∑ j : Fin K, 4 * ∑ i,
      absGauss (l j) (R j) a (ladder b b' (grid K) (fun j => r (wrap K hK j)) j i) := by
  set t := grid K
  have t0 : t 0 = 0 := grid_zero
  have tK : t K = 1 := grid_self hK
  have ht : ∀ j, t j ∈ Icc (0 : ℝ) 1 := grid_mem
  have hlt : ∀ j < K, t j < t (j + 1) := fun j hj => grid_lt hK hj
  let rr : ℕ → ℝ → M := fun j => r (wrap K hK j)
  let e : Fin K → Fin 4 → ℝ → M := fun j i => ladder b b' t rr j i
  have hr0 : ∀ j ≤ K, rr j 0 = b (t j) := fun j hj =>
    (r0 _).trans (loop_wrap hK t0 tK hb.closed hj)
  have hr1 : ∀ j ≤ K, rr j 1 = b' (t j) := fun j hj =>
    (r1 _).trans (loop_wrap hK t0 tK hb'.closed hj)
  have hes : ∀ j i, PiecewiseC1 I (e j i) 1 := fun j i => by
    have h1 := piecewiseC1_piece hb.piecewise (ht j).1 (hlt j j.2) (ht (j + 1)).2
    have h2 := piecewiseC1_piece hb'.piecewise (ht j).1 (hlt j j.2) (ht (j + 1)).2
    fin_cases i
    exacts [h1, hr _, h2, hr _]
  have hends : ∀ j : Fin K, CellEnds (e j 0) (e j 1) (e j 2) (e j 3) := fun j =>
    ladder_ends (hr0 j j.2.le) (hr1 j j.2.le) (hr0 (j + 1) j.2) (hr1 (j + 1) j.2)
  have hap : ∀ j i, Apart a (e j i) := fun j i => by
    have h1 : ∀ c, Apart a c → Apart a (piece c (t j) (t (j + 1))) :=
      fun c hc s hs u hu => hc s hs _ (by
        have := piece_mem (hlt j j.2).le hu
        exact ⟨(ht j).1.trans this.1, this.2.trans (ht (j + 1)).2⟩)
    fin_cases i
    exacts [h1 _ hab, har _, h1 _ hab', har _]
  choose m hm using fun j => exists_link hI hμ ha
    (isLoop_bdry (hends j) (hes j 0) (hes j 1) (hes j 2) (hes j 3))
      (fun s hs u hu => bdry_mem (A := {z | a s ≠ z}) (fun u hu => hap j 0 s hs u hu)
        (fun u hu => hap j 1 s hs u hu) (fun u hu => hap j 2 s hs u hu)
          (fun u hu => hap j 3 s hs u hu) u hu)
  have h4 := ladder_sum hI hμ ha hb hb' t0 tK ht hlt (r := rr) (fun j _ => hr _)
    (by simp only [rr, wrap_self]) hr0 hr1 hab hab' (fun j _ => har _) hn hn' hm
  rw [h4, Int.cast_add, Int.cast_sum]
  calc ENNReal.ofReal |(n' : ℝ) + ∑ j, ((m j : ℤ) : ℝ)|
      ≤ ENNReal.ofReal (|(n' : ℝ)| + ∑ j, |((m j : ℤ) : ℝ)|) := ENNReal.ofReal_le_ofReal
        ((abs_add_le _ _).trans (add_le_add le_rfl (Finset.abs_sum_le_sum_abs _ _)))
    _ = ENNReal.ofReal |(n' : ℝ)| + ∑ j, ENNReal.ofReal |((m j : ℤ) : ℝ)| := by
        rw [ENNReal.ofReal_add (abs_nonneg _) (Finset.sum_nonneg fun _ _ => abs_nonneg _),
          ENNReal.ofReal_sum_of_nonneg fun _ _ => abs_nonneg _]
    _ ≤ _ := add_le_add le_rfl (Finset.sum_le_sum fun j _ =>
        link_cell_gauss hμ (hl j) (hE0 j) (hR j) ha (hends j) (hes j) (hin j) (hE j) (hm j))

end

end MathlibExt.KhesinClosed
