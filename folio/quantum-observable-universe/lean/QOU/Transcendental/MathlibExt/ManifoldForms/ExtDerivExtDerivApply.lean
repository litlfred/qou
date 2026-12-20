import QOU.Transcendental.MathlibExt.ManifoldForms.InChartExtDerivEqOn
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 14 of 22: `extDeriv_extDeriv_apply`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_extDeriv_apply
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


/-- **`d ∘ d = 0` on a manifold.** On a boundaryless `C^r` manifold (`minSmoothness 𝕜 2 ≤ r`),
for every form of class `C^s` with `minSmoothness 𝕜 2 ≤ s`, `d (d ω) = 0` at every point. -/
theorem extDeriv_extDeriv_apply {r s : WithTop ℕ∞} [IsManifold I r M]
    (hr : minSmoothness 𝕜 2 ≤ r) {ω : ManifoldForm I M F k} (hω : ω.IsSmoothForm s)
    (hs : minSmoothness 𝕜 2 ≤ s) (x : M) : ω.extDeriv.extDeriv x = 0 := by
  have hs1 : (1 : WithTop ℕ∞) ≤ s :=
    ((by norm_num : (1 : WithTop ℕ∞) ≤ 2)).trans (le_minSmoothness.trans hs)
  have hmem : extChartAt I x x ∈ (extChartAt I x).target := mem_extChartAt_target x
  have hev : ω.extDeriv.inChart x =ᶠ[𝓝 (extChartAt I x x)] _root_.extDeriv (ω.inChart x) :=
    Filter.eventuallyEq_of_mem ((isOpen_extChartAt_target x).mem_nhds hmem)
      (inChart_extDeriv_eqOn hr hω hs1 x)
  have hcd : ContDiffAt 𝕜 s (ω.inChart x) (extChartAt I x x) :=
    (hω x).contDiffAt ((isOpen_extChartAt_target x).mem_nhds hmem)
  ext v
  rw [extDeriv_apply, hev.extDeriv_eq, _root_.extDeriv_extDeriv_apply hcd hs]
  rfl


end ManifoldForm
end Manifold
end ManifoldForms
