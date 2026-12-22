import QOU.Transcendental.MathlibExt.ManifoldForms.InChartEqPullback
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 9 of 22: `extDeriv_inChart_eq_pullback`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_inChart_eq_pullback
-/


open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {n : ℕ} {φ : E → E'} {ω : E' → E' [⋀^Fin n]→L[𝕜] F} {x : E}

section Manifold

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

namespace ManifoldForm

variable {k : ℕ}
variable [I.Boundaryless]


/-- **Chartwise transport of the exterior derivative.** On a `C^r` boundaryless manifold with
`minSmoothness 𝕜 2 ≤ r`, the exterior derivative of the chart-`x₁` representation of a manifold
form is the coordinate-change pullback of the exterior derivative of its chart-`x₀`
representation, wherever the latter is differentiable. This is the compatibility that makes a
chart-by-chart definition of `d` on `M` independent of the chart. -/
theorem extDeriv_inChart_eq_pullback {r : WithTop ℕ∞} [IsManifold I r M]
    (hr : minSmoothness 𝕜 2 ≤ r) (ω : ManifoldForm I M F k) (x₀ x₁ : M) {y : E}
    (hy : y ∈ ((extChartAt I x₁).symm ≫ extChartAt I x₀).source)
    (hω : DifferentiableAt 𝕜 (ω.inChart x₀) ((extChartAt I x₀ ∘ (extChartAt I x₁).symm) y)) :
    extDeriv (ω.inChart x₁) y =
      pullback (extChartAt I x₀ ∘ (extChartAt I x₁).symm) (extDeriv (ω.inChart x₀)) y := by
  have hsrc : IsOpen ((extChartAt I x₁).symm ≫ extChartAt I x₀).source := by
    simp only [PartialEquiv.trans_source, PartialEquiv.symm_source]
    exact (continuousOn_extChartAt_symm x₁).isOpen_inter_preimage
      (isOpen_extChartAt_target x₁) (isOpen_extChartAt_source x₀)
  have hτ : ContDiffAt 𝕜 r (extChartAt I x₀ ∘ (extChartAt I x₁).symm) y := by
    have h := contDiffWithinAt_ext_coord_change (I := I) (n := r) x₀ x₁ hy
    rwa [ModelWithCorners.Boundaryless.range_eq_univ, contDiffWithinAt_univ] at h
  have : IsManifold I 1 M := IsManifold.of_le (n := r)
    (((by norm_num : (1 : WithTop ℕ∞) ≤ 2)).trans (le_minSmoothness.trans hr))
  refine extDeriv_eq_pullback_of_eventuallyEq ?_ hτ hr hω
  filter_upwards [hsrc.mem_nhds hy] with y' hy'
  exact inChart_eq_pullback ω x₀ x₁ hy'


/-! ### The exterior derivative on `M` -/

/-- The exterior derivative of a manifold form, defined at `x` by computing `d` of the local
representation in the extended chart at `x` itself, at the point `extChartAt I x x`, and
transporting the result back to `TangentSpace I x` along the chart derivative. By
`extDeriv_inChart_eq_pullback` this does not depend on the chart used (see `inChart_extDeriv`). -/
noncomputable def extDeriv (ω : ManifoldForm I M F k) : ManifoldForm I M F (k + 1) :=
  fun x ↦ (_root_.extDeriv (ω.inChart x) (extChartAt I x x)).compContinuousLinearMap
    (mfderiv I 𝓘(𝕜, E) (extChartAt I x) x)


end ManifoldForm
end Manifold
end ManifoldForms
