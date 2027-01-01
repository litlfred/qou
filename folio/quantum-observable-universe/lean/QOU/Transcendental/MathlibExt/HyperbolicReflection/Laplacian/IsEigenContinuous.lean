import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenAddSmul

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `IsEigen.continuous`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- An eigenfunction is continuous. -/
theorem IsEigen.continuous {l : ℝ} {f : ℍ → ℝ} (hf : IsEigen l f) : Continuous f := by
  have h1 : f = (fun z : ℂ => f (ofComplex z)) ∘ ((↑) : ℍ → ℂ) := by
    ext1 z; simp [ofComplex_apply]
  rw [h1, continuous_iff_continuousAt]
  intro z
  exact (hf.contDiffAt z).continuousAt.comp continuous_coe.continuousAt

end MathlibExt.UpperHalfPlaneWall
