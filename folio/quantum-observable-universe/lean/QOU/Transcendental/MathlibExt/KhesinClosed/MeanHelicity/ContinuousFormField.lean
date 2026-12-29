import QOU.Transcendental.MathlibExt.KhesinClosed.MeanHelicity.ExistsInChartBall

/-!
# The mean linking number of the unit loops is the helicity: `continuous_form_field`

One step towards `mean_eq_helicity`; see `MeanHelicity.lean`.

Archimedean step: T2 continuous_form_field
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
omit [CompactSpace M] in
/-- The potential on the field is continuous. -/
lemma continuous_form_field (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {μ : ThreeForm I M}
    {ξ : Field I M} {α : OneForm I M} (hμ : IsVolumeForm μ) (hξ : SmoothField ∞ ξ)
    (hα : IsPotential μ ξ α) : Continuous fun x => α x (ξ x) := by
  refine continuous_iff_continuousAt.2 fun x₀ => ?_
  obtain ⟨k, hk, hm, -, hx⟩ := exists_inChart (hI x₀) (univ_mem (α := M))
  obtain ⟨a, ha, hca, hcurl, hcoef⟩ := exists_chart_potential hμ hξ hα hk hx
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  have hq : ∀ z, chartDensity μ k z ≠ 0 := fun z h => hσ0 (by rw [← hσ z, h, sign_zero])
  have h1 : Continuous fun z => a z ⬝ᵥ ((chartDensity μ k z)⁻¹ • curl a z) := by
    have := ((continuous_chartDensity hk hμ).inv₀ hq).smul hca.continuous
    exact dotL.continuous₂.comp (ha.continuous.prodMk this)
  refine (h1.continuousAt.comp (k.continuousAt hm)).congr ?_
  filter_upwards [k.open_source.mem_nhds hm] with y hy
  have h2 : ∀ z (_ : z = y), (α z (ξ z) : ℝ) = α y (ξ y) := by rintro y rfl; rfl
  change a (k y) ⬝ᵥ ((chartDensity μ k (k y))⁻¹ • curl a (k y)) = _
  rw [hcurl, smul_smul, inv_mul_cancel₀ (hq _), one_smul, hcoef]
  refine Eq.trans ?_ (h2 _ (k.left_inv hy))
  exact congrArg (fun v => (α (k.symm (k y)) : KhesinCorrected.E3 →L[ℝ] ℝ) v)
    (((hk.symm_comp (hk.symm_mem (k y)) (ξ (k.symm (k y)))).symm.trans (by
      have h3 : ∀ w (_ : w = k y) (v : R3), (mfderiv 𝓘(ℝ, R3) I k.symm w v : KhesinCorrected.E3) =
        mfderiv 𝓘(ℝ, R3) I k.symm (k y) v := by rintro w rfl v; rfl
      exact h3 _ (hk.right_inv _) _)).symm)

end

end MathlibExt.KhesinClosed
