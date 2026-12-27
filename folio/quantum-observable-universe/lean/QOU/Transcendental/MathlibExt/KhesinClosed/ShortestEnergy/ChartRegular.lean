import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ShortestLengthLe

/-!
# Shortest geodesics have the smallest energy in a chart: `chart_regular`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 chart_regular
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {c : ℝ → M} {x y : M}
variable [IsManifold I ∞ M] [T2Space M]

omit [IsManifold I ∞ M] [T2Space M] in
/-- A piecewise `C¹` curve in a chart. -/
lemma chart_regular {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hc : PiecewiseC1 I c 1) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) : ContinuousOn (fun t => k (c t)) (Icc a b) ∧
      ∃ S : Set ℝ, S.Countable ∧
        ∀ t ∈ Ioo a b \ S, ContDiffAt ℝ 1 (fun t => k (c t)) t := by
  have hcc : ContinuousOn c (Icc a b) := (continuousOn_of_piecewise hc).mono (Icc_subset_Icc h0 h1)
  obtain ⟨S, hS⟩ := hc
  refine ⟨k.continuousOn.comp hcc hs, S, S.countable_toSet, fun t ht => ?_⟩
  have hn : Ioo a b ∩ (S : Set ℝ)ᶜ ∈ 𝓝 t := inter_mem (Ioo_mem_nhds ht.1.1 ht.1.2)
    (S.finite_toSet.isClosed.isOpen_compl.mem_nhds ht.2)
  obtain ⟨ε, hε, huv⟩ := (nhds_basis_Icc_pos t).mem_iff.1 hn
  have h2 : t - ε ≤ t + ε := by linarith
  have h3 := hS (t - ε) (t + ε) (h0.trans (huv (left_mem_Icc.2 h2)).1.1.le) (by linarith)
    ((huv (right_mem_Icc.2 h2)).1.2.le.trans h1)
    (disjoint_left.2 fun z hz => (huv (Ioo_subset_Icc_self hz)).2)
  exact (contDiffOn_chart hk h3 fun r hr => hs r (Ioo_subset_Icc_self (huv hr).1)).contDiffAt
    (Icc_mem_nhds (by linarith) (by linarith))

end

end MathlibExt.KhesinClosed
