import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer

/-!
# The degree of maps of the 3-torus into the 3-sphere: `pDer_comm`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `pDer_comm`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma pDer_comm {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {f : E3 → F} (hf : ContDiff ℝ 2 f) (i j : Fin 3) (x : E3) :
    pDer (pDer f i) j x = pDer (pDer f j) i x := by
  have hd : DifferentiableAt ℝ (fderiv ℝ f) x := (hf.fderiv_right (m := 1) (by norm_num)).differentiable one_ne_zero x
  have e : ∀ i j, pDer (pDer f i) j x = fderiv ℝ (fderiv ℝ f) x (Pi.single j 1) (Pi.single i 1) := fun i j => by
    have := (hd.hasFDerivAt.clm_apply (hasFDerivAt_const (Pi.single i (1 : ℝ) : E3) x)).fderiv
    show fderiv ℝ (fun y => fderiv ℝ f y (Pi.single i 1)) x _ = _
    rw [this]; simp
  rw [e, e]
  exact ((hf.contDiffAt (x := x)).isSymmSndFDerivAt (by simp)) _ _

end QOU.TripleLinking
