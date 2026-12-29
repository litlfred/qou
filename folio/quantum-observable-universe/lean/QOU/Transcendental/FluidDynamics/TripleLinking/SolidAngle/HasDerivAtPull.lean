import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.HasDerivAtTrip
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.HasFDerivAtBsK
import QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle.HasFDerivAtFderiv

/-!
# The solid angle form along a map: `hasDerivAt_pull`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SolidAngle`.

Archimedean step: T2 `hasDerivAt_pull`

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

/-- The derivative of the pulled back form along a path. -/
lemma hasDerivAt_pull {p : ℝ → L} {u : L} {s : ℝ} (hp : HasDerivAt p u s) (h0 : Φ (p s) ≠ 0) (v w : L) :
    HasDerivAt (fun s => pull Φ (p s) v w) (dpull Φ (p s) u v w) s := by
  have h1 : HasDerivAt (fun s => Φ (p s)) (fderiv ℝ Φ (p s) u) s :=
    (hΦ.differentiable two_ne_zero (p s)).hasFDerivAt.comp_hasDerivAt s hp
  have h2 : HasDerivAt (fun s => bsK (Φ (p s))) (dK (Φ (p s)) (fderiv ℝ Φ (p s) u)) s :=
    HasFDerivAt.comp_hasDerivAt (l := bsK) (l' := dK (Φ (p s))) s (hasFDerivAt_bsK h0).differentiableAt.hasFDerivAt h1
  have h3 : ∀ c : L, HasDerivAt (fun s => fderiv ℝ Φ (p s) c) (fderiv ℝ (fderiv ℝ Φ) (p s) u c) s := fun c =>
    ((hasFDerivAt_fderiv hΦ (p s)).comp_hasDerivAt s hp).clm_apply (hasDerivAt_const s c) |>.congr_deriv (by simp)
  exact hasDerivAt_trip h2 (h3 v) (h3 w)

end Pull

end QOU.TripleLinking
