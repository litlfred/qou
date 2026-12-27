import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `norm_tsum_cgaussDual_sub_le`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 norm_tsum_cgaussDual_sub_le
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- After Poisson summation, all but the central term of a chirped Gaussian sum is exponentially
small: with `R = Re(a⁻¹)`, `q = e^{−πR/4}` and `|ξ| ≤ 1/2`, the other terms add up to at most
`2q/(1−q)`. -/
theorem norm_tsum_cgaussDual_sub_le {a : ℂ} (ha : 0 < a.re) (c ξ : ℝ) (hξ : |ξ| ≤ 1 / 2) :
    ‖(∑' m : ℤ, cgaussDual a c ξ m) - cgaussDual a c ξ 0‖
      ≤ 2 * Real.exp (-(π * (a⁻¹).re) / 4) / (1 - Real.exp (-(π * (a⁻¹).re) / 4)) := by
  have hR := inv_re_pos ha
  set R := (a⁻¹).re with hRdef
  set q := Real.exp (-(π * R) / 4) with hq
  have hpiR : 0 < π * R := mul_pos Real.pi_pos hR
  have hq0 : 0 ≤ q := (Real.exp_pos _).le
  have hq1 : q < 1 := by
    rw [hq, Real.exp_lt_one_iff]; linarith
  have hsumD : Summable (cgaussDual a c ξ) := by
    refine Summable.of_norm ?_
    have h := (hasSum_gaussian_theta_real (π * R) ξ hpiR).summable
    refine h.congr (fun m => ?_)
    rw [norm_cgaussDual]
  rw [hsumD.tsum_eq_add_tsum_ite 0, add_sub_cancel_left]
  refine tsum_of_norm_bounded (hasSum_int_geometric_ne_zero hq0 hq1) (fun m => ?_)
  by_cases hm : m = 0
  · simp [hm]
  · simp only [hm, if_false]
    rw [norm_cgaussDual, hq, ← Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    have hM : (1 : ℝ) ≤ |(m : ℝ)| := by
      have : (1 : ℤ) ≤ |m| := Int.one_le_abs hm
      exact_mod_cast this
    have hcast : ((m.natAbs : ℕ) : ℝ) = |(m : ℝ)| := by
      rw [Nat.cast_natAbs]; push_cast; rfl
    rw [hcast]
    have hdist : |(m : ℝ)| - 1 / 2 ≤ |(m : ℝ) - ξ| := by
      have := abs_sub_abs_le_abs_sub (m : ℝ) ξ
      linarith
    have hsq : (|(m : ℝ)| - 1 / 2) ^ 2 ≤ ((m : ℝ) - ξ) ^ 2 := by
      rw [← sq_abs ((m : ℝ) - ξ)]
      exact pow_le_pow_left₀ (by linarith) hdist 2
    have hkey : |(m : ℝ)| / 4 ≤ ((m : ℝ) - ξ) ^ 2 := by
      nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ |(m : ℝ)| - 1)
        (by linarith : (0:ℝ) ≤ |(m : ℝ)| - 1 / 4)]
    nlinarith [mul_le_mul_of_nonneg_left hkey hpiR.le]

end QOU.Knot.WhiteheadChain
