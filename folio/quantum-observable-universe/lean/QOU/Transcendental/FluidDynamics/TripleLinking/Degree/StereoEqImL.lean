import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `stereo_eq_imL`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `stereo_eq_imL`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma stereo_eq_imL (p x : S3) : (1 - dotF (WithLp.ofLp p.v) (WithLp.ofLp x.v)) ≠ 0 →
    (1 - dotF (WithLp.ofLp p.v) (WithLp.ofLp x.v)) • stereo p x = imL (WithLp.ofLp p.v) (WithLp.ofLp x.v) := fun h => by
  have e : inner ℝ p.v x.v = dotF (WithLp.ofLp p.v) (WithLp.ofLp x.v) := (dot4_eq _ _).symm
  ext i
  rw [Pi.smul_apply, stereo, e, smul_eq_mul, mul_div_cancel₀ _ h]
  fin_cases i <;> simp [comp, imL] <;> ring

end QOU.TripleLinking
