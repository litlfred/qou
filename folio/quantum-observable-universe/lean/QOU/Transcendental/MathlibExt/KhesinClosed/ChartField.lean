import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.TargetMemNhds

/-!
# The field of a potential, in a chart

In a chart of a `3`-manifold with volume form `μ`, let `X` be the coordinates of the field `ξ`, `q`
the density of `μ`, and `a` the coefficients of a potential `α` of `ξ`. Then `curl a = q X`
(`curlE_coeff`), and `q` has no zeros (`density_ne_zero`). So near each interior point the field has
a local flow that preserves the density `|q|` (`exists_chart_flow`).

Archimedean step: T2 exists_chart_flow
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **A local flow in the chart**, on a ball inside the target. -/
theorem exists_chart_flow {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {ξ : Field I M}
    (hξ : SmoothField ∞ ξ) {α : OneForm I M} (hα : IsPotential μ ξ α) {x₀ : M}
    (h : extChartAt I x₀ x₀ ∈ interior (range I)) :
    ∃ r Y K Ξ G w, 0 < r ∧ Metric.ball (extChartAt I x₀ x₀) r ⊆ (extChartAt I x₀).target ∧
      IsLocalFlow (coord ξ x₀) (density μ x₀) (extChartAt I x₀ x₀) r Y K Ξ G w := by
  obtain ⟨R, hR, hs⟩ := Metric.mem_nhds_iff.1 (target_mem_nhds h)
  have h1 : (1 : WithTop ℕ∞) ≤ ∞ := one_le_two.trans two_le_infty
  obtain ⟨r, Y, K, Ξ, G, w, hr, hrR, hf⟩ := exists_local_flow hR
    (((hξ x₀).of_le h1).mono hs) (((hμ.smooth x₀ _ _ _).of_le h1).mono hs)
    (fun u hu => density_ne_zero hμ (hs hu)) ((contDiffOn_coeffVec hα.1 x₀).mono hs)
    fun u hu => curlE_coeff hα (mem_of_superset (Metric.isOpen_ball.mem_nhds hu) hs)
  exact ⟨r, Y, K, Ξ, G, w, hr, (Metric.ball_subset_ball hrR.le).trans hs, hf⟩

end

end MathlibExt.KhesinClosed
