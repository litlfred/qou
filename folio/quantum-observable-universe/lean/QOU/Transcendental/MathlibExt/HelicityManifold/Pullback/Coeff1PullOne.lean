import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.MfderivChartVec

/-!
# The pull-back of a potential: `coeff1_pullOne`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `coeff1_pullOne`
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

/-- The coefficients of a pull-back. -/
lemma coeff1_pullOne {φ : M → N} (hφ : ContMDiff I J 2 φ) (α : OneForm J N) {x₀ : M} {y₀ : N}
    {u : E3} (hu : u ∈ chartDom I J φ x₀ y₀) (v : E3) :
    coeff1 (pullOne (I := I) φ α) x₀ v u = rowForm (coeffVec α y₀ (inCharts I J φ x₀ y₀ u))
      (fderivWithin ℝ (inCharts I J φ x₀ y₀) (range I) u v) := by
  rw [rowForm_coeffVec]
  have h1 : ∀ y, y = φ ((extChartAt I x₀).symm u) → ∀ z : E3,
      α (φ ((extChartAt I x₀).symm u)) z = α y z := by rintro y rfl z; rfl
  refine (h1 _ ((extChartAt J y₀).left_inv hu.2) _).trans ?_
  exact congrArg (fun z : E3 => α _ z) (mfderiv_chartVec hφ hu v)

end

end MathlibExt.HelicityManifold
