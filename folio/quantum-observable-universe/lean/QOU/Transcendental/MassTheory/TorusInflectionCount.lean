import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

/-!
# The parameters at which `cos (q t) = -1`

For `q ≥ 1` the solutions of `cos (q t) = -1` with `0 ≤ t < 2π` are the numbers
`(2k + 1) π / q` with `0 ≤ k < q`. `TorusInflectionReal` proves that these are solutions and that
they are different; here there are no others.

Archimedean step: T3 cos_mul_eq_neg_one_iff
-/

namespace QOU.Mass.TorusInflection

/-- **All solutions of `cos (q t) = -1` in one period of the curve.** -/
theorem cos_mul_eq_neg_one_iff {q : ℕ} (hq : 0 < q) {t : ℝ} (h0 : 0 ≤ t) (h1 : t < 2 * Real.pi) :
    Real.cos (q * t) = -1 ↔ ∃ k : ℕ, k < q ∧ t = (2 * (k : ℝ) + 1) * Real.pi / q := by
  have hpi := Real.pi_pos
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have hcos : Real.cos (q * t) = -1 ↔ ∃ k : ℤ, (k : ℝ) * (2 * Real.pi) = q * t - Real.pi := by
    rw [← Real.cos_eq_one_iff, Real.cos_sub_pi]
    constructor <;> intro h <;> linarith
  rw [hcos]
  constructor
  · rintro ⟨k, hk⟩
    have hk0 : 0 ≤ k := by
      by_contra hneg
      have h2 : (k : ℝ) ≤ -1 := by exact_mod_cast (by omega : k ≤ -1)
      nlinarith [mul_nonneg hq'.le h0]
    obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le hk0
    have hk' : (m : ℝ) * (2 * Real.pi) = q * t - Real.pi := by exact_mod_cast hk
    refine ⟨m, ?_, ?_⟩
    · by_contra hge
      have h2 : (q : ℝ) ≤ m := by exact_mod_cast not_lt.1 hge
      nlinarith [mul_lt_mul_of_pos_left h1 hq']
    · rw [eq_div_iff hq'.ne']; linarith
  · rintro ⟨k, _, rfl⟩
    refine ⟨k, ?_⟩
    rw [mul_div_cancel₀ _ hq'.ne']; push_cast; ring

end QOU.Mass.TorusInflection
