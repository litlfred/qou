import QOU.Transcendental.MathlibExt.KhesinClosed.CellBound.LinkCellGauss

/-!
# The linking number with a small cell

The linking number of a loop `a` with the boundary of a cell that lies in a chart is at most a
constant times the integral of `1/r²` over `a` and the four edges of the cell (`link_cell_le`).

Archimedean step: T1 link_cell_le angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M}

/-- **The linking number with the boundary of a cell in a chart.** -/
theorem link_cell_le (hμ : IsVolumeForm μ) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {ρ E A R : ℝ} (hE0 : 0 ≤ E) (hR : ρ + 4 * E < R) {a : ℝ → M} (ha : IsLoop I a)
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ k.source → nrm (k (a s)) ≤ R →
      nrm (deriv (fun t => k (a t)) s) ≤ A) {e : Fin 4 → ℝ → M}
    (hc : CellEnds (e 0) (e 1) (e 2) (e 3)) (hs : ∀ i, PiecewiseC1 I (e i) 1)
    (hin : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e i t ∈ k.source ∧ nrm (k (e i t)) ≤ ρ)
    (hE : ∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i t)) t) ≤ E)
    {n : ℤ} (hn : Link μ a (bdry (e 0) (e 1) (e 2) (e 3)) n) :
    ENNReal.ofReal |(n : ℝ)| ≤ 4 * ∑ i, ENNReal.ofReal (6 * (A * E)) * dbl k R a (e i) := by
  have hac := continuousOn_of_piecewise ha.piecewise
  refine (link_cell_gauss hμ hk hE0 hR ha hc hs hin hE hn).trans
    (mul_le_mul_left' (Finset.sum_le_sum fun i _ => ?_) _)
  exact absGauss_le_kap hac hA (fun t ht => ⟨(hin i t ht).1, (hin i t ht).2.trans (by linarith)⟩)
    (hE i)

end

end MathlibExt.KhesinClosed
