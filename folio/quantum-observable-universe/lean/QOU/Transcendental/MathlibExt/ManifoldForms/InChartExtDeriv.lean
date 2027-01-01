import QOU.Transcendental.MathlibExt.ManifoldForms.FderivCoordChangeCompEqId
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 12 of 22: `inChart_extDeriv`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inChart_extDeriv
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


/-- **The exterior derivative in a chart.** At every point `y` of the target of the chart at
`x₀` where the chart representation of `ω` is differentiable, the chart representation of
`ω.extDeriv` is the normed-space exterior derivative of the chart representation of `ω`. -/
theorem inChart_extDeriv {r : WithTop ℕ∞} [IsManifold I r M] (hr : minSmoothness 𝕜 2 ≤ r)
    (ω : ManifoldForm I M F k) (x₀ : M) {y : E} (hy : y ∈ (extChartAt I x₀).target)
    (hω : DifferentiableAt 𝕜 (ω.inChart x₀) y) :
    ω.extDeriv.inChart x₀ y = _root_.extDeriv (ω.inChart x₀) y := by
  have : IsManifold I 1 M := IsManifold.of_le (n := r)
    (((by norm_num : (1 : WithTop ℕ∞) ≤ 2)).trans (le_minSmoothness.trans hr))
  have hD := fderiv_coordChange_comp_eq_id (I := I) x₀ hy
  set p := (extChartAt I x₀).symm y with hp
  have hpsrc : p ∈ (extChartAt I x₀).source := (extChartAt I x₀).map_target hy
  have hyp : extChartAt I x₀ p = y := (extChartAt I x₀).right_inv hy
  have hp' : (extChartAt I p).symm (extChartAt I p p) = p := extChartAt_to_inv p
  have hy' : extChartAt I p p ∈ ((extChartAt I p).symm ≫ extChartAt I x₀).source := by
    simp only [PartialEquiv.trans_source, PartialEquiv.symm_source, mem_inter_iff, mem_preimage]
    exact ⟨mem_extChartAt_target p, by rw [hp']; exact hpsrc⟩
  have hτ : (extChartAt I x₀ ∘ (extChartAt I p).symm) (extChartAt I p p) = y := by
    simp only [Function.comp_apply, hp', hyp]
  have key := extDeriv_inChart_eq_pullback hr ω x₀ p hy' (by rw [hτ]; exact hω)
  ext w
  change _root_.extDeriv (ω.inChart p) (extChartAt I p p)
    (fun i ↦ mfderiv I 𝓘(𝕜, E) (extChartAt I p) p
      (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y (w i))) = _
  rw [key]
  refine (pullback_apply _ _ _ _).trans ?_
  rw [hτ]
  congr 1
  funext i
  exact DFunLike.congr_fun hD (w i)


end ManifoldForm
end Manifold
end ManifoldForms
