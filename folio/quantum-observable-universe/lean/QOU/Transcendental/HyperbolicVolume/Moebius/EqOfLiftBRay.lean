import QOU.Transcendental.HyperbolicVolume.Moebius.LiftBSmulB

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `eq_of_liftB_ray`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `eq_of_liftB_ray`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem eq_of_liftB_ray {b b' : Option ℂ} {Y : ℝ × ℂ × ℝ} {r r' : ℝ} (hr : 0 < r) (hr' : 0 < r')
    (hb : liftB b = r • Y) (hb' : liftB b' = r' • Y) : b = b' := by
  cases b with
  | none =>
    cases b' with
    | none => rfl
    | some z =>
      have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb
      have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb'
      simp only [liftB, Prod.smul_snd, smul_eq_mul] at a b
      have : Y.2.2 = 0 := by
        rcases mul_eq_zero.1 a.symm with h | h
        · exact absurd h hr.ne'
        · exact h
      rw [this, mul_zero] at b; exact absurd b one_ne_zero
  | some z =>
    cases b' with
    | none =>
      have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb
      have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb'
      simp only [liftB, Prod.smul_snd, smul_eq_mul] at a b
      have : Y.2.2 = 0 := by
        rcases mul_eq_zero.1 b.symm with h | h
        · exact absurd h hr'.ne'
        · exact h
      rw [this, mul_zero] at a; exact absurd a one_ne_zero
    | some z' =>
      have a := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb
      have b := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.2) hb'
      have c := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.1) hb
      have d := congrArg (fun Z : ℝ × ℂ × ℝ => Z.2.1) hb'
      simp only [liftB, Prod.smul_snd, smul_eq_mul] at a b c d
      have hrr : r = r' := by
        have hY : Y.2.2 ≠ 0 := fun h => by rw [h, mul_zero] at a; exact one_ne_zero a
        exact mul_right_cancel₀ hY (a.symm.trans b)
      rw [c, d, hrr]

end QOU.HyperbolicVolume
