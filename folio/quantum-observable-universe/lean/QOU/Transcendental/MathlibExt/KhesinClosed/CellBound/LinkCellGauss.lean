import QOU.Transcendental.MathlibExt.KhesinClosed.CellBound.SpeedBdry

/-!
# The linking number with a small cell: `link_cell_gauss`

One step towards `link_cell_le`; see `CellBound.lean`.

Archimedean step: T1 link_cell_gauss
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

/-- The linking number with the boundary of a cell in a chart, by the absolute Gauss integrals. -/
theorem link_cell_gauss (hμ : IsVolumeForm μ) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k)
    {ρ E R : ℝ} (hE0 : 0 ≤ E) (hR : ρ + 4 * E < R) {a : ℝ → M} (ha : IsLoop I a)
    {e : Fin 4 → ℝ → M}
    (hc : CellEnds (e 0) (e 1) (e 2) (e 3)) (hs : ∀ i, PiecewiseC1 I (e i) 1)
    (hin : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e i t ∈ k.source ∧ nrm (k (e i t)) ≤ ρ)
    (hE : ∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i t)) t) ≤ E)
    {n : ℤ} (hn : Link μ a (bdry (e 0) (e 1) (e 2) (e 3)) n) :
    ENNReal.ofReal |(n : ℝ)| ≤ 4 * ∑ i, absGauss k R a (e i) := by
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  have hb : IsLoop I (bdry (e 0) (e 1) (e 2) (e 3)) := isLoop_bdry hc (hs 0) (hs 1) (hs 2) (hs 3)
  have hbin : ∀ t ∈ Icc (0 : ℝ) 1, bdry (e 0) (e 1) (e 2) (e 3) t ∈ k.source ∧
      nrm (k (bdry (e 0) (e 1) (e 2) (e 3) t)) ≤ ρ :=
    bdry_mem (A := {x | x ∈ k.source ∧ nrm (k x) ≤ ρ}) (hin 0) (hin 1) (hin 2) (hin 3)
  obtain ⟨hη, h1⟩ := hn.eq_windingNo hk hσ0 hσ hb fun t ht => (hbin t ht).1
  have hsp := speed_bdry (k := k) hE
  have h2 := windingNo_le_absGauss hk hη (fun t ht => (hbin t ht).1) ha hn.1
    (fun t ht => (hbin t ht).2) (by positivity : 0 ≤ 4 * E)
    ((ae_restrict_iff' measurableSet_Ioc).2 (by
      filter_upwards [hsp] with t h ht using h (Ioc_subset_Icc_self ht))) hR
  have hσ1 : |((σ : ℤ) : ℝ)| ≤ 1 := by cases σ <;> simp
  have h3 : |(n : ℝ)| ≤ |windingNo k 1 (fun t => k (bdry (e 0) (e 1) (e 2) (e 3) t)) a 1| := by
    rw [h1, abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg _) hσ1
  have hac := continuousOn_of_piecewise ha.piecewise
  refine (ENNReal.ofReal_le_ofReal h3).trans (h2.trans (mul_le_mul_right (le_of_eq ?_) _))
  rw [absGauss_bdry R hac fun c hc => ?_, Fin.sum_univ_four]
  rcases hc with rfl | rfl | rfl | rfl
  all_goals exact ⟨continuousOn_of_piecewise (hs _), fun t ht => (hin _ t ht).1⟩

end

end MathlibExt.KhesinClosed
