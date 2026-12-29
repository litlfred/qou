import QOU.Transcendental.MathlibExt.ManifoldForms.InChartExtDeriv
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 13 of 22: `inChart_extDeriv_eqOn`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inChart_extDeriv_eqOn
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


/-- For a `C^s` form (`1 ≤ s`), the chart representation of `ω.extDeriv` agrees with the
normed-space exterior derivative of the chart representation on the whole chart target. -/
theorem inChart_extDeriv_eqOn {r s : WithTop ℕ∞} [IsManifold I r M]
    (hr : minSmoothness 𝕜 2 ≤ r) {ω : ManifoldForm I M F k} (hω : ω.IsSmoothForm s)
    (hs : 1 ≤ s) (x₀ : M) :
    EqOn (ω.extDeriv.inChart x₀) (_root_.extDeriv (ω.inChart x₀)) (extChartAt I x₀).target :=
  fun _ hy ↦ inChart_extDeriv hr ω x₀ hy
    (((hω x₀).differentiableOn (zero_lt_one.trans_le hs).ne').differentiableAt
      ((isOpen_extChartAt_target x₀).mem_nhds hy))


end ManifoldForm
end Manifold
end ManifoldForms
