import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsOpenImPos

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `IsEigen.contDiffAt`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- An eigenfunction is twice differentiable at every point. -/
theorem IsEigen.contDiffAt {l : ℝ} {f : ℍ → ℝ} (hf : IsEigen l f) (z : ℍ) :
    ContDiffAt ℝ 2 (fun z : ℂ => f (ofComplex z)) z :=
  hf.1.contDiffAt (isOpen_im_pos.mem_nhds z.im_pos)

end MathlibExt.UpperHalfPlaneWall
