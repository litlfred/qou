import QOU.Transcendental.MathlibExt.KhesinClosed.CellCrossings.EdgeSignEq

/-!
# The boundary of a small cell and a disc: `MCross.chart`

One step towards `windingNo_cell`; see `CellCrossings.lean`.

Archimedean step: T2 MCross.chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section

variable {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {μ : ThreeForm I M}
  {σ : SignType} (hσ0 : σ ≠ 0) (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ) {G : ℂ → M}
  (hG : ∀ w ∈ Metric.ball (0 : ℂ) 1, MDifferentiableAt 𝓘(ℝ, ℂ) I G w)
include hk hσ0 hσ hG

/-- Crossings of an edge that lies in the chart. -/
lemma MCross.chart {e : ℝ → M} {X : Finset (ℂ × ℝ)} (h : MCross μ G e 1 X)
    (hs : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) :
    CrossesAt k G 1 (fun t => k (e t)) X ∧
      crossSum k G (fun t => k (e t)) X = σ * mSum μ G e X := by
  have key : ∀ p ∈ X, edgeSign μ G e p.1 p.2 = chartSign k G (fun s => k (e s)) p.1 p.2 * σ :=
    fun p hp => by
      have h1 := Ioo_subset_Icc_self (h.inner p hp).2
      have h2 := (h.mem p.1 (Metric.ball_subset_closedBall (h.inner p hp).1) p.2 h1).2 hp
      exact edgeSign_eq hk hσ (hG _ (h.inner p hp).1) (h.diff p hp) h2 (h2 ▸ hs _ h1)
  refine ⟨⟨fun w hw t ht => ?_, h.inner, fun p hp => ?_, fun p hp h1 => ?_⟩, ?_⟩
  · rw [k.left_inv (hs t ht)]; exact h.mem w hw t ht
  · have h1 := hs _ (Ioo_subset_Icc_self (h.inner p hp).2)
    exact mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff h1).comp p.2 (h.diff p hp))
  · exact h.sign p hp (by rw [key p hp, h1, zero_mul])
  · rw [crossSum, mSum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun p hp => ?_
    rw [key p hp]
    revert hσ0
    generalize chartSign k G (fun s => k (e s)) p.1 p.2 = τ
    cases σ <;> cases τ <;> decide

end

end MathlibExt.KhesinClosed
