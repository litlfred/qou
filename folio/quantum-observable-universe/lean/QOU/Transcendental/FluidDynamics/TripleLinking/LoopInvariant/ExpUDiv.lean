import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.Defs

/-!
# The integer `ζ` of a loop in the complement of two curves: `expU_div`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant`.

Archimedean step: T2 `expU_div`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma expU_div {f : E3 → ℍ[ℝ]} (hf : ∀ x, IsUI (f x)) (z : E3) (a u v : Fin 3 → ℤ) (q p : ℤ) :
    expU hf z (Multiplicative.ofAdd a) * (expU hf z (Multiplicative.ofAdd u) ^ q * expU hf z (Multiplicative.ofAdd v) ^ p)⁻¹ =
      expU hf z (Multiplicative.ofAdd (a - (q • u + p • v))) := by
  rw [ofAdd_sub, ofAdd_add, ofAdd_zsmul, ofAdd_zsmul, map_div, map_mul, map_zpow, map_zpow, div_eq_mul_inv]

end QOU.TripleLinking
