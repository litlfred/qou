import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.NormQF
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.PDerClm

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `deg3_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `deg3_eq`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- The quaternion form of the degree of a map to the 3-sphere. -/
lemma deg3_eq {w : E3 → S3} (hw : ContDiff ℝ 1 fun x => (w x).v) : deg3 w = sphDeg fun x => qF (w x).v := by
  have h1 : ∀ x, ‖qF (w x).v‖ = 1 := fun x => by rw [norm_qF, (w x).norm_v]
  have hc : ContDiff ℝ 1 fun x => qF (w x).v := qF.contDiff.comp hw
  rw [deg3, sphDeg]
  congr 1
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  have n := normSq_coord (qF (w x).v)
  rw [h1] at n
  have e : ∀ i, qF (w x).v * logL (fun x => qF (w x).v) i x = qF (pDer (fun x => (w x).v) i x) := fun i => by
    rw [logL, ← mul_assoc, mul_star_self_of_norm (h1 x), one_mul]
    exact pDer_clm qF (hw.differentiable one_ne_zero x) i
  have := vol3_eq_detF (f := qF (w x).v) (by rw [← n]; norm_num) (isIm_logL hc h1 0 x) (isIm_logL hc h1 1 x) (isIm_logL hc h1 2 x)
  simp only [e] at this
  exact this

end QOU.TripleLinking
