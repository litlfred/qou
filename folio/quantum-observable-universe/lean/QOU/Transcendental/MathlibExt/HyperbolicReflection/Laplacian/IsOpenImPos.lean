import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.LaplacianCompConj

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `isOpen_im_pos`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- A function on the upper half-plane is twice differentiable and an eigenfunction of
`-y² (∂²/∂x² + ∂²/∂y²)`. -/
def IsEigen (l : ℝ) (f : ℍ → ℝ) : Prop :=
  ContDiffOn ℝ 2 (fun z : ℂ => f (ofComplex z)) {z | 0 < z.im} ∧
    ∀ z : ℍ, -(z.im ^ 2) * InnerProductSpace.laplacian (fun w : ℂ => f (ofComplex w)) (z : ℂ) =
      l * f z

/-- The upper half-plane is open. -/
theorem isOpen_im_pos : IsOpen {z : ℂ | 0 < z.im} :=
  isOpen_lt continuous_const Complex.continuous_im

end MathlibExt.UpperHalfPlaneWall
