import QOU.Transcendental.MathlibExt.ManifoldForms.ExtDerivApply
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 11 of 22: `fderiv_coordChange_comp_eq_id`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fderiv_coordChange_comp_eq_id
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


/-- The chart derivatives compose to the identity: with `p = (extChartAt I x₀).symm y` and
`τ = extChartAt I x₀ ∘ (extChartAt I p).symm` the coordinate change,
`Dτ (φ_p p) ∘ Dφ_p (p) ∘ D(φ_{x₀}⁻¹)(y) = id`. -/
theorem fderiv_coordChange_comp_eq_id [IsManifold I 1 M] (x₀ : M) {y : E}
    (hy : y ∈ (extChartAt I x₀).target) :
    (fderiv 𝕜 (extChartAt I x₀ ∘ (extChartAt I ((extChartAt I x₀).symm y)).symm)
        (extChartAt I ((extChartAt I x₀).symm y) ((extChartAt I x₀).symm y))).comp
      ((mfderiv I 𝓘(𝕜, E) (extChartAt I ((extChartAt I x₀).symm y))
          ((extChartAt I x₀).symm y)).comp
        (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y)) = ContinuousLinearMap.id 𝕜 E := by
  set p := (extChartAt I x₀).symm y with hp
  have hpsrc : p ∈ (extChartAt I x₀).source := (extChartAt I x₀).map_target hy
  have hp' : (extChartAt I p).symm (extChartAt I p p) = p := extChartAt_to_inv p
  have hg : MDifferentiableAt I 𝓘(𝕜, E) (extChartAt I x₀)
      ((extChartAt I p).symm (extChartAt I p p)) := by
    rw [hp']
    exact mdifferentiableAt_extChartAt (by rwa [← extChartAt_source (I := I)])
  have hf : MDifferentiableAt 𝓘(𝕜, E) I (extChartAt I p).symm (extChartAt I p p) := by
    have h := mdifferentiableWithinAt_extChartAt_symm (mem_extChartAt_target (I := I) p)
    rwa [ModelWithCorners.Boundaryless.range_eq_univ, mdifferentiableWithinAt_univ] at h
  have hτ : fderiv 𝕜 (extChartAt I x₀ ∘ (extChartAt I p).symm) (extChartAt I p p) =
      (mfderiv I 𝓘(𝕜, E) (extChartAt I x₀) p).comp
        (mfderiv 𝓘(𝕜, E) I (extChartAt I p).symm (extChartAt I p p)) := by
    have h := mfderiv_comp _ hg hf
    rw [mfderiv_eq_fderiv, hp'] at h
    exact h
  have hBC := mfderivWithin_extChartAt_symm_comp_mfderiv_extChartAt' (I := I) (x := p)
    (mem_extChartAt_source (I := I) p)
  have hAD := mfderiv_extChartAt_comp_mfderivWithin_extChartAt_symm (I := I) hy
  rw [mfderivWithin_range_eq] at hBC hAD
  rw [hτ]
  ext v
  have h1 : mfderiv 𝓘(𝕜, E) I (extChartAt I p).symm (extChartAt I p p)
      (mfderiv I 𝓘(𝕜, E) (extChartAt I p) p (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y v)) =
      mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y v :=
    DFunLike.congr_fun hBC (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y v)
  have h2 : mfderiv I 𝓘(𝕜, E) (extChartAt I x₀) p
      (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y v) = v :=
    DFunLike.congr_fun hAD v
  change mfderiv I 𝓘(𝕜, E) (extChartAt I x₀) p (mfderiv 𝓘(𝕜, E) I (extChartAt I p).symm
    (extChartAt I p p) (mfderiv I 𝓘(𝕜, E) (extChartAt I p) p
      (mfderiv 𝓘(𝕜, E) I (extChartAt I x₀).symm y v))) = v
  rw [h1, h2]


end ManifoldForm
end Manifold
end ManifoldForms
