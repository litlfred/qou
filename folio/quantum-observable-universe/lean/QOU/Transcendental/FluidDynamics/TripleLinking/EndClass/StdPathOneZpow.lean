import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Defs

/-!
# The end of a lift determines the degrees of the loop: `stdPath_one_zpow`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `stdPath_one_zpow`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdPath_one_zpow (j : Fin 3) (n : ℤ) (x : E3) : (((stdUPath j).1 (1, x) ^ n : UQ) : ℍ[ℝ]) = rotIQ (-(2 * π * (n * x j))) := by
  let φ : Multiplicative ℝ →* UQ := MonoidHom.mk' (fun θ => toUQ (rotIQ θ.toAdd) (norm_rI _)) fun a b => Subtype.ext (rI_add _ _).symm
  have e : (stdUPath j).1 (1, x) = φ (Multiplicative.ofAdd (-(2 * π * x j))) := Subtype.ext (stdW_one _ (by norm_num))
  rw [e, ← map_zpow, ← ofAdd_zsmul]
  show rotIQ _ = _
  congr 1
  simp only [toAdd_ofAdd, zsmul_eq_mul]; ring

end QOU.TripleLinking
