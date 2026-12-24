import QOU.Transcendental.HyperbolicVolume.Moebius.LiftHSmulH

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `eq_of_liftH_ray`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `eq_of_liftH_ray`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- Two points whose lifts are on one ray are equal. -/
theorem eq_of_liftH_ray {p q : H3} {Y : ℝ × ℂ × ℝ} {r r' : ℝ}
    (hp : liftH p = r • Y) (hq : liftH q = r' • Y) : p = q := by
  have h3 : r * Y.2.2 = r' * Y.2.2 := by
    have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hp
    have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hq
    simp only [liftH, Prod.smul_snd, smul_eq_mul] at a b; linarith
  have hY : Y.2.2 ≠ 0 := by
    intro h; have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hp
    simp only [liftH, Prod.smul_snd, smul_eq_mul, h, mul_zero] at a; exact one_ne_zero a
  have hr : r = r' := mul_right_cancel₀ hY h3
  rw [hr, ← hq] at hp
  have hz := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.1) hp
  have ht := congrArg (fun Z : ℝ × ℂ × ℝ => Z.1) hp
  simp only [liftH] at hz ht
  rw [hz] at ht
  have : p.t ^ 2 = q.t ^ 2 := by linarith
  have hpt := p.pos; have hqt := q.pos
  exact H3.ext hz (by nlinarith [sq_nonneg (p.t - q.t), sq_nonneg (p.t + q.t)])

end QOU.HyperbolicVolume
