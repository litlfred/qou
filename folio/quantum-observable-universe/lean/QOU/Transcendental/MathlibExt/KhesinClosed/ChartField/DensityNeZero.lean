import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.FieldEq

/-!
# The field of a potential, in a chart: `density_ne_zero`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 density_ne_zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The density of a volume form has no zeros. -/
lemma density_ne_zero {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {x₀ : M} {u : E3}
    (hu : u ∈ (extChartAt I x₀).target) : density μ x₀ u ≠ 0 := by
  intro h0
  refine hμ.ne_zero ((extChartAt I x₀).symm u) ?_
  let L : E3 →L[ℝ] TangentSpace I ((extChartAt I x₀).symm u) :=
    mfderivWithin 𝓘(ℝ, E3) I (extChartAt I x₀).symm (range I) u
  have h1 : ((μ ((extChartAt I x₀).symm u)).compContinuousLinearMap L).toAlternatingMap = 0 := by
    refine Module.Basis.ext_alternating (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis fun v hv => ?_
    have hb : Function.Bijective v := Finite.injective_iff_bijective.1 hv
    let σ : Equiv.Perm (Fin 3) := Equiv.ofBijective v hb
    have e : (fun i => (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis (v i)) =
        (fun i => (ee i : E3)) ∘ σ := by
      funext i
      simp [σ]
    rw [e, AlternatingMap.map_perm]
    have h2 : ((μ ((extChartAt I x₀).symm u)).compContinuousLinearMap L).toAlternatingMap
        (fun i => (ee i : E3)) = density μ x₀ u := by
      change μ _ (fun i => L (ee i)) = μ _ _
      congr 1
      funext i
      fin_cases i <;> rfl
    rw [h2, h0, smul_zero]
    rfl
  ext v
  have h3 := congrArg (fun f => f fun i =>
    mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) (v i)) h1
  have h4 : (fun i => L (mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) (v i))) =
      v := funext fun i => chartVec_mfderiv hu (v i)
  change μ _ (fun i => L (mfderiv I 𝓘(ℝ, E3) (extChartAt I x₀) ((extChartAt I x₀).symm u) (v i)))
    = 0 at h3
  rw [h4] at h3
  exact h3

end

end MathlibExt.KhesinClosed
