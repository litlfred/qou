import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenCompSmul

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `IsEigen.add_smul`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- Eigenfunctions for one eigenvalue form a linear space. -/
theorem IsEigen.add_smul {l : ℝ} {f f' : ℍ → ℝ} (hf : IsEigen l f) (hf' : IsEigen l f') (c : ℝ) :
    IsEigen l fun z => f z + c * f' z := by
  have h2 : ∀ z : ℍ, ContDiffAt ℝ 2 (c • fun z : ℂ => f' (ofComplex z)) z := fun z =>
    (hf'.contDiffAt z).const_smul c
  refine ⟨hf.1.add (contDiffOn_const.mul hf'.1), fun z => ?_⟩
  have h1 : (fun w : ℂ => f (ofComplex w) + c * f' (ofComplex w)) =
      (fun w : ℂ => f (ofComplex w)) + c • fun w : ℂ => f' (ofComplex w) := rfl
  rw [h1, ContDiffAt.laplacian_add (hf.contDiffAt z) (h2 z),
    InnerProductSpace.laplacian_smul c (hf'.contDiffAt z), smul_eq_mul]
  linear_combination hf.2 z + c * hf'.2 z

end MathlibExt.UpperHalfPlaneWall
