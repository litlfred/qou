import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.IsGaugeForm

/-!
# The integral of a potential along a curve: `integrable_form_chart`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 integrable_form_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M}

omit [T2Space M] in
/-- The form along a curve in a chart is integrable. -/
lemma integrable_form_chart (hμ : IsVolumeForm μ) (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {c : ℝ → M} (hc : PiecewiseC1 I c 1) (hs : ∀ t ∈ Icc (0 : ℝ) 1, c t ∈ k.source) :
    IntervalIntegrable (fun t => α (c t) (vel c t)) volume 0 1 := by
  obtain ⟨a, ha, h⟩ := exists_form_chart hμ hξ hα hk hx
  have h1 := preg_of_piecewise hc 0 1 le_rfl one_pos le_rfl
  have h2 : piece c 0 1 = c := funext fun s => by simp [piece]
  rw [h2] at h1
  obtain ⟨hcont, S, hS, B, hB⟩ := h1 k hk hs
  have hacont : ContinuousOn (fun t => a (k (c t))) (Icc 0 1) := ha.comp_continuousOn hcont
  have h3 : ∀ᵐ t : ℝ, t ∉ insert (0 : ℝ) (insert 1 S) :=
    measure_eq_zero_iff_ae_notMem.1 (((hS.insert _).insert _).measure_zero _)
  have hB' : ∀ᵐ t ∂volume.restrict (Icc (0 : ℝ) 1), ‖deriv (fun t => k (c t)) t‖ ≤ B := by
    rw [ae_restrict_iff' measurableSet_Icc]
    filter_upwards [h3] with t h4 ht
    simp only [mem_insert_iff, not_or] at h4
    exact (hB t ⟨⟨lt_of_le_of_ne ht.1 (Ne.symm h4.1), lt_of_le_of_ne ht.2 h4.2.1⟩, h4.2.2⟩).2
  rw [intervalIntegrable_iff_integrableOn_Icc_of_le zero_le_one]
  refine (integrableOn_dot hacont hB').congr ?_
  rw [EventuallyEq, ae_restrict_iff' measurableSet_Icc]
  filter_upwards [ae_mdifferentiableAt_of_piecewise hc] with t h4 ht
  rw [h _ (hs t ht), deriv_chart hk (h4 ht) (hs t ht)]

end

end MathlibExt.KhesinClosed
