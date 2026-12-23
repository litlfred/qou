import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# A Dirichlet `L`-function is close to `1` far to the right

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 norm_LSeries_sub_one_le
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- Far to the right, a Dirichlet `L`-function is close to `1`. -/
theorem norm_LSeries_sub_one_le {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N) {s : ℂ}
    (hs : 6 ≤ s.re) : ‖LSeries (χ ·) s - 1‖ ≤ 1 / 8 := by
  have hS : LSeriesSummable (χ ·) s :=
    DirichletCharacter.LSeriesSummable_of_one_lt_re χ (by linarith)
  have h1 : LSeries.term (χ ·) s 1 = 1 := by simp [LSeries.term_of_ne_zero]
  rw [LSeries, hS.tsum_eq_add_tsum_ite 1, h1, add_sub_cancel_left]
  refine (tsum_of_norm_bounded (hasSum_zeta_two.mul_left (1 / 16)) fun n => ?_).trans ?_
  · rcases eq_or_ne n 0 with rfl | h0
    · simp
    rcases eq_or_ne n 1 with rfl | h1
    · simp
    have h2 : (2 : ℝ) ≤ n := by exact_mod_cast (by omega : 2 ≤ n)
    rw [if_neg h1, LSeries.norm_term_eq, if_neg h0]
    calc ‖χ n‖ / (n : ℝ) ^ s.re ≤ 1 / (n : ℝ) ^ (6 : ℝ) := by
          gcongr
          · exact χ.norm_le_one _
          · linarith
      _ ≤ 1 / 16 * (1 / (n : ℝ) ^ 2) := by
          rw [one_div_mul_one_div]
          refine one_div_le_one_div_of_le (by positivity) ?_
          have : (16 : ℝ) ≤ (n : ℝ) ^ 4 := by
            calc (16 : ℝ) = 2 ^ 4 := by norm_num
              _ ≤ _ := by gcongr
          rw [show (6 : ℝ) = ((6 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
          nlinarith [sq_nonneg ((n : ℝ))]
  · have := Real.pi_lt_d2; have := Real.pi_gt_three
    nlinarith

end SummatoryContinuation
