import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans.MeanPol

/-!
# Means over random polygons: `mean_edge_right`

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

/-- **A curve and a random edge.** -/
theorem mean_edge_right (j : Fin K) {R : ℝ} (hR : ρ j ≤ R) (A : ℝ) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, ContinuousOn a (Icc 0 1) →
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ (l j).source → nrm (l j (a s)) ≤ R →
        nrm (deriv (fun t => l j (a t)) s) ≤ A) →
          ∃ F : (Fin K → M) → ℝ≥0∞, Measurable F ∧ ∫⁻ v, F v ∂(ranV ν x δ) ≤ C ∧
            ∀ v, absGauss (l j) R a (edgeP hK l ρ v j) ≤ F v := by
  obtain ⟨D, hD, h⟩ := N.mean_dbl_edge hI hμ hν (N.hl j) R
  refine ⟨ENNReal.ofReal (6 * (A * (2 * ρ j))) * D, ENNReal.mul_ne_top ENNReal.ofReal_ne_top hD,
    fun a ha hA => ⟨fun v => ENNReal.ofReal (6 * (A * (2 * ρ j))) * dbl (l j) R (edgeP hK l ρ v j)
        a,
      (h a ha j).1.const_mul _, ?_, fun v => ?_⟩⟩
  · rw [lintegral_const_mul _ (h a ha j).1]
    exact mul_le_mul_left' (h a ha j).2 _
  · beta_reduce
    rw [dbl_symm _ _ (continuousOn_of_piecewise (N.edge_smooth v j)) ha]
    exact absGauss_le_kap ha hA (fun t ht => ⟨(N.edge_in v j t ht).1,
      le_trans (N.edge_in v j t ht).2 hR⟩)
        (Eventually.of_forall fun t _ => N.edge_speed v j t)

end Net

end

end MathlibExt.KhesinClosed
