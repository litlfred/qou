import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans.LineLPiecesLe

/-!
# Means over random polygons: `mean_pol`

One step towards `mean_rung`; see `PolygonMeans.lean`.

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

namespace Net

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  [IsManifold I ∞ M]
  {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
include hI hμ hν N

/-- **A random polygon and a curve in a chart.** -/
theorem mean_pol {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R E : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ e : ℝ → M, ContinuousOn e (Icc 0 1) →
      (∀ t ∈ Icc (0 : ℝ) 1, e t ∈ chartCBall k R) →
        (∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e t)) t) ≤ E) →
          ∃ F : (Fin K → M) → ℝ≥0∞, Measurable F ∧ ∫⁻ v, F v ∂(ranV ν x δ) ≤ C ∧
            ∀ v, (∀ j, v j ∈ Metric.ball (x j) δ) → absGauss k R (pol hK l ρ v) e ≤ F v := by
  obtain ⟨D, hD, h⟩ := N.mean_dbl_edge hI hμ hν hk R
  choose B hB h2 using fun m => speed_cseg (isGauge_chart hk R) (N.hl m) (ρ m)
  let c : Fin K → ℝ≥0∞ := fun m => ENNReal.ofReal (6 * (B m * E))
  refine ⟨∑ m, c m * D, ENNReal.sum_ne_top.2 fun m _ => ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD,
    fun e he hin hE => ⟨fun v => ∑ m, c m * dbl k R (edgeP hK l ρ v m) e,
      Finset.measurable_sum _ fun m _ => ((h e he m).1.const_mul _), ?_, fun v hv => ?_⟩⟩
  · rw [lintegral_finset_sum _ fun m _ => ((h e he m).1.const_mul _)]
    refine Finset.sum_le_sum fun m _ => ?_
    rw [lintegral_const_mul _ (h e he m).1]
    exact mul_le_mul_left' (h e he m).2 _
  · refine (lineL_pieces_le (homog_gaussL k e R) hK _).trans (Finset.sum_le_sum fun m _ => ?_)
    rw [lineL_congr (N.pol_piece hv m)]
    refine absGauss_le_kap (continuousOn_of_piecewise (N.edge_smooth v m))
      (chart_speed hk (N.edge_smooth v m) (Eventually.of_forall fun t ht =>
        h2 m _ _ (nrm_coo (N.ρ0 m) _) (nrm_coo (N.ρ0 m) _) t ht)) hin hE

end Net

end

end MathlibExt.KhesinClosed
