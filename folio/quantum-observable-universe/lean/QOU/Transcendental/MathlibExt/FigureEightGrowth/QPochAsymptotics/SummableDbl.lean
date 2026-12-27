import QOU.Transcendental.MathlibExt.FigureEightGrowth.QPochAsymptotics.HasSumGeomStep

/-!
# Uniform asymptotics of the infinite product: `summable_dbl`

A step of `QPochAsymptotics`.

Archimedean step: T3 summable_dbl
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo cLiTwoCoeff)

namespace MathlibExt.FigureEightGrowth

theorem summable_dbl {y p : ℂ} (hy1 : ‖y‖ < 1) (hp1 : ‖p‖ < 1) :
    Summable fun a : ℕ × ℕ => (y * p ^ a.1) ^ a.2 / (a.2 : ℂ) := by
  have hG : Summable fun a : ℕ × ℕ => ‖p‖ ^ a.1 * ‖y‖ ^ a.2 :=
    Summable.mul_of_nonneg (f := fun n : ℕ => ‖p‖ ^ n) (g := fun n : ℕ => ‖y‖ ^ n)
      (summable_geometric_of_lt_one (norm_nonneg _) hp1)
      (summable_geometric_of_lt_one (norm_nonneg _) hy1) (fun n => pow_nonneg (norm_nonneg _) n)
        (fun n => pow_nonneg (norm_nonneg _) n)
  refine Summable.of_norm_bounded hG fun a => ?_
  obtain ⟨n, m⟩ := a
  show ‖(y * p ^ n) ^ m / (m : ℂ)‖ ≤ ‖p‖ ^ n * ‖y‖ ^ m
  rcases Nat.eq_zero_or_pos m with hm | hm
  · subst hm; rw [Nat.cast_zero, div_zero, norm_zero]; positivity
  · have h1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
    rw [norm_div, norm_pow, norm_mul, norm_pow, Complex.norm_natCast]
    refine (div_le_self (by positivity) h1).trans ?_
    rw [mul_pow, mul_comm]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    exact pow_le_of_le_one (by positivity) (pow_le_one₀ (norm_nonneg _) hp1.le) hm.ne'

end MathlibExt.FigureEightGrowth
