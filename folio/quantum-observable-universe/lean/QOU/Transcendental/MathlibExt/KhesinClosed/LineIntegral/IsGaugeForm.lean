import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.ExistsFormChart

/-!
# The integral of a potential along a curve: `isGauge_form`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 isGauge_form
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

/-- **The absolute value of the potential is a gauge.** -/
theorem isGauge_form (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α) : IsGauge fun x v => |α x v| where
  nonneg := fun _ _ => abs_nonneg _
  smul := fun x c v => by rw [map_smul, smul_eq_mul, abs_mul]
  bound := fun k hk z₀ => by
    obtain ⟨k', hk', hm, -, hx⟩ := exists_inChart (hI (k.symm z₀)) (univ_mem (α := M))
    obtain ⟨a, ha, h⟩ := exists_form_chart hμ hξ hα hk' hx
    let R := nrm (k' (k.symm z₀)) + 1
    obtain ⟨C, hC, h1⟩ := (isGauge_chart (I := I) hk' R).bound k hk z₀
    have c1 : ContinuousAt (fun z => k' (k.symm z)) z₀ :=
      (k'.continuousAt hm).comp hk.smooth_symm.continuous.continuousAt
    have c2 := (continuous_nrm.continuousAt.comp c1).eventually (gt_mem_nhds (lt_add_one _))
    have c3 := (ha.norm.continuousAt.comp c1).eventually (gt_mem_nhds (lt_add_one _))
    have c4 := hk.smooth_symm.continuous.continuousAt.eventually (k'.open_source.mem_nhds hm)
    let K := ‖a (k' (k.symm z₀))‖ + 1
    refine ⟨3 * K * C, by positivity, ?_⟩
    filter_upwards [h1, c2, c3, c4] with z e1 e2 e3 e4 v
    have e2 : nrm (k' (k.symm z)) < R := e2
    have e3 : ‖a (k' (k.symm z))‖ < K := e3
    have e5 := e1 v
    rw [chartGauge_of_mem e4 e2.le] at e5
    rw [h _ e4]
    have e6 : ∀ x y : R3, |x ⬝ᵥ y| ≤ 3 * (‖x‖ * nrm y) := fun x y => by
      rw [dotProduct]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_card_nsmul _ _ (‖x‖ * nrm y)
        fun i _ => ?_).trans (by simp))
      rw [abs_mul]
      exact mul_le_mul (norm_le_pi_norm x i) ((norm_le_pi_norm y i).trans (norm_le_nrm y))
        (abs_nonneg _) (norm_nonneg _)
    refine (e6 _ _).trans ?_
    have e7 := mul_le_mul e3.le e5 (nrm_nonneg _) (by positivity)
    calc _ ≤ 3 * (K * (C * nrm v)) := by gcongr
      _ = _ := by ring

end

end MathlibExt.KhesinClosed
