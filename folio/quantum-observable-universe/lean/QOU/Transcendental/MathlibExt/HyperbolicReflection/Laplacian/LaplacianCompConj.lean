import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.LaplacianComp

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `laplacian_comp_conj`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- The Laplacian of a composition with complex conjugation. -/
theorem laplacian_comp_conj {f : ℂ → ℝ} {z : ℂ} (hf : ContDiffAt ℝ 2 f (Complex.conjCLE z)) :
    InnerProductSpace.laplacian (f ∘ Complex.conjCLE) z =
      InnerProductSpace.laplacian f (Complex.conjCLE z) := by
  have hA : ∀ᶠ w in nhds z, HasFDerivAt (Complex.conjCLE : ℂ → ℂ) (Complex.conjCLE : ℂ →L[ℝ] ℂ) w :=
    Filter.Eventually.of_forall fun w => Complex.conjCLE.hasFDerivAt
  have hA' : ∀ e, HasFDerivAt (fun _ : ℂ => (Complex.conjCLE : ℂ →L[ℝ] ℂ) e) (0 : ℂ →L[ℝ] ℂ) z :=
    fun e => hasFDerivAt_const _ _
  have hc : ContDiffAt ℝ 2 (Complex.conjCLE : ℂ → ℂ) z := Complex.conjCLE.contDiff.contDiffAt
  rw [laplacian_eq, laplacian_eq, fderiv_fderiv_comp hf hc hA 1 (hA' 1),
    fderiv_fderiv_comp hf hc hA Complex.I (hA' Complex.I)]
  simp

end MathlibExt.UpperHalfPlaneWall
