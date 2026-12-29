import QOU.Transcendental.MathlibExt.HyperbolicReflection.Distance.DistSmul
import Mathlib.Analysis.InnerProductSpace.Laplacian
import Mathlib.Analysis.Complex.UpperHalfPlane.Topology
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars

/-!
# The hyperbolic Laplacian commutes with Möbius transformations and reflections

Archimedean step: T3 `fderiv_fderiv_comp`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- The second derivative of a composition, in a fixed direction. -/
theorem fderiv_fderiv_comp {f : ℂ → ℝ} {φ : ℂ → ℂ} {A : ℂ → ℂ →L[ℝ] ℂ} {z : ℂ}
    (hf : ContDiffAt ℝ 2 f (φ z)) (hφ : ContDiffAt ℝ 2 φ z)
    (hA : ∀ᶠ w in nhds z, HasFDerivAt φ (A w) w) (e : ℂ) {A' : ℂ →L[ℝ] ℂ}
    (hA' : HasFDerivAt (fun w => A w e) A' z) :
    fderiv ℝ (fderiv ℝ (f ∘ φ)) z e e =
      fderiv ℝ (fderiv ℝ f) (φ z) (A z e) (A z e) + fderiv ℝ f (φ z) (A' e) := by
  have hcomp : ContDiffAt ℝ 2 (f ∘ φ) z := hf.comp z hφ
  have d1 : DifferentiableAt ℝ (fderiv ℝ (f ∘ φ)) z :=
    (hcomp.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have d2 : DifferentiableAt ℝ (fderiv ℝ f) (φ z) :=
    (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have e1 : fderiv ℝ (fderiv ℝ (f ∘ φ)) z e e =
      fderiv ℝ (fun w => fderiv ℝ (f ∘ φ) w e) z e := by
    have := (d1.hasFDerivAt.clm_apply (hasFDerivAt_const e z)).fderiv
    rw [this]; simp
  have e2 : (fun w => fderiv ℝ (f ∘ φ) w e) =ᶠ[nhds z] fun w => fderiv ℝ f (φ w) (A w e) := by
    have h1 : ∀ᶠ w in nhds z, ContDiffAt ℝ 2 f (φ w) :=
      hφ.continuousAt.eventually (hf.eventually (by simp))
    filter_upwards [h1, hA] with w hw hw'
    rw [((hw.differentiableAt (by norm_num)).hasFDerivAt.comp w hw').fderiv]
    rfl
  rw [e1, e2.fderiv_eq]
  have h2 : HasFDerivAt (fun w => fderiv ℝ f (φ w))
      ((fderiv ℝ (fderiv ℝ f) (φ z)).comp (A z)) z :=
    d2.hasFDerivAt.comp z hA.self_of_nhds
  rw [(h2.clm_apply hA').fderiv]
  simp [add_comm]

end MathlibExt.UpperHalfPlaneWall
