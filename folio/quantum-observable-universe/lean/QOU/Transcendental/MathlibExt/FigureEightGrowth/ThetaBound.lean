import QOU.Transcendental.MathlibExt.FigureEightGrowth.ThetaBound.ReDivNatCastDiv

/-!
# A bound for three infinite products by Poisson summation

The Jacobi triple product and the Gaussian transformation bound `(X e^{-h/2})_∞ (X⁻¹ e^{-h/2})_∞
(e^{-h})_∞`
also where `|X| > 1`.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 norm_triple_le
-/

set_option autoImplicit false

open Complex Filter Topology
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm tri)
open QOU.MathlibExt (cLiTwo)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

/-- the modular bound for the product of three infinite products -/
theorem norm_triple_le {ξ : ℂ} (hξ : 0 < ξ.re) : ∃ C : ℝ, 0 < C ∧ ∀ N : ℕ,
    0 < N → ∀ (α : ℂ) (Q : ℝ),
    (∀ n : ℤ, ((α + Real.pi * I * (1 - 2 * n)) ^ 2 * conj ξ).re ≤
      Q - 4 * Real.pi ^ 2 * ξ.re * ((n : ℝ) ^ 2 - |(n : ℝ)|)) →
    ‖qPochInf (exp α * exp (-(ξ / N / 2))) (exp (-(ξ / N))) *
      qPochInf (exp (-α) * exp (-(ξ / N / 2))) (exp (-(ξ / N))) *
      qPochInf (exp (-(ξ / N))) (exp (-(ξ / N)))‖ ≤ C * N * Real.exp (N / ‖ξ‖ ^ 2 * (Q / 2)) := by
  have hp : 0 < ‖ξ‖ := hξ.trans_le (re_le_norm ξ)
  have hpi := Real.pi_pos
  set κ := 2 * Real.pi ^ 2 * ξ.re / ‖ξ‖ ^ 2 with hκd
  have hκ : 0 < κ := by positivity
  have hs := summable_exp_sq_sub_abs hκ
  set S := ∑' n : ℤ, Real.exp (-κ * ((n : ℝ) ^ 2 - |(n : ℝ)|)) with hS
  have hS0 : 0 ≤ S := tsum_nonneg fun _ => (Real.exp_pos _).le
  refine ⟨(1 + 2 * Real.pi / ‖ξ‖) * (S + 1), by positivity, fun N hN α Q hQ => ?_⟩
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hh : 0 < (ξ / N).re := by
    rw [← Complex.ofReal_natCast, Complex.div_ofReal_re]; positivity
  rw [qPochInf_triple hh, norm_mul]
  have h1 : ‖1 / (ξ / N / (2 * Real.pi)) ^ (1 / 2 : ℂ)‖ ≤ (1 + 2 * Real.pi / ‖ξ‖) * N := by
    have hz : ξ / N / (2 * Real.pi) ≠ 0 := by
      have : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
      have : ξ ≠ 0 := norm_pos_iff.1 hp
      have : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
      exact div_ne_zero (div_ne_zero ‹_› ‹_›) (mul_ne_zero two_ne_zero ‹_›)
    set w := (ξ / N / (2 * Real.pi)) ^ (1 / 2 : ℂ) with hw
    have hw2 : w ^ 2 = ξ / N / (2 * Real.pi) := by
      rw [hw, ← Complex.cpow_nat_mul]; norm_num
    have hn2 : ‖w‖ ^ 2 = ‖ξ‖ / N / (2 * Real.pi) := by
      rw [← norm_pow, hw2]; simp [abs_of_pos hpi]
    have hw0 : 0 < ‖w‖ := by
      rw [norm_pos_iff]; intro h; rw [h] at hw2; exact hz (by rw [← hw2]; simp)
    rw [norm_div, norm_one]
    have h4 : (1 / ‖w‖) ^ 2 = 2 * Real.pi / ‖ξ‖ * N := by
      rw [div_pow, hn2]; field_simp
    have h5 : 1 / ‖w‖ ≤ 1 + (1 / ‖w‖) ^ 2 :=
        by nlinarith [sq_nonneg (1 / ‖w‖ - 1), sq_nonneg (1 / ‖w‖)]
    rw [h4] at h5
    linarith
  have h2 : ‖∑' n : ℤ, exp ((α + Real.pi * I * (1 - 2 * n)) ^ 2 / (2 * (ξ / N)))‖ ≤
      Real.exp (N / ‖ξ‖ ^ 2 * (Q / 2)) * S := by
    refine tsum_of_norm_bounded (hs.hasSum.mul_left _) fun n => ?_
    rw [norm_exp, ← Real.exp_add, Real.exp_le_exp, ← div_div,
      re_div_natCast_div]
    have e : ((α + Real.pi * I * (1 - 2 * n)) ^ 2 / 2 * conj ξ).re =
      ((α + Real.pi * I * (1 - 2 * n)) ^ 2 * conj ξ).re / 2 := by
      rw [div_mul_eq_mul_div, show (2 : ℂ) = ((2 : ℝ) : ℂ) by simp, Complex.div_ofReal_re]
    rw [e]
    have hab : 0 ≤ (n : ℝ) ^ 2 - |(n : ℝ)| := by
      rcases eq_or_ne n 0 with rfl | hn
      · simp
      · have : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn
        rw [← sq_abs]; nlinarith
    have h6 : N / ‖ξ‖ ^ 2 * (((α + Real.pi * I * (1 - 2 * n)) ^ 2 * conj ξ).re / 2) ≤
        N / ‖ξ‖ ^ 2 * ((Q - 4 * Real.pi ^ 2 * ξ.re * ((n : ℝ) ^ 2 - |(n : ℝ)|)) / 2) := by
      gcongr; exact hQ n
    refine h6.trans ?_
    have h7 : N / ‖ξ‖ ^ 2 * ((Q - 4 * Real.pi ^ 2 * ξ.re * ((n : ℝ) ^ 2 - |(n : ℝ)|)) / 2) =
        N / ‖ξ‖ ^ 2 * (Q / 2) - N * (κ * ((n : ℝ) ^ 2 - |(n : ℝ)|)) := by
      rw [hκd]; ring
    rw [h7]
    have := mul_le_mul_of_nonneg_right hN' (mul_nonneg hκ.le hab)
    linarith
  refine (mul_le_mul h1 h2 (norm_nonneg _) (by positivity)).trans ?_
  have h8 : 0 ≤ (1 + 2 * Real.pi / ‖ξ‖) * N * Real.exp (N / ‖ξ‖ ^ 2 * (Q / 2)) := by positivity
  nlinarith

end MathlibExt.FigureEightGrowth
