import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Convex
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# The cube of a square root

One step of the chain in `CuspGrowth.lean`.

For `w = (1+I)/z` with `z` in the closed first quadrant, `|Im w| ≤ Re w`. So the square root `u` of `w` has
argument at most `π/8`, and `u³` has argument at most `3π/8`.

Archimedean step: T3 re_cube_ge
-/

set_option autoImplicit false

namespace Complex.CuspGrowth

open Set Filter Topology Metric

/-- The real part of `((1+I)/z)^{3/2}` is at least `|z|^{−3/2}/32` on the closed first quadrant. -/
theorem re_cube_ge {z : ℂ} (hz : z ≠ 0) (h1 : 0 ≤ z.re) (h2 : 0 ≤ z.im) :
    (1 + I) / z ∈ slitPlane ∧
    (√‖z‖)⁻¹ ^ 3 / 32 ≤ ((((1 + I) / z) ^ (1 / 2 : ℂ)) ^ 3).re := by
  have n0 : 0 < ‖z‖ := norm_pos_iff.2 hz
  have ns : 0 < normSq z := normSq_pos.2 hz
  have wr : ((1 + I) / z).re = (z.re + z.im) / normSq z := by rw [div_re]; simp; ring
  have wi : ((1 + I) / z).im = (z.re - z.im) / normSq z := by rw [div_im]; simp; ring
  have sm : 0 < z.re + z.im := by
    rcases h1.eq_or_lt with e | e
    · rcases h2.eq_or_lt with e' | e'
      · exact absurd (Complex.ext e.symm e'.symm) hz
      · linarith
    · linarith
  have wp : 0 < ((1 + I) / z).re := by rw [wr]; positivity
  have wle : |((1 + I) / z).im| ≤ ((1 + I) / z).re := by
    rw [wr, wi, abs_div, abs_of_pos ns]
    gcongr
    exact abs_le.2 ⟨by linarith, by linarith⟩
  have sl : (1 + I) / z ∈ slitPlane := Or.inl wp
  refine ⟨sl, ?_⟩
  have nw : ‖z‖⁻¹ ≤ ‖(1 + I) / z‖ := by
    rw [norm_div, div_eq_mul_inv]
    have : (1 : ℝ) ≤ ‖(1 + I : ℂ)‖ := by simpa using abs_re_le_norm (1 + I : ℂ)
    nlinarith [inv_pos.2 n0]
  clear wr wi
  generalize (1 + I) / z = w at *
  obtain ⟨u, hu⟩ : ∃ u, u = w ^ (1 / 2 : ℂ) := ⟨_, rfl⟩
  have w0 : w ≠ 0 := fun h => by rw [h] at wp; simp at wp
  have uu : u ^ 2 = w := by
    rw [hu, one_div]; exact cpow_nat_inv_pow w two_ne_zero
  have up : 0 < u.re := by
    rw [hu, cpow_def_of_ne_zero w0, exp_re]
    refine mul_pos (Real.exp_pos _) (Real.cos_pos_of_mem_Ioo ?_)
    have e : (log w * (1 / 2)).im = arg w / 2 := by
      rw [show (1 / 2 : ℂ) = ((1 / 2 : ℝ) : ℂ) by push_cast; rfl, im_mul_ofReal, log_im]; ring
    have ab := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (Or.inl wp))
    rw [e]
    constructor <;> linarith [ab.1, ab.2, Real.pi_pos]
  rw [← hu]
  have e1 : w.re = u.re ^ 2 - u.im ^ 2 := by rw [← uu, sq, mul_re]; ring
  have e2 : w.im = 2 * u.re * u.im := by rw [← uu, sq, mul_im]; ring
  have im2 : u.im ^ 2 ≤ u.re ^ 2 / 4 := by
    by_contra hc
    push_neg at hc
    have a1 : u.re / 2 < |u.im| := by
      refine (pow_lt_pow_iff_left₀ (by positivity) (abs_nonneg _) two_ne_zero).1 ?_
      rw [sq_abs]; linarith
    rw [e1, e2, abs_mul, abs_of_pos (by positivity)] at wle
    nlinarith
  have c3 : (u ^ 3).re = u.re * (u.re ^ 2 - 3 * u.im ^ 2) := by
    rw [pow_succ, uu, mul_re, e1, e2]; ring
  have nu : ‖u‖ ^ 2 = u.re ^ 2 + u.im ^ 2 := by rw [← normSq_eq_norm_sq, normSq_apply]; ring
  have s1 : (√‖z‖)⁻¹ ≤ ‖u‖ := by
    refine (pow_le_pow_iff_left₀ (by positivity) (norm_nonneg _) two_ne_zero).1 ?_
    rw [inv_pow, Real.sq_sqrt n0.le, ← norm_pow, uu]; exact nw
  have s2 : ‖u‖ ≤ 2 * u.re := by
    refine (pow_le_pow_iff_left₀ (norm_nonneg _) (by positivity) two_ne_zero).1 ?_
    rw [nu]; nlinarith
  calc _ ≤ (2 * u.re) ^ 3 / 32 := by gcongr; exact s1.trans s2
    _ ≤ _ := by rw [c3]; nlinarith

end Complex.CuspGrowth
