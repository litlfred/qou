import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivInChartEqPullback
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 10 of 22: `extDeriv_apply`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_apply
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


omit [I.Boundaryless] in
theorem extDeriv_apply (ω : ManifoldForm I M F k) (x : M) (v : Fin (k + 1) → TangentSpace I x) :
    ω.extDeriv x v = _root_.extDeriv (ω.inChart x) (extChartAt I x x)
      (fun i ↦ mfderiv I 𝓘(𝕜, E) (extChartAt I x) x (v i)) := rfl

/-- A manifold form is of class `C^s` if each of its chart representations is `C^s` on the
target of the chart. -/
def IsSmoothForm (ω : ManifoldForm I M F k) (s : WithTop ℕ∞) : Prop :=
  ∀ x₀ : M, ContDiffOn 𝕜 s (ω.inChart x₀) (extChartAt I x₀).target


end ManifoldForm
end Manifold
end ManifoldForms
