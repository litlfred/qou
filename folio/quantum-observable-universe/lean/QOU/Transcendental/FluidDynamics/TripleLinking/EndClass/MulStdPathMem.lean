import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.StdPathOneZpow
import QOU.Transcendental.FluidDynamics.TripleLinking.EndClass.Structure

/-!
# The end of a lift determines the degrees of the loop: `mul_stdPath_mem`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.EndClass`.

Archimedean step: T2 `mul_stdPath_mem`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma mul_stdPath_mem {j : Fin 3} {y : pathGroup fun _ => ui} {n : ℤ} (h0 : ∀ x, y.1 (0, x) = 1)
    (h1 : ∀ x, (y.1 (1, x) : ℍ[ℝ]) = rotIQ (2 * π * (n * x j))) : y * stdUPath j ^ n ∈ loopGroup fun _ => ui := by
  have co : ∀ q, (stdUPath j ^ n).1 q = (stdUPath j).1 q ^ n := fun q => rfl
  refine ⟨fun x => ?_, fun x => Subtype.ext ?_⟩
  · show y.1 (0, x) * (stdUPath j ^ n).1 (0, x) = 1
    have : (stdUPath j).1 (0, x) = 1 := Subtype.ext (stdW_zero _ (by norm_num))
    rw [h0, co, this, one_zpow, one_mul]
  · show (y.1 (1, x) : ℍ[ℝ]) * ((stdUPath j ^ n).1 (1, x) : ℍ[ℝ]) = 1
    rw [h1, co, stdPath_one_zpow, rI_add, add_neg_cancel, rI_zero]

end QOU.TripleLinking
