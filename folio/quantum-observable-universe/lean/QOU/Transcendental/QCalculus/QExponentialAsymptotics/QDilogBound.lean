import QOU.Transcendental.QCalculus.QExponentialAsymptotics.SinhReciprocal
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QExponentialAsymptotics`, step 2 of 5: `norm_qDilog_sub_le`

With `h = -log q > 0`, the coefficient `1/(qⁿ - q⁻ⁿ)` is `-1/(2 sinh (nh))`, and `1/(n log q²)` is
`-1/(2nh)`. By step 1 they differ by at most `nh/4`, so the two series differ by at most
`(h/4) Σ ‖y‖ⁿ`.

Archimedean step: T3 norm_qDilog_sub_le
-/

namespace QOU.QCalculus.QExponentialAsymptotics

open QOU.MathlibExt (cLiTwo)

/-- The `q`-dilogarithm power series `L₂(x; q) = Σ_{n≥1} xⁿ/(n (qⁿ - q⁻ⁿ))` of Fock–Goncharov. The
term `n = 0` is `0`. -/
noncomputable def qDilog (q x : ℂ) : ℂ := ∑' n : ℕ, x ^ n / (n * (q ^ n - (q⁻¹) ^ n))

/-- **The `q`-dilogarithm near `q = 1`, with an explicit error:** for `0 < q < 1` and `‖y‖ < 1`,
`‖L₂(y; q) - Li₂(y)/log q²‖ ≤ (-log q)/(4(1 - ‖y‖))`. -/
theorem norm_qDilog_sub_le {q : ℝ} (hq0 : 0 < q) (hq1 : q < 1) {y : ℂ} (hy : ‖y‖ < 1) :
    ‖qDilog q y - cLiTwo y / (Real.log (q ^ 2) : ℂ)‖ ≤ -Real.log q / (4 * (1 - ‖y‖)) := by
  obtain ⟨h, hh⟩ : ∃ h : ℝ, h = -Real.log q := ⟨_, rfl⟩
  rw [← hh]
  have hpos : 0 < h := by rw [hh]; linarith [Real.log_neg hq0 hq1]
  have hqe : q = Real.exp (-h) := by rw [hh, neg_neg, Real.exp_log hq0]
  have hlog : Real.log (q ^ 2) = -(2 * h) := by rw [Real.log_pow, hh]; push_cast; ring
  have hs : Summable fun n : ℕ => y ^ n / (n : ℂ) ^ 2 := by
    refine Summable.of_norm_bounded (g := fun n : ℕ => ‖y‖ ^ n)
      (summable_geometric_of_lt_one (norm_nonneg y) hy) fun n => ?_
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · rw [norm_div, norm_pow, norm_pow, Complex.norm_natCast]
      have : (1 : ℝ) ≤ (n : ℝ) ^ 2 := one_le_pow₀ (by exact_mod_cast hn)
      exact div_le_self (by positivity) this
  have hL : cLiTwo y = ∑' n : ℕ, y ^ n / (n : ℂ) ^ 2 := by
    rw [hs.tsum_eq_zero_add]
    simp [cLiTwo]
  -- the two sequences of terms
  set f : ℕ → ℂ := fun n => y ^ n / (n * ((q : ℂ) ^ n - ((q : ℂ)⁻¹) ^ n)) with hf
  set g : ℕ → ℂ := fun n => y ^ n / (n : ℂ) ^ 2 / (Real.log (q ^ 2) : ℂ) with hg
  have hterm : ∀ n : ℕ, ‖f n - g n‖ ≤ h / 4 * ‖y‖ ^ n := by
    intro n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp [hf, hg]; positivity
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    have ht : 0 < n * h := by positivity
    have hsinh : (q ^ n - (q⁻¹) ^ n : ℝ) = -(2 * Real.sinh (n * h)) := by
      rw [Real.sinh_eq, hqe, ← Real.exp_neg, ← Real.exp_nat_mul, ← Real.exp_nat_mul]
      ring_nf
    have e : f n - g n =
        y ^ n * (((2 * n : ℝ)⁻¹ * ((n * h)⁻¹ - (Real.sinh (n * h))⁻¹) : ℝ) : ℂ) := by
      have hc : ((q : ℂ) ^ n - ((q : ℂ)⁻¹) ^ n) = ((-(2 * Real.sinh (n * h)) : ℝ) : ℂ) := by
        rw [← hsinh]; push_cast; rfl
      have hs0 : ((Real.sinh (n * h) : ℝ) : ℂ) ≠ 0 := by
        exact_mod_cast (Real.sinh_pos_iff.mpr ht).ne'
      have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
      have hh0 : (h : ℂ) ≠ 0 := by exact_mod_cast hpos.ne'
      simp only [hf, hg]
      rw [hc, hlog]
      push_cast at hs0 ⊢
      field_simp
      ring
    rw [e, norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_mul,
      abs_of_pos (by positivity : (0 : ℝ) < (2 * n : ℝ)⁻¹), mul_comm (h / 4)]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    calc (2 * n : ℝ)⁻¹ * |(n * h)⁻¹ - (Real.sinh (n * h))⁻¹|
        ≤ (2 * n : ℝ)⁻¹ * (n * h / 2) :=
          mul_le_mul_of_nonneg_left (abs_inv_sub_inv_sinh_le ht) (by positivity)
      _ = h / 4 := by field_simp; norm_num
  have hgeo : Summable fun n : ℕ => h / 4 * ‖y‖ ^ n :=
    (summable_geometric_of_lt_one (norm_nonneg y) hy).mul_left _
  have hgs : Summable g := hs.div_const _
  have hds : Summable fun n => f n - g n := Summable.of_norm_bounded hgeo hterm
  have hfs : Summable f := by simpa using hds.add hgs
  have e : qDilog q y - cLiTwo y / (Real.log (q ^ 2) : ℂ) = ∑' n, (f n - g n) := by
    rw [hfs.tsum_sub hgs, qDilog, hL, ← tsum_div_const]
  rw [e]
  refine (tsum_of_norm_bounded (hgeo.hasSum) hterm).trans (le_of_eq ?_)
  rw [tsum_mul_left, tsum_geometric_of_lt_one (norm_nonneg y) hy]
  have : (1 - ‖y‖) ≠ 0 := (sub_pos.mpr hy).ne'
  field_simp

end QOU.QCalculus.QExponentialAsymptotics
