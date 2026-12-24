import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.QFApply

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `norm_qF`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `norm_qF`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma norm_qF (x : E4) : ‖qF x‖ = ‖x‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  rw [normSq_coord, EuclideanSpace.norm_sq_eq, Fin.sum_univ_four]
  simp [qF_apply, quatF]

end QOU.TripleLinking
