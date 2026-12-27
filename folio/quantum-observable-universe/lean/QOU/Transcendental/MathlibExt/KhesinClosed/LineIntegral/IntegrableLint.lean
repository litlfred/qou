import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.IntegrableFormChart

/-!
# The integral of a potential along a curve: `integrable_lint`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 integrable_lint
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

/-- **The integral of the potential along a piecewise `C¹` curve exists.** -/
theorem integrable_lint (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) {c : ℝ → M} (hc : PiecewiseC1 I c 1) :
    IntervalIntegrable (fun t => α (c t) (vel c t)) volume 0 1 := by
  rw [intervalIntegrable_iff_integrableOn_Icc_of_le zero_le_one]
  refine LocallyIntegrableOn.integrableOn_isCompact (fun t₀ ht₀ => ?_) isCompact_Icc
  obtain ⟨k, hk, hm, -, hx⟩ := exists_inChart (hI (c t₀)) (univ_mem (α := M))
  obtain ⟨ε, hε, hεs⟩ := Metric.mem_nhdsWithin_iff.1
    ((continuousOn_of_piecewise hc t₀ ht₀) (k.open_source.mem_nhds hm))
  let u := max 0 (t₀ - ε / 2)
  let v := min 1 (t₀ + ε / 2)
  have hu : u ≤ t₀ := max_le ht₀.1 (by linarith)
  have hv : t₀ ≤ v := le_min ht₀.2 (by linarith)
  have huv : u < v := by
    refine max_lt (lt_min one_pos (by linarith [ht₀.1]))
        (lt_min (by linarith [ht₀.2]) (by linarith))
  have hsub : ∀ t ∈ Icc u v, c t ∈ k.source := fun t ht => hεs ⟨by
    have h1 := (le_max_right _ _).trans ht.1
    have h2 := ht.2.trans (min_le_right _ _)
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith,
    (le_max_left _ _).trans ht.1, ht.2.trans (min_le_left _ _)⟩
  have h1 := integrable_form_chart hμ hξ hα hk hx
    (piecewiseC1_piece hc (le_max_left _ _) huv (min_le_left _ _)) fun t ht =>
      hsub _ (piece_mem huv.le ht)
  have e : piece c u v = fun s => c ((v - u) * s + u) := funext fun s => congrArg c (by ring)
  rw [e] at h1
  have h2 := intervalIntegrable_affine α c u 0 1 (sub_pos.2 huv).ne' h1
  rw [mul_zero, zero_add, mul_one, sub_add_cancel,
    intervalIntegrable_iff_integrableOn_Icc_of_le huv.le] at h2
  refine ⟨Icc u v, Metric.mem_nhdsWithin_iff.2 ⟨ε / 2, half_pos hε, fun t ht => ?_⟩, h2⟩
  have h3 := ht.1
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at h3
  exact ⟨max_le ht.2.1 (by linarith), le_min ht.2.2 (by linarith)⟩

end

end MathlibExt.KhesinClosed
