import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.DCoeffPullOne

/-!
# The pull-back of a potential

Archimedean step: T3 `isPotential_pullOne`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

/-- `μ = φ*μ'`. -/
def IsPullThree (φ : M → N) (μ : ThreeForm I M) (μ' : ThreeForm J N) : Prop :=
  ∀ x (v : Fin 3 → TangentSpace I x), μ x v = μ' (φ x) fun i => mfderiv I J φ x (v i)

/-- **The pull-back of a potential is a potential**: if `φ` takes the volume form `μ` to `μ'` and
the field `ξ` to `ξ'`, then the pull-back of a potential of `ξ'` is a potential of `ξ`. -/
theorem isPotential_pullOne {φ : M → N} (hφ : ContMDiff I J 2 φ) {μ : ThreeForm I M}
    {μ' : ThreeForm J N} (hμ : IsPullThree φ μ μ') {ξ : Field I M} {ξ' : Field J N}
    (hξ : ∀ x, ξ' (φ x) = mfderiv I J φ x (ξ x)) {α : OneForm J N} (hα : IsPotential μ' ξ' α) :
    IsPotential μ ξ (pullOne φ α) := by
  refine ⟨smoothOne_pullOne hφ hα.1, fun x₀ u hu v w => ?_⟩
  let y₀ := φ ((extChartAt I x₀).symm u)
  have huD : u ∈ chartDom I J φ x₀ y₀ := ⟨hu, mem_extChartAt_source y₀⟩
  rw [dCoeff_pullOne hφ hα.1 huD]
  refine Eq.trans ?_ (hα.2 y₀ _ ((extChartAt J y₀).map_source huD.2) _ _)
  rw [hμ]
  have h1 : ∀ y, y = φ ((extChartAt I x₀).symm u) → ∀ p q : E3,
      μ' (φ ((extChartAt I x₀).symm u)) ![ξ' (φ ((extChartAt I x₀).symm u)), p, q] =
        μ' y ![ξ' y, p, q] := by rintro y rfl p q; rfl
  have h2 := h1 _ ((extChartAt J y₀).left_inv huD.2)
    (mfderiv I J φ ((extChartAt I x₀).symm u) (chartVec x₀ u v))
    (mfderiv I J φ ((extChartAt I x₀).symm u) (chartVec x₀ u w))
  have h3 : (fun i => mfderiv I J φ ((extChartAt I x₀).symm u)
      (![ξ ((extChartAt I x₀).symm u), chartVec x₀ u v, chartVec x₀ u w] i)) =
      ![ξ' (φ ((extChartAt I x₀).symm u)),
        mfderiv I J φ ((extChartAt I x₀).symm u) (chartVec x₀ u v),
        mfderiv I J φ ((extChartAt I x₀).symm u) (chartVec x₀ u w)] := by
    funext i
    fin_cases i
    exacts [(hξ _).symm, rfl, rfl]
  rw [h3]
  refine h2.trans ?_
  have h4 := mfderiv_chartVec hφ huD v
  have h5 := mfderiv_chartVec hφ huD w
  exact congrArg₂ (fun p q : E3 => μ' ((extChartAt J y₀).symm (extChartAt J y₀ y₀))
    ![ξ' ((extChartAt J y₀).symm (extChartAt J y₀ y₀)), p, q]) h4 h5

end

end MathlibExt.HelicityManifold
