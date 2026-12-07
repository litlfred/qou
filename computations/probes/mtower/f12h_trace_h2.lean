/-
F12h: on H₂ = span{1, T} (T² = 1 + hT, h = q − q⁻¹), the Markov trace with parameter z is
tr_z(a + bT) = a + bz. The symmetric idempotent is e = (1 + qT)/(1 + q²). Proved (sorry-free):

* `trz_e`        tr_z(e) = (1 + qz)/(1 + q²).
* `trz_e_zero`   At z = 0 (the canonical symmetrising trace τ₀, τ₀(T) = 0) this is
                 1/(1 + q²) = 1/P_{S₂}(q²), the weight premise C asks for.
* `trz_e_D`      At convention D, z_D = q³/(q² + 1), it is (q⁴ + q² + 1)/(q² + 1)² = τ(P₂).
* `trz_e_eq_iff` tr_z(e) = 1/(1 + q²) iff z = 0 (q ≠ 0, 1 + q² ≠ 0).
-/
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace F12h

variable {R : Type*} [Field R]

/-- The Markov trace on H₂ applied to a + bT. -/
def trz (z a b : R) : R := a + b * z

theorem trz_e (q z : R) (hP : 1 + q ^ 2 ≠ 0) :
    trz z (1 / (1 + q ^ 2)) (q / (1 + q ^ 2)) = (1 + q * z) / (1 + q ^ 2) := by
  unfold trz; field_simp

theorem trz_e_zero (q : R) :
    trz 0 (1 / (1 + q ^ 2)) (q / (1 + q ^ 2)) = 1 / (1 + q ^ 2) := by
  unfold trz; simp

theorem trz_e_D (q : R) (hP : 1 + q ^ 2 ≠ 0) (hP' : q ^ 2 + 1 ≠ 0) :
    trz (q ^ 3 / (q ^ 2 + 1)) (1 / (1 + q ^ 2)) (q / (1 + q ^ 2))
      = (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  unfold trz; field_simp; ring

theorem trz_e_eq_iff (q z : R) (hq : q ≠ 0) (hP : 1 + q ^ 2 ≠ 0) :
    trz z (1 / (1 + q ^ 2)) (q / (1 + q ^ 2)) = 1 / (1 + q ^ 2) ↔ z = 0 := by
  rw [trz_e q z hP]
  constructor
  · intro h
    have h2 : 1 + q * z = 1 := by
      rw [div_eq_div_iff hP hP] at h
      have := mul_right_cancel₀ hP h
      linear_combination this
    have : q * z = 0 := by linear_combination h2
    exact (mul_eq_zero.mp this).resolve_left hq
  · rintro rfl; simp

end F12h
