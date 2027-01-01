import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivEqPullbackOfEventuallyEq
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 8 of 22: `inChart_eq_pullback`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 inChart_eq_pullback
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

/-- **Chart compatibility.** On the overlap of two extended charts, the local representations of
a manifold form are related by pullback along the coordinate change. -/
theorem inChart_eq_pullback [IsManifold I 1 M] (ω : ManifoldForm I M F k) (x₀ x₁ : M) {y : E}
    (hy : y ∈ ((extChartAt I x₁).symm ≫ extChartAt I x₀).source) :
    ω.inChart x₁ y = pullback (extChartAt I x₀ ∘ (extChartAt I x₁).symm) (ω.inChart x₀) y := by
  simp only [PartialEquiv.trans_source, PartialEquiv.symm_source, mem_inter_iff,
    mem_preimage] at hy
  obtain ⟨hy₁, hy₀⟩ := hy
  set τ := extChartAt I x₀ ∘ (extChartAt I x₁).symm with hτ
  have hτy : τ y ∈ (extChartAt I x₀).target := (extChartAt I x₀).map_source hy₀
  -- the two inverse charts agree after the coordinate change, near `y`
  have hev : (extChartAt I x₁).symm =ᶠ[𝓝 y] (extChartAt I x₀).symm ∘ τ := by
    have : ∀ᶠ y' in 𝓝 y, (extChartAt I x₁).symm y' ∈ (extChartAt I x₀).source :=
      (continuousAt_extChartAt_symm'' hy₁).preimage_mem_nhds
        ((isOpen_extChartAt_source x₀).mem_nhds hy₀)
    filter_upwards [this] with y' hy'
    change _ = (extChartAt I x₀).symm ((extChartAt I x₀) ((extChartAt I x₁).symm y'))
    rw [(extChartAt I x₀).left_inv hy']
  have hτd : DifferentiableAt 𝕜 τ y := by
    have h := contDiffWithinAt_ext_coord_change (I := I) (n := 1) x₀ x₁
      (by simp only [PartialEquiv.trans_source, PartialEquiv.symm_source, mem_inter_iff,
        mem_preimage]; exact ⟨hy₁, hy₀⟩)
    rw [ModelWithCorners.Boundaryless.range_eq_univ, contDiffWithinAt_univ] at h
    exact h.differentiableAt one_ne_zero
  have hsymm : MDifferentiableAt 𝓘(𝕜, E) I (extChartAt I x₀).symm (τ y) := by
    have h := mdifferentiableWithinAt_extChartAt_symm hτy
    rwa [ModelWithCorners.Boundaryless.range_eq_univ, mdifferentiableWithinAt_univ] at h
  have hmf : mfderiv 𝓘(𝕜, E) I (extChartAt I x₁).symm y =
      (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm (τ y)).comp (fderiv 𝕜 τ y) := by
    rw [hev.mfderiv_eq, mfderiv_comp y hsymm
      (mdifferentiableAt_iff_differentiableAt.2 hτd), mfderiv_eq_fderiv]
    rfl
  have hpt : (extChartAt I x₁).symm y = (extChartAt I x₀).symm (τ y) := hev.self_of_nhds
  have hω : (ω ((extChartAt I x₁).symm y) : E [⋀^Fin k]→L[𝕜] F) =
      ω ((extChartAt I x₀).symm (τ y)) := by rw [hpt]
  ext w
  simp only [inChart, pullback_apply, compContinuousLinearMap_apply, hmf]
  rw [hω]
  rfl


end ManifoldForm
end Manifold
end ManifoldForms
