/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShortEdgeCoefficient.HalfTanhPos

set_option autoImplicit false

/-!
# The outer coefficients of the recurrence near a short edge: `tau_sq`
-/

namespace QOU.TaylorWoodward

noncomputable section

/-- the square of the outer coefficient, exactly -/
theorem tau_sq {x h : ℝ} (hx : 0 < x) (hh : 0 < x + 2 * h) :
    edgeRatio x h ^ 2 = (1 + Real.sinh (h / 2) ^ 2 / (Real.sinh (x / 2) * Real.sinh (x / 2 + h))) *
      (1 + Real.sinh (h / 2) ^ 2 * (2 * Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 + Real.cosh (x / 2 - h / 2) ^ 2) /
        Real.cosh (x / 2) ^ 4) := by
  have p1 : 0 < Real.sinh (x / 2) := Real.sinh_pos_iff.2 (by linarith)
  have p2 : 0 < Real.sinh (x / 2 + h) := Real.sinh_pos_iff.2 (by linarith)
  have p3 := Real.cosh_pos (x / 2)
  have p4 := Real.cosh_pos (x / 2 + h)
  rw [edgeRatio, mul_pow, Real.sq_sqrt (div_pos (halfTanh_pos hx) (halfTanh_pos hh)).le, halfTanh, halfTanh,
    show (x + 2 * h) / 2 = x / 2 + h by ring]
  have e1 : Real.sinh x = 2 * Real.sinh (x / 2) * Real.cosh (x / 2) := by
    rw [← Real.sinh_two_mul]; ring_nf
  have e2 : Real.sinh h = 2 * Real.sinh (h / 2) * Real.cosh (h / 2) := by
    rw [← Real.sinh_two_mul]; ring_nf
  have a1 : Real.sinh (x / 2 + h) = Real.sinh (x / 2) * (Real.cosh (h / 2) ^ 2 + Real.sinh (h / 2) ^ 2) +
      Real.cosh (x / 2) * (2 * Real.sinh (h / 2) * Real.cosh (h / 2)) := by
    rw [Real.sinh_add, ← Real.cosh_two_mul, ← Real.sinh_two_mul]; ring_nf
  have a2 : Real.cosh (x / 2 + h) = Real.cosh (x / 2) * (Real.cosh (h / 2) ^ 2 + Real.sinh (h / 2) ^ 2) +
      Real.sinh (x / 2) * (2 * Real.sinh (h / 2) * Real.cosh (h / 2)) := by
    rw [Real.cosh_add, ← Real.cosh_two_mul, ← Real.sinh_two_mul]; ring_nf
  have k1 := Real.cosh_sq (x / 2)
  have k2 := Real.cosh_sq (h / 2)
  -- the factorisation `sinh x + sinh h = 2 cosh ((x - h) / 2) sinh ((x + h) / 2)`
  have f1 : Real.sinh x + Real.sinh h = 2 * Real.cosh (x / 2 - h / 2) * Real.sinh (x / 2 + h / 2) := by
    rw [e1, e2, Real.cosh_sub, Real.sinh_add]
    linear_combination (-2 * Real.sinh (h / 2) * Real.cosh (h / 2)) * k1 - (2 * Real.sinh (x / 2) * Real.cosh (x / 2)) * k2
  have f2 : Real.sinh (x / 2) * Real.sinh (x / 2 + h) + Real.sinh (h / 2) ^ 2 = Real.sinh (x / 2 + h / 2) ^ 2 := by
    rw [a1, Real.sinh_add]
    linear_combination (-Real.sinh (h / 2) ^ 2) * k1
  have f3 : Real.cosh (x / 2) * Real.cosh (x / 2 + h) = Real.cosh (x / 2 + h / 2) ^ 2 + Real.sinh (h / 2) ^ 2 := by
    rw [a2, Real.cosh_add]
    linear_combination (Real.sinh (h / 2) ^ 2) * k1
  have f4 : Real.cosh (x / 2 - h / 2) * Real.cosh (x / 2 + h / 2) = Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 := by
    rw [Real.cosh_sub, Real.cosh_add]
    linear_combination (Real.sinh (h / 2) ^ 2) * k1 + Real.cosh (x / 2) ^ 2 * k2
  have f5 : (Real.cosh (x / 2) ^ 4 + Real.sinh (h / 2) ^ 2 * (2 * Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 +
      Real.cosh (x / 2 - h / 2) ^ 2)) = Real.cosh (x / 2 - h / 2) ^ 2 * (Real.cosh (x / 2) * Real.cosh (x / 2 + h)) := by
    rw [f3]
    linear_combination (-(Real.cosh (x / 2 - h / 2) * Real.cosh (x / 2 + h / 2)) - Real.cosh (x / 2) ^ 2 -
      Real.sinh (h / 2) ^ 2) * f4
  have g1 : 1 + Real.sinh h / Real.sinh x = 2 * Real.cosh (x / 2 - h / 2) * Real.sinh (x / 2 + h / 2) /
      (2 * Real.sinh (x / 2) * Real.cosh (x / 2)) := by
    rw [← f1, ← e1]
    have : Real.sinh x ≠ 0 := (Real.sinh_pos_iff.2 hx).ne'
    field_simp
  have g2 : 1 + Real.sinh (h / 2) ^ 2 / (Real.sinh (x / 2) * Real.sinh (x / 2 + h)) =
      Real.sinh (x / 2 + h / 2) ^ 2 / (Real.sinh (x / 2) * Real.sinh (x / 2 + h)) := by
    rw [← f2, add_div, div_self (mul_pos p1 p2).ne']
  have g3 : 1 + Real.sinh (h / 2) ^ 2 * (2 * Real.cosh (x / 2) ^ 2 + Real.sinh (h / 2) ^ 2 + Real.cosh (x / 2 - h / 2) ^ 2) /
        Real.cosh (x / 2) ^ 4 = Real.cosh (x / 2 - h / 2) ^ 2 * (Real.cosh (x / 2) * Real.cosh (x / 2 + h)) /
        Real.cosh (x / 2) ^ 4 := by
    rw [← f5, add_div, div_self (by positivity)]
  rw [g1, g2, g3]
  field_simp

end

end QOU.TaylorWoodward
