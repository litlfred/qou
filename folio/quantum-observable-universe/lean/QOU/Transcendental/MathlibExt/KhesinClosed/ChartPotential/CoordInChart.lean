import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential.FderivInChart

/-!
# A potential of the field in a small chart: `coord_inChart`

One step towards `exists_chart_potential`; see `ChartPotential.lean`.

Archimedean step: T1 coord_inChart
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The coordinates of the field in the two charts. -/
lemma coord_inChart {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) (ξ : Field I M) (z : R3) :
    coord ξ x₀ (extChartAt I x₀ (k.symm z)) = fderiv ℝ (fun z => extChartAt I x₀ (k.symm z)) z
      (mfderiv I 𝓘(ℝ, R3) k (k.symm z) (ξ (k.symm z))) := by
  have k1 : ∀ y (_ : y = k.symm z), (mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) y (ξ y) :
      KhesinCorrected.E3) = mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z)
        (ξ (k.symm z)) := by
    rintro y rfl; rfl
  have k2 : ∀ w (_ : w = z) (v : R3), (mfderiv 𝓘(ℝ, R3) I k.symm w v : KhesinCorrected.E3) =
      mfderiv 𝓘(ℝ, R3) I k.symm z v := by
    rintro w rfl v; rfl
  refine Eq.trans ?_ (fderiv_inChart hk hx _ _).symm
  refine (k1 _ ((extChartAt I x₀).left_inv (hx.mem z))).trans ?_
  have h1 := hk.symm_comp (hk.symm_mem z) (ξ (k.symm z))
  exact (congrArg (fun v => (mfderiv I 𝓘(ℝ, KhesinCorrected.E3) (extChartAt I x₀) (k.symm z) v :
    KhesinCorrected.E3)) ((k2 _ (hk.right_inv z) _).symm.trans h1)).symm

end

end MathlibExt.KhesinClosed
