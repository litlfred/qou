import QOU.Transcendental.MathlibExt.FigureEightGrowth.Kernel.NormSinhGe

/-!
# The kernel `1/(2 sinh (s/2)) - 1/s`: `norm_two_sinh_sub`

A step of `Kernel`.

Archimedean step: T3 norm_two_sinh_sub
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf)
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.FigureEightGrowth

theorem norm_two_sinh_sub {s : ℂ} (h : ‖s‖ ≤ 1) : ‖2 * sinh (s / 2) - s‖ ≤ ‖s‖ ^ 3 / 2 := by
  have h2 : ‖s / 2‖ ≤ 1 := by rw [norm_div, Complex.norm_ofNat]; linarith
  have a := Complex.norm_exp_sub_sum_le_norm_mul_exp (s / 2) 3
  have b := Complex.norm_exp_sub_sum_le_norm_mul_exp (-(s / 2)) 3
  have e1 : Real.exp ‖s / 2‖ ≤ 2 := by
    have : ‖s / 2‖ ≤ 1 / 2 := by rw [norm_div, Complex.norm_ofNat]; linarith
    have h3 := Real.exp_bound_div_one_sub_of_interval (norm_nonneg (s/2)) (by linarith)
    refine h3.trans ?_
    rw [div_le_iff₀ (by linarith)]; linarith
  rw [norm_neg] at b
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at a b
  have e : 2 * sinh (s / 2) - s = (exp (s / 2) - (0 + (s/2)^0/((1:ℕ):ℂ) + (s/2)^1/(((0+1)*1:ℕ):ℂ) +
      (s/2)^2/(((1+1)*((0+1)*1):ℕ):ℂ)))
      - (exp (-(s / 2)) - (0 + (-(s/2))^0/((1:ℕ):ℂ) + (-(s/2))^1/(((0+1)*1:ℕ):ℂ) +
          (-(s/2))^2/(((1+1)*((0+1)*1):ℕ):ℂ))) := by
    unfold Complex.sinh; push_cast; ring
  rw [e]
  have hs : ‖s / 2‖ ^ 3 = ‖s‖ ^ 3 / 8 := by rw [norm_div, Complex.norm_ofNat]; ring
  rw [hs] at a b
  refine (norm_sub_le _ _).trans ((add_le_add a b).trans ?_)
  have : 0 ≤ ‖s‖ ^ 3 / 8 := by positivity
  nlinarith

end MathlibExt.FigureEightGrowth
