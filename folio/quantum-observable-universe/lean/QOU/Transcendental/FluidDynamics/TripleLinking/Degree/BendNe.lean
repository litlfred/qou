import QOU.Transcendental.FluidDynamics.TripleLinking.Degree.Defs

/-!
# The degrees of the characteristic map of a three-component link: `bend_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Degree`.

Archimedean step: T2 `bend_ne`

-- Ref: [dgkmsv2009] Theorem A, first statement, and §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

lemma bend_ne (τ : ℝ) {A B : E3} (h : A ≠ B) : bendMap (τ, A, B) ≠ 0 := fun e => by
  have h1 : (A - B) ⬝ᵥ bendMap (τ, A, B) = (A - B) ⬝ᵥ (A - B) := by
    simp [bendMap, dotProduct, crossProduct, Fin.sum_univ_three]; ring
  rw [e, dotProduct_zero] at h1
  exact (self_dot_pos (sub_ne_zero.2 h)).ne h1

end QOU.TripleLinking
