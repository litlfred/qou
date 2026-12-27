import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential.CoordInChart

/-!
# A potential of the field in a small chart: `coeff_inChart`

One step towards `exists_chart_potential`; see `ChartPotential.lean`.

Archimedean step: T1 coeff_inChart
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The coefficients of a form in the two charts. -/
lemma coeff_inChart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (α : OneForm I M) (z v : R3) :
    toR3 (coeffVec α x₀ (extChartAt I x₀ (k.symm z))) ⬝ᵥ
      toR3 (fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v) =
        α (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) := by
  set u := extChartAt I x₀ (k.symm z)
  set w := fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z v with hw
  have h1 : α ((extChartAt I x₀).symm u) (chartVec x₀ u w) =
      toR3 (coeffVec α x₀ u) ⬝ᵥ toR3 w := by
    have h2 := eq_sum_ee w
    rw [Fin.sum_univ_three] at h2
    conv_lhs => rw [h2, chartVec_add, chartVec_add, chartVec_smul, chartVec_smul, chartVec_smul]
    simp only [map_add, map_smul, smul_eq_mul, dotProduct, Fin.sum_univ_three]
    change w 0 * coeffVec α x₀ u 0 + w 1 * coeffVec α x₀ u 1 + w 2 * coeffVec α x₀ u 2 =
      coeffVec α x₀ u 0 * w 0 + coeffVec α x₀ u 1 * w 1 + coeffVec α x₀ u 2 * w 2
    ring
  have k1 : ∀ y (_ : y = k.symm z) (v : KhesinCorrected.E3),
      (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v = (α (k.symm z) : KhesinCorrected.E3 →L[ℝ] ℝ) v := by
    rintro y rfl v; rfl
  rw [← h1]
  refine (k1 _ ((extChartAt I x₀).left_inv (hx.mem z)) _).trans ?_
  exact congrArg (fun v => (α (k.symm z) : KhesinCorrected.E3 →L[ℝ] ℝ) v)
    (mfderiv_symm_eq hk x₀ (hx.mem z) v).symm

end

end MathlibExt.KhesinClosed
