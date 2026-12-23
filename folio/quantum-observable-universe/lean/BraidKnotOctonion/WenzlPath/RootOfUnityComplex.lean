import BraidKnotOctonion.WenzlPath.RootOfUnityTraces
import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# Wenzl 1988, Theorem 3.6(b), over the complex numbers

For `e ≥ 3` and `u = e^{±πi/e}`, `q = u² = e^{±2πi/e}`, the hypotheses of `wenzl_theorem_3_6_b` hold for `ℂ`:
`[d] = sin(πd/e)/sin(π/e) ≥ 0` for `0 < d < e`, and every nonnegative number has a square root.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Complex QOU.SchurWeyl QOU.SchurWeyl.SemisimpleCriterion QOU.SchurWeyl.HeckeSeparable
open scoped ComplexOrder

/-- `u = e^{πi ε/e}`, `ε = ± 1`. -/
noncomputable def rootU (e : ℕ) (ε : ℤˣ) : ℂˣ :=
  Units.mk0 (exp ((ε : ℤ) * (Real.pi / e : ℝ) * I)) (exp_ne_zero _)

theorem rootU_zpow (e : ℕ) (ε : ℤˣ) (d : ℤ) :
    ((rootU e ε ^ d : ℂˣ) : ℂ) = exp ((ε : ℤ) * (d * (Real.pi / e) : ℝ) * I) := by
  rw [Units.val_zpow_eq_zpow_val, rootU, Units.val_mk0, ← exp_int_mul]
  congr 1; push_cast; ring

theorem br_rootU (e : ℕ) (ε : ℤˣ) (d : ℤ) :
    br (rootU e ε) d = (ε : ℤ) * (2 * I) * (Real.sin (d * (Real.pi / e)) : ℝ) := by
  rw [br, rootU_zpow, rootU_zpow, ofReal_sin]
  rcases Int.units_eq_one_or ε with rfl | rfl
  · simp only [Units.val_one, Int.cast_one, one_mul, Int.cast_neg, neg_mul, ofReal_neg]
    rw [Complex.sin, neg_mul]
    linear_combination (-(cexp (-(↑(↑d * (Real.pi / ↑e) : ℝ) * I)) - cexp (↑(↑d * (Real.pi / ↑e) : ℝ) * I))) * I_sq
  · simp only [Units.val_neg, Units.val_one, Int.cast_neg, Int.cast_one, one_mul, neg_mul, ofReal_neg,
      mul_neg, neg_neg]
    rw [Complex.sin, neg_mul]
    linear_combination ((cexp (-(↑(↑d * (Real.pi / ↑e) : ℝ) * I)) - cexp (↑(↑d * (Real.pi / ↑e) : ℝ) * I))) * I_sq

variable {e : ℕ} (he : 3 ≤ e) (ε : ℤˣ)
include he

theorem sin_pos_of_lt {d : ℕ} (h0 : 0 < d) (h1 : d < e) : 0 < Real.sin (d * (Real.pi / e)) := by
  have h2 : (0 : ℝ) < e := by exact_mod_cast (by omega : 0 < e)
  apply Real.sin_pos_of_pos_of_lt_pi
  · have : (0 : ℝ) < d := by exact_mod_cast h0
    positivity
  · rw [← mul_div_assoc, div_lt_iff₀ h2, mul_comm]
    exact mul_lt_mul_of_pos_left (by exact_mod_cast h1) Real.pi_pos

theorem br_rootU_ne_zero {d : ℕ} (h0 : 0 < d) (h1 : d < e) : br (rootU e ε) d ≠ 0 := by
  rw [br_rootU]
  refine mul_ne_zero (mul_ne_zero ?_ (by simp)) ?_
  · exact_mod_cast ε.ne_zero
  · exact_mod_cast (sin_pos_of_lt he h0 h1).ne'

theorem root_rootU : Root (rootU e ε) e where
  three_le := he
  sep := fun x hx hb => by
    have h1 : br (rootU e ε) x ≠ 0 := by
      rcases lt_or_gt_of_ne hx with h2 | h2
      · have := br_rootU_ne_zero he ε (d := x.natAbs) (by omega) (by omega)
        rwa [show ((x.natAbs : ℕ) : ℤ) = -x by omega, br_neg, neg_ne_zero] at this
      · have := br_rootU_ne_zero he ε (d := x.natAbs) (by omega) (by omega)
        rwa [show ((x.natAbs : ℕ) : ℤ) = x by omega] at this
    rw [br_eq] at h1
    exact isUnit_iff_ne_zero.2 (right_ne_zero_of_mul h1)
  root := by
    have h2 : (e : ℂ) ≠ 0 := by exact_mod_cast (by omega : e ≠ 0)
    rw [QOU.BraidKnot.SeminormalGeneral.qpow2, rootU_zpow, exp_eq_one_iff]
    refine ⟨ε, ?_⟩
    push_cast
    field_simp

theorem posRoot_rootU : PosRoot (rootU e ε) e := fun d h0 h1 => by
  have h2 := br_rootU_ne_zero he ε (d := 1) one_pos (by omega)
  have h3 : br (rootU e ε) d * Ring.inverse (br (rootU e ε) 1)
      = ((Real.sin (d * (Real.pi / e)) / Real.sin ((1 : ℕ) * (Real.pi / e)) : ℝ) : ℂ) := by
    rw [Ring.inverse_eq_inv', ← div_eq_mul_inv, div_eq_iff (by exact_mod_cast h2)]
    have h4 := (sin_pos_of_lt he (d := 1) one_pos (by omega)).ne'
    rw [show (1 : ℤ) = ((1 : ℕ) : ℤ) from rfl, br_rootU, br_rootU, ofReal_div]
    have h5 : ((Real.sin ((1 : ℕ) * (Real.pi / e)) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast h4
    simp only [Int.cast_natCast]
    generalize ((Real.sin ((1 : ℕ) * (Real.pi / e)) : ℝ) : ℂ) = x at h5 ⊢
    generalize ((Real.sin (d * (Real.pi / e)) : ℝ) : ℂ) = y
    field_simp
  rw [h3]
  exact_mod_cast (div_pos (sin_pos_of_lt he h0 h1) (sin_pos_of_lt he one_pos (by omega))).le

omit he in
theorem star_rootU : star ((rootU e ε : ℂˣ) : ℂ) = (((rootU e ε)⁻¹ : ℂˣ) : ℂ) := by
  have h1 := rootU_zpow e ε 1
  have h2 := rootU_zpow e ε (-1)
  rw [zpow_one] at h1
  rw [zpow_neg_one] at h2
  rw [h1, h2, Complex.star_def, ← exp_conj]
  congr 1
  simp

omit he in
theorem exists_sqrt_of_nonneg (x : ℂ) (hx : 0 ≤ x) : ∃ y : ℂ, star y = y ∧ y * y = x := by
  obtain ⟨h1, h2⟩ := Complex.nonneg_iff.1 hx
  refine ⟨(Real.sqrt x.re : ℝ), Complex.conj_ofReal _, ?_⟩
  rw [← ofReal_mul, Real.mul_self_sqrt h1]
  exact Complex.ext rfl (by simpa using h2)

/-- **Wenzl 1988, Theorem 3.6(b)**, for `q = e^{±2πi/e}`, `e ≥ 3`: there is a Markov trace with
`tr(e_i) = η` that factors over a star representation of `H_∞(q)` if and only if `η = a_{-k}(q)` for some
`1 ≤ k ≤ e - 1`. The other statements are the second part of `wenzl_theorem_3_6_b`. -/
theorem exists_markov_factors_iff (η : ℂ) :
    (∃ (τ : TraceTower ((rootU e ε : ℂˣ) : ℂ) (((rootU e ε)⁻¹ : ℂˣ) : ℂ))
        (ρ : StarRep.{0, 0} (rootU e ε) (star_rootU ε)), τ.IsMarkov η ∧ FactorsOver τ ρ)
      ↔ ∃ k : ℕ, 1 ≤ k ∧ k < e ∧ η = coeff ((rootU e ε : ℂˣ) : ℂ) (((rootU e ε)⁻¹ : ℂˣ) : ℂ) (-k) :=
  (wenzl_theorem_3_6_b (star_rootU ε) (root_rootU he ε) (posRoot_rootU he ε) exists_sqrt_of_nonneg).1 η

end QOU.WenzlPath.Alcove
