/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TwoColourLimit

set_option autoImplicit false

/-!
# The limit of `√(r(k) / [k x + 1])`
-/

namespace QOU.TaylorWoodward

open Filter Topology MathlibExt.QuantumSixJ

/-- `√(r(k) / [k x + 1])` -/
theorem tendsto_one {r : ℝ} (hr : 2 < r) {x : ℕ} (hx : x ≠ 0) :
    Tendsto (fun k : ℕ => √(level r k) / √(
      qInt (Real.exp (Real.pi / level r k) + (Real.exp (Real.pi / level r k))⁻¹) (k * x + 1))) atTop
      (𝓝 (√Real.pi / √(Real.sinh (Real.pi * x / (r - 2))))) := by
  have h := (Real.continuous_sqrt.tendsto _).comp (tendsto_two hr hx hx)
  have p : 0 < Real.sinh (Real.pi * x / (r - 2)) :=
    Real.sinh_pos_iff.2 (div_pos (mul_pos Real.pi_pos (Nat.cast_pos.2 (Nat.pos_of_ne_zero hx))) (by linarith))
  rw [Real.sqrt_mul_self p.le, Real.sqrt_div Real.pi_pos.le] at h
  refine h.congr fun k => ?_
  have ht : 0 < Real.pi / level r k := div_pos Real.pi_pos ((MathlibExt.level_pos hr k : 0 < level r k))
  have hl : 0 ≤ level r k := (MathlibExt.level_pos hr k).le
  simp only [Function.comp]
  rw [Real.sqrt_mul_self ((qInt_qFact_pos ht _).1).le, Real.sqrt_div hl]

end QOU.TaylorWoodward
