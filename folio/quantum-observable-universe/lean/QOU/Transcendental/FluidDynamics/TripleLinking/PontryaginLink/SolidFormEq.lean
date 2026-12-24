import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass

/-!
# Pontryagin's invariant of three-component links: `solidForm_eq`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginLink`.

Archimedean step: T2 `solidForm_eq`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma solidForm_eq {v : E3} (h : nrm v = 1) (a b : E3) : 4 * π * solidForm v a b = vol3 (qI v) (qI a) (qI b) := by
  rw [qI_apply, qI_apply, qI_apply, vol3_quatI, solidForm, bsK, h, inv_one, one_pow, mul_one, smul_dotProduct, smul_eq_mul, ← mul_assoc,
    mul_inv_cancel₀ (by positivity), one_mul]

end QOU.TripleLinking
