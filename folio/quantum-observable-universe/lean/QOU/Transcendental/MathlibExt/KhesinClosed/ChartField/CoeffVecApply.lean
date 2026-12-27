import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow
import QOU.Transcendental.MathlibExt.KhesinCorrected
import Mathlib.Geometry.Manifold.MFDeriv.Atlas

/-!
# The field of a potential, in a chart: `coeffVec_apply`

One step towards ``exists_chart_flow``; see `ChartField.lean`.

Archimedean step: T2 coeffVec_apply
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The density of `μ` in the chart at `x₀`. -/
def density (μ : ThreeForm I M) (x₀ : M) : E3 → ℝ := coeff3 μ x₀ (ee 0) (ee 1) (ee 2)

/-- The coefficients of the one-form `α` in the chart at `x₀`. -/
def coeffVec (α : OneForm I M) (x₀ : M) (u : E3) : E3 :=
  !₂[coeff1 α x₀ (ee 0) u, coeff1 α x₀ (ee 1) u, coeff1 α x₀ (ee 2) u]

omit [IsManifold I ∞ M] in
lemma coeffVec_apply (α : OneForm I M) (x₀ : M) (u : E3) (k : Fin 3) :
    coeffVec α x₀ u k = coeff1 α x₀ (ee k) u := by
  fin_cases k <;> rfl

end

end MathlibExt.KhesinClosed
