import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.SelfDotPos

/-!
# The solid angle form along a map: `contDiffOn_bsK`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `contDiffOn_bsK`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

lemma contDiffOn_bsK : ContDiffOn ℝ 1 bsK {z : E3 | z ≠ 0} := by
  have e : bsK = fun w => ((4 * π)⁻¹ * (√(w ⬝ᵥ w))⁻¹ ^ 3) • w := funext fun w => by
    rw [bsK, ← nrm_sq, Real.sqrt_sq (nrm_nonneg w)]
  rw [e]
  intro z hz
  have h0 : z ⬝ᵥ z ≠ 0 := (self_dot_pos hz).ne'
  have h1 : ContDiffAt ℝ 1 (fun w : E3 => w ⬝ᵥ w) z := by
    simp only [dotProduct]; fun_prop
  have h2 : ContDiffAt ℝ 1 (fun w : E3 => √(w ⬝ᵥ w)) z := h1.sqrt h0
  exact ((contDiffAt_const.mul ((h2.inv (Real.sqrt_ne_zero'.2 (self_dot_pos hz))).pow 3)).smul
    contDiffAt_id).contDiffWithinAt

end QOU.TripleLinking
