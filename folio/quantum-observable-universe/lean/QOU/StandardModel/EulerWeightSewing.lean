/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring

/-!
# The Euler weight is forced by sewing

An amplitude `λ^χ μ^n` on surfaces of genus `g` with `n` boundary circles, `χ = 2 − 2g − n`, with values in a
commutative group (the units of a commutative ring), that is `1` on the cylinder and `D` on the pair of pants, is
`D^{−χ}` on every surface. The pairs `(λ, μ)` are `(μ D⁻¹, μ)` with `μ² = 1`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.EulerWeightSewing

variable {G : Type*} [CommGroup G]

/-- The Euler characteristic of the surface of genus `g` with `n` boundary circles. -/
def chi (g n : ℕ) : ℤ := 2 - 2 * g - n

/-- The amplitude. -/
def amp (l m : G) (g n : ℕ) : G := l ^ chi g n * m ^ n

/-- The solutions of the two conditions. -/
theorem conditions_iff (l m D : G) : (amp l m 0 2 = 1 ∧ amp l m 0 3 = D) ↔ (m ^ 2 = 1 ∧ l = m * D⁻¹) := by
  have h2 : amp l m 0 2 = m ^ 2 := by
    change l ^ (0 : ℤ) * m ^ 2 = _
    rw [zpow_zero, one_mul]
  have h3 : amp l m 0 3 = l⁻¹ * (m ^ 2 * m) := by
    change l ^ (-1 : ℤ) * m ^ 3 = _
    rw [zpow_neg_one, pow_succ m 2]
  rw [h2, h3]
  refine and_congr_right fun h => ?_
  rw [h, one_mul]
  constructor
  · rintro rfl; rw [mul_inv, inv_inv, mul_left_comm, mul_inv_cancel, mul_one]
  · rintro rfl; rw [mul_inv, inv_inv, mul_right_comm, inv_mul_cancel, one_mul]

/-- **The weight is `D^{−χ}`.** -/
theorem amp_eq {l m D : G} (h2 : amp l m 0 2 = 1) (h3 : amp l m 0 3 = D) (g n : ℕ) : amp l m g n = D ^ (-chi g n) := by
  obtain ⟨hm, rfl⟩ := (conditions_iff l m D).1 ⟨h2, h3⟩
  have h4 : chi g n + n = 2 * (1 - g : ℤ) := by rw [chi]; ring
  have h5 : m ^ chi g n * m ^ n = 1 := by
    rw [← zpow_natCast m n, ← zpow_add, h4, zpow_mul, show m ^ (2 : ℤ) = m ^ 2 from zpow_natCast m 2, hm, one_zpow]
  rw [amp, mul_zpow, mul_right_comm, h5, one_mul, inv_zpow, zpow_neg]

end QOU.StandardModel.EulerWeightSewing
