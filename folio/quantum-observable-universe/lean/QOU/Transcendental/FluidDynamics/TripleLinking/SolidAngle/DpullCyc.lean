import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.DKCyc
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs

/-!
# The solid angle form along a map: `dpull_cyc`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `dpull_cyc`

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

variable {L : Type*} [NormedAddCommGroup L] [NormedSpace ℝ L]

section Pull

variable {Φ : L → E3} (hΦ : ContDiff ℝ 2 Φ)

include hΦ

/-- The pulled back form is closed. -/
lemma dpull_cyc {P : L} (h0 : Φ P ≠ 0) (u v w : L) : dpull Φ P u v w + dpull Φ P v w u + dpull Φ P w u v = 0 := by
  have hs : ∀ a b : L, fderiv ℝ (fderiv ℝ Φ) P a b = fderiv ℝ (fderiv ℝ Φ) P b a := fun a b =>
    (hΦ.contDiffAt.isSymmSndFDerivAt (by simp)).eq a b
  have h1 := dK_cyc h0 (fderiv ℝ Φ P u) (fderiv ℝ Φ P v) (fderiv ℝ Φ P w)
  have h2 : ∀ a b : E3, bsK (Φ P) ⬝ᵥ (a ⨯₃ b) = -(bsK (Φ P) ⬝ᵥ (b ⨯₃ a)) := fun a b => by
    rw [← cross_anticomm, dotProduct_neg]
  unfold dpull
  rw [hs v u, hs w u, hs w v, h2 (fderiv ℝ Φ P v) (fderiv ℝ (fderiv ℝ Φ) P u w),
    h2 (fderiv ℝ Φ P w) (fderiv ℝ (fderiv ℝ Φ) P u v), h2 (fderiv ℝ Φ P u) (fderiv ℝ (fderiv ℝ Φ) P v w)]
  linarith

end Pull

end QOU.TripleLinking
