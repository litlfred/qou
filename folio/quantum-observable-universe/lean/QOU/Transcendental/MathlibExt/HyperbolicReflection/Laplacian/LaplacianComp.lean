import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.LaplacianEq

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `laplacian_comp`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- The Laplacian of a composition with a holomorphic function. -/
theorem laplacian_comp {f : ℂ → ℝ} {φ d : ℂ → ℂ} {d' z : ℂ} (hf : ContDiffAt ℝ 2 f (φ z))
    (hφ : ContDiffAt ℝ 2 φ z) (hd : ∀ᶠ w in nhds z, HasDerivAt φ (d w) w)
    (hd' : HasDerivAt d d' z) : InnerProductSpace.laplacian (f ∘ φ) z =
      Complex.normSq (d z) * InnerProductSpace.laplacian f (φ z) := by
  let A : ℂ → ℂ →L[ℝ] ℂ := fun w => (ContinuousLinearMap.toSpanSingleton ℂ (d w)).restrictScalars ℝ
  have hA : ∀ᶠ w in nhds z, HasFDerivAt φ (A w) w := by
    filter_upwards [hd] with w hw
    exact hw.hasFDerivAt.restrictScalars ℝ
  have hA' : ∀ e, HasFDerivAt (fun w => A w e)
      ((ContinuousLinearMap.toSpanSingleton ℂ (e * d')).restrictScalars ℝ : ℂ →L[ℝ] ℂ) z := by
    intro e
    exact (hd'.const_mul e).hasFDerivAt.restrictScalars ℝ
  rw [laplacian_eq, laplacian_eq, fderiv_fderiv_comp hf hφ hA 1 (hA' 1),
    fderiv_fderiv_comp hf hφ hA Complex.I (hA' Complex.I)]
  set H := fderiv ℝ (fderiv ℝ f) (φ z)
  set G := fderiv ℝ f (φ z)
  have a1 : A z 1 = (d z).re • (1 : ℂ) + (d z).im • Complex.I := by
    apply Complex.ext <;> simp [A]
  have a2 : A z Complex.I = (-(d z).im) • (1 : ℂ) + (d z).re • Complex.I := by
    apply Complex.ext <;> simp [A]
  have a3 : G (((ContinuousLinearMap.toSpanSingleton ℂ (Complex.I * d')).restrictScalars ℝ :
      ℂ →L[ℝ] ℂ) Complex.I) = -G (((ContinuousLinearMap.toSpanSingleton ℂ (1 * d')).restrictScalars
        ℝ : ℂ →L[ℝ] ℂ) 1) := by
    rw [← map_neg]
    congr 1
    simp [← mul_assoc]
  rw [a3, a1, a2]
  simp only [map_add, map_smul, ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    smul_eq_mul, Complex.normSq_apply]
  ring

end MathlibExt.UpperHalfPlaneWall
