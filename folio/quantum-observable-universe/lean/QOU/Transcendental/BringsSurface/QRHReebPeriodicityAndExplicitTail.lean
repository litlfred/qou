/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BringsSurface.WeilZeta
import QOU.BringsSurface.ReebSpectrum
import QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reeb Periodicity `6 ∣ Ω`, Supersingular Periodic-Identification Refutation, and `#9764` Trivial-Zero Regularization (`qou-4fqg`)

Transcendental / Archimedean companion (`0 sorry`, standard axioms only) to
`QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity`, advancing `qou-4fqg` (`qou-qspc` and
`#9764`):

1. **§1 Formal Proof of `6 ∣ Ω` (`six_dvd_reeb_period`) & Cyclotomic-6 Pinning (`qou-qspc`):**
   - Discharges in Lean (`0 sorry`) the divisibility corollary previously stated only in prose in
     `spectral-half-line.lean:581`: for any Weil local zeta datum `Z` (`Z.q > 1`, `[IsWeilZeta Z]`)
     and any periodic Reeb spectrum `R` (`Ω ≠ 0`, `R.op ^ Ω = LinearMap.id`) satisfying
     `[HasReebSpectralCoords Z R]`, every eigenvalue `R.spec i` satisfies the 6th cyclotomic
     polynomial `(R.spec i)^2 - R.spec i + 1 = 0` (`reeb_periodic_spec_cyclotomic6`) and the integer
     Reeb period satisfies **`6 ∣ Ω`** (`six_dvd_reeb_period`), derived via our `[CommRing R]`
     theorem `six_dvd_of_cyclotomic6_pow_eq_one`.

2. **§2 Unconditional Refutation of Periodic `HasReebSpectralCoords` on `weilZetaExample` (`qou-qspc`):**
   - Bean `qou-qspc` observed that combining `[IsWeilZeta Z]`, `[HasReebSpectralCoords Z R]`, and
     Reeb periodicity `R.op ^ Ω = LinearMap.id` (`Ω ≠ 0`) is **sharply falsifiable** against concrete
     Weil data.
   - `not_periodic_hasReebSpectralCoords_weilZetaExample` proves unconditionally (`0 sorry`) that
     `weilZetaExample` (`q = 4`, supersingular `α_i = 2`) admits **no** periodic `ReebSpectrum`
     satisfying `HasReebSpectralCoords weilZetaExample R`: any such `ρ_0` has `ρ_0.re = 1/2` and
     `|ρ_0.im| = √3/2`, giving `0 < |ρ_0.im| * log 4 < 3 < π`, so `Im(4^{ρ_0}) ≠ 0`, contradicting
     `Im(2) = 0`.

3. **§3 Uniform `X ≥ 1` Absolute Summability of `#9764`'s `1/[2(k+1)]_q` Trivial-Zero Tail:**
   - Whereas the legacy `ln_q(1 - X⁻²)` tail diverges as `X → 1⁺` (`not_qExplicitFormula`),
     `summable_uniform_trivialZero_qTail` and `uniform_trivialZero_qTail_tsum_le` prove (`0 sorry`)
     that `#9764`'s uniformly weighted trivial-zero series `∑_{k=0}^∞ X^{-2(k+1)} / [2(k+1)]_q`
     converges **absolutely** for every `q > 1` and **every `X ≥ 1` (including right at the
     classical barrier `X = 1`)**, bounded uniformly by `q³ / (q⁴ - 1)`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.BringsSurface.QRHReebPeriodicityAndExplicitTail

open QOU.AlgebraicSubstrate
open QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity

/-! ## Section 1 — Cyclotomic-6 Pinning & Formal Proof of `6 ∣ Ω` (`qou-qspc`) -/

section ReebPeriodSixDivisibility

/-- Under `[IsWeilZeta Z]` and `[HasReebSpectralCoords Z R]` (`Z.q > 1`), every Reeb eigenvalue
lies on `Re(ρ_i) = 1/2`. -/
theorem reeb_spec_re_eq_half (Z : LocalQZetaFunction) (hq : Z.q > 1) [IsWeilZeta Z]
    {H : Type*} [AddCommGroup H] [Module ℂ H] (R : ReebSpectrum H)
    [HasReebSpectralCoords Z R] (i : Fin 8) :
    (R.spec i).re = 1 / 2 := by
  have hq0 : (0 : ℝ) < Z.q := by linarith
  have hlog : Real.log Z.q ≠ 0 := ne_of_gt (Real.log_pos hq)
  have hw := hasse_weil_bound Z i
  rw [HasReebSpectralCoords.coords (Z := Z) (R := R) i,
    Complex.norm_cpow_eq_rpow_re_of_pos hq0] at hw
  have hl := congr_arg Real.log hw
  rw [Real.log_rpow hq0, Real.log_rpow hq0] at hl
  exact mul_right_cancel₀ hlog hl

/-- Iterated action of `R.op` on eigenvector `R.mode i`. -/
theorem reeb_op_pow_mode {H : Type*} [AddCommGroup H] [Module ℂ H]
    (R : ReebSpectrum H) (i : Fin 8) (n : ℕ) :
    (R.op ^ n) (R.mode i) = (R.spec i) ^ n • R.mode i := by
  induction n with
  | zero => simp
  | succ k ih =>
    have hstep : (R.op ^ (k + 1)) (R.mode i) = (R.op ^ k) (R.op (R.mode i)) := by
      rw [pow_succ]; rfl
    rw [hstep, R.is_eigen i, map_smul, ih, smul_smul]
    congr 1
    ring

/-- Periodicity `R.op ^ Ω = id` forces `(R.spec i) ^ Ω = 1`. -/
theorem reeb_spec_pow_eq_one_of_periodic {H : Type*} [AddCommGroup H] [Module ℂ H]
    (R : ReebSpectrum H) {Ω : ℕ} (hper : R.op ^ Ω = LinearMap.id) (i : Fin 8) :
    (R.spec i) ^ Ω = 1 := by
  have h := reeb_op_pow_mode R i Ω
  rw [hper] at h
  simp only [LinearMap.id_coe, id_eq] at h
  have hz : ((R.spec i) ^ Ω - 1) • R.mode i = 0 := by
    rw [sub_smul, one_smul, ← h]; simp
  rcases eq_zero_or_eq_zero_of_smul_eq_zero hz with hc | hm
  · linear_combination hc
  · exact absurd hm (R.mode_ne_zero i)

/-- Every periodic Reeb eigenvalue realizing a Weil datum satisfies `(R.spec i).re = 1/2`,
`(R.spec i).im^2 = 3/4`, and the 6th cyclotomic equation `(R.spec i)^2 - R.spec i + 1 = 0`. -/
theorem reeb_periodic_spec_cyclotomic6 (Z : LocalQZetaFunction) (hq : Z.q > 1) [IsWeilZeta Z]
    {H : Type*} [AddCommGroup H] [Module ℂ H] (R : ReebSpectrum H)
    [HasReebSpectralCoords Z R] {Ω : ℕ} (hΩ : Ω ≠ 0)
    (hper : R.op ^ Ω = LinearMap.id) (i : Fin 8) :
    (R.spec i).re = 1 / 2 ∧
      (R.spec i).im ^ 2 = 3 / 4 ∧
      (R.spec i) ^ 2 - R.spec i + 1 = 0 := by
  have hre := reeb_spec_re_eq_half Z hq R i
  have hpow := reeb_spec_pow_eq_one_of_periodic R hper i
  have hn : ‖R.spec i‖ = 1 := Complex.norm_eq_one_of_pow_eq_one hpow hΩ
  have him : (R.spec i).im ^ 2 = 3 / 4 := by
    have h1 : Complex.normSq (R.spec i) = 1 := by
      rw [← Complex.sq_norm, hn]; norm_num
    have hsq : (R.spec i).re ^ 2 + (R.spec i).im ^ 2 = 1 := by
      simpa [Complex.normSq_apply, sq] using h1
    rw [hre] at hsq
    linarith
  refine ⟨hre, him, ?_⟩
  apply Complex.ext
  · simp only [sq, Complex.sub_re, Complex.add_re, Complex.mul_re, Complex.one_re, Complex.zero_re]
    nlinarith [hre, him]
  · simp only [sq, Complex.sub_im, Complex.add_im, Complex.mul_im, Complex.one_im, Complex.zero_im]
    rw [hre]
    ring

/-- **Keystone Period-Divisibility Theorem (`six_dvd_reeb_period`, `qou-qspc`):**
For any Weil datum `Z` (`Z.q > 1`, `[IsWeilZeta Z]`) and any periodic Reeb spectrum `R`
(`Ω ≠ 0`, `R.op ^ Ω = id`) satisfying `[HasReebSpectralCoords Z R]`, the integer Reeb period `Ω`
is divisible by `6` (`6 ∣ Ω`). -/
theorem six_dvd_reeb_period (Z : LocalQZetaFunction) (hq : Z.q > 1) [IsWeilZeta Z]
    {H : Type*} [AddCommGroup H] [Module ℂ H] (R : ReebSpectrum H)
    [HasReebSpectralCoords Z R] {Ω : ℕ} (hΩ : Ω ≠ 0)
    (hper : R.op ^ Ω = LinearMap.id) :
    6 ∣ Ω := by
  obtain ⟨hre, _, hcyc⟩ := reeb_periodic_spec_cyclotomic6 Z hq R hΩ hper 0
  have hpow := reeb_spec_pow_eq_one_of_periodic R hper 0
  apply six_dvd_of_cyclotomic6_pow_eq_one hcyc
  · intro h; have := congr_arg Complex.re h; rw [hre, Complex.one_re] at this; norm_num at this
  · intro h; have := congr_arg Complex.re h; rw [hre] at this; norm_num at this
  · norm_num
  · intro h; have := congr_arg Complex.re h; rw [hre, Complex.neg_re, Complex.one_re] at this; norm_num at this
  · intro h; have := congr_arg Complex.re h; rw [hre, Complex.zero_re] at this; norm_num at this
  · exact hpow

end ReebPeriodSixDivisibility

/-! ## Section 2 — Unconditional Refutation of Periodic `HasReebSpectralCoords` on `weilZetaExample` -/

section SupersingularPeriodicRefutation

/-- **Keystone Falsification Theorem (`not_periodic_hasReebSpectralCoords_weilZetaExample`):**
The supersingular Weil datum `weilZetaExample` (`q = 4`, `α_i = 2`) satisfies `[IsWeilZeta]` and
admits non-periodic spectral coordinates, yet **no** periodic `ReebSpectrum` (`Ω ≠ 0`,
`R.op ^ Ω = LinearMap.id`) can satisfy `HasReebSpectralCoords weilZetaExample R`. -/
theorem not_periodic_hasReebSpectralCoords_weilZetaExample
    {H : Type*} [AddCommGroup H] [Module ℂ H] (R : ReebSpectrum H)
    {Ω : ℕ} (hΩ : Ω ≠ 0) (hper : R.op ^ Ω = LinearMap.id) :
    ¬ HasReebSpectralCoords weilZetaExample R := by
  intro hcoord
  haveI : HasReebSpectralCoords weilZetaExample R := hcoord
  have hq4 : weilZetaExample.q > 1 := by simp [weilZetaExample]
  obtain ⟨_, him_sq, _⟩ := reeb_periodic_spec_cyclotomic6 weilZetaExample hq4 R hΩ hper 0
  have heq : (2 : ℂ) = ((4 : ℝ) : ℂ) ^ (R.spec 0) := by
    simpa [weilZetaExample] using HasReebSpectralCoords.coords (Z := weilZetaExample) (R := R) 0
  have h4ne : ((4 : ℝ) : ℂ) ≠ 0 := by norm_num
  rw [Complex.cpow_def_of_ne_zero h4ne, ← Complex.ofReal_log (by norm_num : (0 : ℝ) ≤ 4)] at heq
  have him0 := congr_arg Complex.im heq
  have h2im : (2 : ℂ).im = 0 := by norm_num
  rw [h2im, Complex.exp_im] at him0
  have hexp_pos : 0 < Real.exp (((Real.log 4 : ℂ) * (R.spec 0)).re) := Real.exp_pos _
  have hmul_im : ((Real.log 4 : ℂ) * (R.spec 0)).im = (R.spec 0).im * Real.log 4 := by
    simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
    ring
  rw [hmul_im] at him0
  have hsin_zero : Real.sin ((R.spec 0).im * Real.log 4) = 0 := by
    rcases mul_eq_zero.mp him0.symm with hexp0 | hsin0
    · linarith
    · exact hsin0
  have hsin_abs_zero : Real.sin (|(R.spec 0).im| * Real.log 4) = 0 := by
    rcases abs_cases (R.spec 0).im with ⟨habs, _⟩ | ⟨habs, _⟩
    · rwa [habs]
    · rw [habs, neg_mul, Real.sin_neg, hsin_zero, neg_zero]
  have him_ne : (R.spec 0).im ≠ 0 := by
    intro h0
    rw [h0] at him_sq
    norm_num at him_sq
  have habs_pos : 0 < |(R.spec 0).im| := abs_pos.mpr him_ne
  have habs_lt_one : |(R.spec 0).im| < 1 := by
    have hsq_abs : |(R.spec 0).im| ^ 2 = 3 / 4 := by rw [sq_abs, him_sq]
    nlinarith [abs_nonneg (R.spec 0).im]
  have hlog4_pos : 0 < Real.log 4 := Real.log_pos (by norm_num)
  have hlog4_lt2 : Real.log 4 < 2 := by
    have h4eq : (4 : ℝ) = (2 : ℝ) ^ (2 : ℕ) := by norm_num
    have hlog2 : Real.log 2 < 1 := by
      have h := Real.log_lt_sub_one_of_pos (by norm_num : (0 : ℝ) < 2) (by norm_num : (2 : ℝ) ≠ 1)
      linarith
    rw [h4eq, Real.log_pow]
    push_cast
    linarith
  have hθ_pos : 0 < |(R.spec 0).im| * Real.log 4 := mul_pos habs_pos hlog4_pos
  have hθ_lt_pi : |(R.spec 0).im| * Real.log 4 < Real.pi := by
    have hlt2 : |(R.spec 0).im| * Real.log 4 < 1 * 2 :=
      mul_lt_mul'' habs_lt_one hlog4_lt2 (le_of_lt habs_pos) (le_of_lt hlog4_pos)
    linarith [Real.two_le_pi]
  have hsin_pos : 0 < Real.sin (|(R.spec 0).im| * Real.log 4) :=
    Real.sin_pos_of_pos_of_lt_pi hθ_pos hθ_lt_pi
  linarith

end SupersingularPeriodicRefutation

/-! ## Section 3 — Uniform `[1, ∞)` Regularization of `#9764`'s `1/[2(k+1)]_q` Trivial-Zero Tail -/

section UniformTrivialZeroRegularization

/-- Real `#9764` uniform trivial-zero summand `X^{-2(k+1)} / [2(k+1)]_q` for `q > 1` and `X ≥ 1`. -/
noncomputable def uniformTrivialZeroTerm (q X : ℝ) (k : ℕ) : ℝ :=
  (X⁻¹) ^ (2 * (k + 1)) * (q - q⁻¹) / (q ^ (2 * (k + 1)) - (q⁻¹) ^ (2 * (k + 1)))

/-- Pointwise geometric majorant `0 ≤ uniformTrivialZeroTerm q X k ≤ (1 / (q + q⁻¹)) * (q⁻²)^k`
valid uniformly for **all `X ≥ 1` (including `X = 1`)**. -/
theorem uniformTrivialZeroTerm_bounds {q X : ℝ} (hq : 1 < q) (hX : 1 ≤ X) (k : ℕ) :
    0 ≤ uniformTrivialZeroTerm q X k ∧
      uniformTrivialZeroTerm q X k ≤ (1 / (q + q⁻¹)) * ((q ^ 2)⁻¹) ^ k := by
  have hq0 : 0 < q := by linarith
  have hX0 : 0 < X := by linarith
  have hq_inv_lt : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hq_diff_pos : 0 < q - q⁻¹ := sub_pos.mpr (lt_trans hq_inv_lt hq)
  have hq_sum_pos : 0 < q + q⁻¹ := by positivity
  set A : ℝ := q ^ 2
  have hA_gt1 : 1 < A := one_lt_pow₀ hq (by decide)
  have hA_pos : 0 < A := by positivity
  have hA_inv_le1 : A⁻¹ ≤ 1 := le_of_lt (inv_lt_one_of_one_lt₀ hA_gt1)
  have hAk_ge1 : 1 ≤ A ^ k := one_le_pow₀ (le_of_lt hA_gt1)
  have hAk_diff : 0 ≤ A ^ k - (A⁻¹) ^ k := by
    have h1 : (A⁻¹) ^ k ≤ 1 := pow_le_one₀ (by positivity) hA_inv_le1
    linarith
  have hA_mul_inv : A * A⁻¹ = 1 := mul_inv_cancel₀ (ne_of_gt hA_pos)
  have hdenom_eq : q ^ (2 * (k + 1)) - (q⁻¹) ^ (2 * (k + 1)) = A ^ (k + 1) - (A⁻¹) ^ (k + 1) := by
    dsimp [A]
    rw [← pow_mul, ← inv_pow, ← pow_mul]
  have hdenom_ge : (A - A⁻¹) * A ^ k ≤ A ^ (k + 1) - (A⁻¹) ^ (k + 1) := by
    have hident :
        (A ^ (k + 1) - (A⁻¹) ^ (k + 1)) - (A - A⁻¹) * A ^ k =
          A⁻¹ * (A ^ k - (A⁻¹) ^ k) := by ring
    have hnonneg : 0 ≤ A⁻¹ * (A ^ k - (A⁻¹) ^ k) :=
      mul_nonneg (by positivity) hAk_diff
    linarith
  have hfactor : A - A⁻¹ = (q - q⁻¹) * (q + q⁻¹) := by
    dsimp [A]
    rw [← inv_pow]
    ring
  rw [hfactor] at hdenom_ge
  have hlow_pos : 0 < (q - q⁻¹) * (q + q⁻¹) * A ^ k :=
    mul_pos (mul_pos hq_diff_pos hq_sum_pos) (by positivity)
  have hdenom_pos : 0 < q ^ (2 * (k + 1)) - (q⁻¹) ^ (2 * (k + 1)) := by
    rw [hdenom_eq]
    exact lt_of_lt_of_le hlow_pos hdenom_ge
  have hX_le1 : (X⁻¹) ^ (2 * (k + 1)) ≤ 1 :=
    pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hX)
  refine ⟨?_, ?_⟩
  · unfold uniformTrivialZeroTerm
    exact div_nonneg (mul_nonneg (by positivity) (le_of_lt hq_diff_pos)) (le_of_lt hdenom_pos)
  · unfold uniformTrivialZeroTerm
    calc
      (X⁻¹) ^ (2 * (k + 1)) * (q - q⁻¹) / (q ^ (2 * (k + 1)) - (q⁻¹) ^ (2 * (k + 1)))
          ≤ 1 * (q - q⁻¹) / (q ^ (2 * (k + 1)) - (q⁻¹) ^ (2 * (k + 1))) := by
            apply div_le_div_of_nonneg_right _ (le_of_lt hdenom_pos)
            exact mul_le_mul_of_nonneg_right hX_le1 (le_of_lt hq_diff_pos)
      _ ≤ 1 * (q - q⁻¹) / ((q - q⁻¹) * (q + q⁻¹) * A ^ k) := by
            rw [hdenom_eq]
            exact div_le_div_of_nonneg_left (by positivity) hlow_pos hdenom_ge
      _ = (1 / (q + q⁻¹)) * (A⁻¹) ^ k := by
            rw [one_mul, mul_assoc, div_mul_eq_div_div, div_self (ne_of_gt hq_diff_pos),
              one_div, mul_inv, inv_pow, ← one_div]

/-- **Keystone `#9764` Regularization Theorem (`summable_uniform_trivialZero_qTail`):**
For every `q > 1` and **every `X ≥ 1` (including `X = 1`)**, the `#9764` uniformly weighted
trivial-zero series `∑_{k=0}^∞ X^{-2(k+1)} / [2(k+1)]_q` is summable and bounded uniformly by
`q^3 / (q^4 - 1)`. -/
theorem summable_uniform_trivialZero_qTail {q X : ℝ} (hq : 1 < q) (hX : 1 ≤ X) :
    Summable (uniformTrivialZeroTerm q X) ∧
      (∑' k : ℕ, uniformTrivialZeroTerm q X k) ≤ q ^ 3 / (q ^ 4 - 1) := by
  have hq0 : 0 < q := by linarith
  have hq2_gt1 : 1 < q ^ 2 := one_lt_pow₀ hq (by decide)
  have hr0 : 0 ≤ (q ^ 2)⁻¹ := by positivity
  have hr1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2_gt1
  have hgeom : Summable (fun k : ℕ => (1 / (q + q⁻¹)) * ((q ^ 2)⁻¹) ^ k) :=
    (summable_geometric_of_lt_one hr0 hr1).mul_left _
  have hsum : Summable (uniformTrivialZeroTerm q X) :=
    Summable.of_nonneg_of_le (fun k => (uniformTrivialZeroTerm_bounds hq hX k).1)
      (fun k => (uniformTrivialZeroTerm_bounds hq hX k).2) hgeom
  refine ⟨hsum, ?_⟩
  have hle : (∑' k : ℕ, uniformTrivialZeroTerm q X k) ≤
      ∑' k : ℕ, (1 / (q + q⁻¹)) * ((q ^ 2)⁻¹) ^ k :=
    hsum.tsum_le_tsum (fun k => (uniformTrivialZeroTerm_bounds hq hX k).2) hgeom
  rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1] at hle
  have hclosed : (1 / (q + q⁻¹)) * (1 - (q ^ 2)⁻¹)⁻¹ = q ^ 3 / (q ^ 4 - 1) := by
    have hq_ne : q ≠ 0 := ne_of_gt hq0
    have hq4_pos : 0 < q ^ 4 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by decide))
    have h1m_pos : 0 < 1 - (q ^ 2)⁻¹ := sub_pos.mpr hr1
    have hsum_pos : 0 < q + q⁻¹ := by positivity
    have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq_ne
    have hq2i : q ^ 2 * (q ^ 2)⁻¹ = 1 := mul_inv_cancel₀ (by positivity)
    have hprod : (q + q⁻¹) * (1 - (q ^ 2)⁻¹) * q ^ 3 = q ^ 4 - 1 := by
      linear_combination (q ^ 2 - q ^ 2 * (q ^ 2)⁻¹) * hqi - (q ^ 2 + 1) * hq2i
    rw [one_div, ← mul_inv, eq_comm, div_eq_iff (ne_of_gt hq4_pos), ← hprod]
    exact (inv_mul_cancel_left₀ (ne_of_gt (mul_pos hsum_pos h1m_pos)) (q ^ 3)).symm
  rwa [hclosed] at hle

end UniformTrivialZeroRegularization

end QOU.Transcendental.BringsSurface.QRHReebPeriodicityAndExplicitTail
