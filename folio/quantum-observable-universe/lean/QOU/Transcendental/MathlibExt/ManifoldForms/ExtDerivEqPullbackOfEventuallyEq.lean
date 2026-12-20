import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivPullback
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 7 of 22: `extDeriv_eq_pullback_of_eventuallyEq`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_eq_pullback_of_eventuallyEq
-/


open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {n : ℕ} {φ : E → E'} {ω : E' → E' [⋀^Fin n]→L[𝕜] F} {x : E}


/-- Local transport of the exterior derivative: if `ω₁` agrees near `y` with the pullback of
`ω₀` along a `C²` map `φ`, then `d ω₁ (y) = (φ^* d ω₀)(y)`. -/
theorem extDeriv_eq_pullback_of_eventuallyEq {r : WithTop ℕ∞} {ω₁ : E → E [⋀^Fin n]→L[𝕜] F}
    {y : E} (h : ω₁ =ᶠ[𝓝 y] pullback φ ω) (hφ : ContDiffAt 𝕜 r φ y)
    (hr : minSmoothness 𝕜 2 ≤ r) (hω : DifferentiableAt 𝕜 ω (φ y)) :
    extDeriv ω₁ y = pullback φ (extDeriv ω) y := by
  rw [h.extDeriv_eq, extDeriv_pullback hφ hr hω]

/-! ### Pointwise differential forms on a manifold and their chart representations -/

section Manifold

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A (pointwise, not necessarily continuous or smooth) differential `k`-form on the manifold
`M` with values in `F`: a continuous alternating `k`-linear map on each tangent space. -/
def ManifoldForm (I : ModelWithCorners 𝕜 E H) (M : Type*) [TopologicalSpace M]
    [ChartedSpace H M] (V : Type*) [NormedAddCommGroup V] [NormedSpace 𝕜 V] (k : ℕ) : Type _ :=
  ∀ x : M, TangentSpace I x [⋀^Fin k]→L[𝕜] V

namespace ManifoldForm

variable {k : ℕ}

/-- The local representation of a manifold form in the extended chart at `x₀`:
`(ω.inChart x₀) y = ω ((extChartAt I x₀).symm y) ∘ (D (extChartAt I x₀).symm y)`. -/
noncomputable def inChart (ω : ManifoldForm I M F k) (x₀ : M) : E → E [⋀^Fin k]→L[𝕜] F :=
  fun y ↦ (ω ((extChartAt I x₀).symm y)).compContinuousLinearMap
    (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y)


end ManifoldForm
end Manifold
end ManifoldForms
