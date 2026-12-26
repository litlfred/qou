import QOU.Transcendental.HyperbolicVolume.Approximation.LiftHPtOf

set_option autoImplicit false

/-!
# Exhausting ideal tetrahedra by finite simplices: `Bf_liftB_pos`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Approximation`.

Archimedean step: T3 `Bf_liftB_pos`
-/

open MeasureTheory Set Complex QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume

theorem Bf_liftB_pos {b b' : Option ℂ} (h : b ≠ b') : 0 < Bf (liftB b) (liftB b') := by
  cases b with
  | none =>
    cases b' with
    | none => exact absurd rfl h
    | some z' => simp [Bf, liftB]
  | some z =>
    cases b' with
    | none => simp [Bf, liftB]
    | some z' =>
      have hz : z - z' ≠ 0 := sub_ne_zero.2 (fun e => h (by rw [e]))
      have := Complex.normSq_pos.2 hz
      simp only [Bf, liftB, mul_one, sq_norm_eq]
      rw [Complex.normSq_apply, sub_re, sub_im] at this
      nlinarith

end QOU.HyperbolicVolume
