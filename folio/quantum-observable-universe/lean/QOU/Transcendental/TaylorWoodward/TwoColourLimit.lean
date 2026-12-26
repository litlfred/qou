/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LevelLimits
import QOU.Transcendental.TaylorWoodward.QuantumFactorialPos

set_option autoImplicit false

/-!
# The limit of `r(k) / √([k x + 1] [k y + 1])`
-/

namespace QOU.TaylorWoodward

open Filter Topology MathlibExt.QuantumSixJ

/-- `r(k) √(1 / ([k x + 1] [k y + 1]))` -/
theorem tendsto_two {r : ℝ} (hr : 2 < r) {x y : ℕ} (hx : x ≠ 0) (hy : y ≠ 0) :
    Tendsto (fun k : ℕ => level r k / √(
      qInt (Real.exp (Real.pi / level r k) + (Real.exp (Real.pi / level r k))⁻¹) (k * x + 1) *
      qInt (Real.exp (Real.pi / level r k) + (Real.exp (Real.pi / level r k))⁻¹) (k * y + 1))) atTop
      (𝓝 (Real.pi / √(Real.sinh (Real.pi * x / (r - 2)) * Real.sinh (Real.pi * y / (r - 2))))) := by
  have p : ∀ {z : ℕ}, z ≠ 0 → 0 < Real.sinh (Real.pi * z / (r - 2)) := fun {z} hz =>
    Real.sinh_pos_iff.2 (div_pos (mul_pos Real.pi_pos (Nat.cast_pos.2 (Nat.pos_of_ne_zero hz))) (by linarith))
  have h1 := (Real.continuous_sinh.tendsto _).comp ((level_limits hr).2.1 x)
  have h2 := (Real.continuous_sinh.tendsto _).comp ((level_limits hr).2.1 y)
  have h3 := (Real.continuous_sqrt.tendsto _).comp (h1.mul h2)
  refine (((level_limits hr).2.2).div h3 (Real.sqrt_pos.2 (mul_pos (p hx) (p hy))).ne').congr fun k => ?_
  have ht : 0 < Real.pi / level r k := div_pos Real.pi_pos ((MathlibExt.level_pos hr k : 0 < level r k))
  have hs := Real.sinh_pos_iff.2 ht
  simp only [Function.comp, ← qInt_mul_sinh]
  set A := qInt (Real.exp (Real.pi / level r k) + (Real.exp (Real.pi / level r k))⁻¹) (k * x + 1)
  set B := qInt (Real.exp (Real.pi / level r k) + (Real.exp (Real.pi / level r k))⁻¹) (k * y + 1)
  have hA : 0 < A := (qInt_qFact_pos ht _).1
  have hB : 0 < B := (qInt_qFact_pos ht _).1
  simp only [Pi.div_apply, Function.comp]
  rw [show ∀ S : ℝ, A * S * (B * S) = A * B * S ^ 2 by intro S; ring,
    Real.sqrt_mul (mul_pos hA hB).le, Real.sqrt_sq hs.le, mul_div_mul_right _ _ hs.ne']

end QOU.TaylorWoodward
