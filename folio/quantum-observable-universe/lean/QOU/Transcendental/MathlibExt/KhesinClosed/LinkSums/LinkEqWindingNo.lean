import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums.LinkFillRight

/-!
# The linking number is additive: `Link.eq_windingNo`

One step towards `link_fill_left`; see `LinkSums.lean`.

Archimedean step: T2 Link.eq_windingNo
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

end

end MathlibExt.KhesinClosed
