import QOU.Transcendental.MathlibExt.Dbar.Comp
import QOU.Transcendental.MathlibExt.Dbar.InChart
import Mathlib.Geometry.Manifold.IsManifold.Basic
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
# The Cauchy–Riemann operator in two charts

At a point of two charts of a complex curve the operators `dbarIn` differ by one factor, the same for
all functions.

Archimedean step: T3 exists_dbarIn_eq_mul

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Filter Topology
open scoped Manifold ContDiff

namespace MathlibExt.Dbar

/-- **Change of chart.** There is `a` with `dbarIn e' f x = a * dbarIn e f x` for every `f` that is
real differentiable at `x`. -/
theorem exists_dbarIn_eq_mul {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]
    [IsManifold 𝓘(ℂ) ω M] {e e' : OpenPartialHomeomorph M ℂ} (he : e ∈ atlas ℂ M)
    (he' : e' ∈ atlas ℂ M) {x : M} (hx : x ∈ e.source) (hx' : x ∈ e'.source) :
    ∃ a : ℂ, ∀ f : M → ℂ, DifferentiableAt ℝ (fun z => f (e.symm z)) (e x) →
      dbarIn e' f x = a * dbarIn e f x := by
  have h := HasGroupoid.compatible (G := contDiffGroupoid ω 𝓘(ℂ)) he' he
  rw [contDiffGroupoid, mem_groupoid_of_pregroupoid] at h
  have h1 : ContDiffOn ℂ ω (e'.symm ≫ₕ e) (e'.symm ≫ₕ e).source := by
    simpa [contDiffPregroupoid] using h.1
  have hinv : e'.symm (e' x) = x := e'.left_inv hx'
  have hmem : e' x ∈ (e'.symm ≫ₕ e).source := by
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨e'.map_source hx', by simpa [hinv] using hx⟩
  have hτ : DifferentiableAt ℂ (e'.symm ≫ₕ e) (e' x) :=
    (h1.contDiffAt ((e'.symm ≫ₕ e).open_source.mem_nhds hmem)).differentiableAt (by simp)
  have hval : (e'.symm ≫ₕ e) (e' x) = e x := by simp [hinv]
  refine ⟨starRingEnd ℂ (deriv (e'.symm ≫ₕ e) (e' x)), fun f hf => ?_⟩
  have h2 := dbar_comp (f := fun z => f (e.symm z)) hτ (by rwa [hval])
  rw [hval] at h2
  rw [dbarIn, dbarIn, ← h2, dbar, dbar]
  have h3 : (fun z => f (e'.symm z)) =ᶠ[𝓝 (e' x)] fun z => f (e.symm ((e'.symm ≫ₕ e) z)) := by
    filter_upwards [(e'.symm ≫ₕ e).open_source.mem_nhds hmem] with z hz
    rw [OpenPartialHomeomorph.trans_source] at hz
    simp [e.left_inv hz.2]
  rw [h3.fderiv_eq]

end MathlibExt.Dbar
