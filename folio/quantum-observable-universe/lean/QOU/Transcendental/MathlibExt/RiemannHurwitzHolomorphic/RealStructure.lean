import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Geometry.Manifold.IsManifold.Basic

/-!
# A Riemann surface is a smooth real surface

A one-dimensional complex manifold with holomorphic transition maps is, with the same charts, a smooth
manifold over the real numbers (`isManifold_real`): holomorphic functions on open sets are smooth.

Archimedean step: T3 isManifold_real
-/

set_option autoImplicit false

namespace MathlibExt.RiemannHurwitzHolomorphic

open Set Manifold ContDiff

/-- **A Riemann surface is a smooth real surface**, with the same charts. -/
theorem isManifold_real (Y : Type*) [TopologicalSpace Y] [ChartedSpace ℂ Y] [IsManifold 𝓘(ℂ) 1 Y] :
    IsManifold 𝓘(ℝ, ℂ) ∞ Y := by
  refine isManifold_of_contDiffOn _ _ _ fun e e' he he' => ?_
  have h : e.symm ≫ₕ e' ∈ contDiffGroupoid 1 𝓘(ℂ) := HasGroupoid.compatible he he'
  have h1 : ContDiffOn ℂ 1 (e.symm ≫ₕ e') (e.symm ≫ₕ e').source := by
    have := (mem_groupoid_of_pregroupoid.1 h).1
    simpa [contDiffPregroupoid] using this
  have h2 : ContDiffOn ℂ ∞ (e.symm ≫ₕ e') (e.symm ≫ₕ e').source :=
    (h1.differentiableOn (by simp)).contDiffOn (e.symm ≫ₕ e').open_source
  simpa using h2.restrict_scalars ℝ

end MathlibExt.RiemannHurwitzHolomorphic
