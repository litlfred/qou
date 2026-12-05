import Mathlib.NumberTheory.ZetaValues
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller

/-!
# Clausen and Glaisher–Clausen values from the Bernoulli Fourier series

Mathlib (`Mathlib/NumberTheory/ZetaValues.lean`) proves the Fourier expansions of
the Bernoulli polynomials on `[0,1]`. Rewritten with `θ = 2πx ∈ [0, 2π]` they are
the **Glaisher–Clausen ("Sl") values**

    Σ_{n≥1} cos(nθ)/n^{2k}   = (−1)^{k+1} (2π)^{2k}   / (2·(2k)!)   · B_{2k}(θ/2π),
    Σ_{n≥1} sin(nθ)/n^{2k+1} = (−1)^{k+1} (2π)^{2k+1} / (2·(2k+1)!) · B_{2k+1}(θ/2π),

i.e. `Re Li_{2k}(e^{iθ})` and `Im Li_{2k+1}(e^{iθ})` are polynomials in `θ` on
`[0, 2π]` (Lewin, *Polylogarithms and Associated Functions*, §4.1–4.2).
For `k = 1`:

    Σ cos(nθ)/n² = π²/6 − πθ/2 + θ²/4,      Σ sin(nθ)/n³ = π²θ/6 − πθ²/4 + θ³/12.

The complementary series `Cl₂(θ) = Σ sin(nθ)/n²` is *not* polynomial. For it we
prove the duplication formula `Cl₂(2θ) = 2Cl₂(θ) − 2Cl₂(π − θ)`, oddness, the
zeros at `0` and `π`, and `Cl₂(π/2) = Σ_{m≥0} (−1)^m/(2m+1)²` (Catalan's `G`).

## Reconciliation with the corpus

* `clausenTwo` here is indexed from `n = 0` (the `n = 0` term is `sin 0/0 = 0`);
  `clausenTwo_eq_Cl_2` identifies it with `ClausenFunctionMathlibFiller.Cl_2`
  (`ClausenFunctionMathlibFiller.lean`, indexed from `k + 1`). So
  `ClausenFunctionMathlibFiller.Catalan_constant` is the series of `Cl_2_pi_div_two_eq_catalan_series`.
* `QOU.Infra.Clausen.jonquiereWrongParity n K B = −(2π)^n/n! · B`
  (`ClausenSeries.lean`) is the *shape* of the right-hand sides here: at
  `θ = 2π/K` the even value is `(−1)^k/2 · jonquiereWrongParity (2k) K (B_{2k}(1/K))`
  and the odd value `(−1)^k/2 · jonquiereWrongParity (2k+1) K (B_{2k+1}(1/K))`.
  We do not import that file (it pulls in the axiomatic
  `MathlibExt.Polylogarithm` layer); `cos_series_eq_jonquiere_shape` and
  `sin_series_eq_jonquiere_shape` state the identity with that expression written out.
-/

namespace QOU.Transcendental.Polylog.Clausen

open Real Set
open scoped Nat

private lemma cos_nat_mul_pi' (n : ℕ) : Real.cos (n * π) = (-1 : ℝ) ^ n := by
  simpa using Real.cos_nat_mul_pi_sub 0 n

/-! ### The Bernoulli Fourier series in the angle variable -/

private lemma mem_Icc_div (θ : ℝ) (hθ : θ ∈ Icc 0 (2 * π)) : θ / (2 * π) ∈ Icc (0 : ℝ) 1 := by
  have hπ : 0 < 2 * π := by positivity
  refine ⟨div_nonneg hθ.1 hπ.le, (div_le_one hπ).2 hθ.2⟩

private lemma two_pi_mul_div (n : ℕ) (θ : ℝ) : 2 * π * n * (θ / (2 * π)) = n * θ := by
  have : (2 * π) ≠ 0 := by positivity
  field_simp

/-- **Glaisher–Clausen cosine values.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} cos(nθ)/n^{2k} = (−1)^{k+1}(2π)^{2k}/(2·(2k)!) · B_{2k}(θ/2π)`,
i.e. `Re Li_{2k}(e^{iθ})` is a Bernoulli polynomial in `θ`. -/
theorem hasSum_cos_div_pow_even {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.cos (n * θ) / (n : ℝ) ^ (2 * k))
      ((-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k) / 2 / (2 * k)! *
        bernoulliFun (2 * k) (θ / (2 * π))) := by
  have h := hasSum_one_div_nat_pow_mul_cos hk (mem_Icc_div θ hθ)
  simp only [two_pi_mul_div] at h
  convert h using 2 with n
  ring

/-- **Glaisher–Clausen sine values.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} sin(nθ)/n^{2k+1} = (−1)^{k+1}(2π)^{2k+1}/(2·(2k+1)!) · B_{2k+1}(θ/2π)`,
i.e. `Im Li_{2k+1}(e^{iθ})` is a Bernoulli polynomial in `θ`. -/
theorem hasSum_sin_div_pow_odd {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ (2 * k + 1))
      ((-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k + 1) / 2 / (2 * k + 1)! *
        bernoulliFun (2 * k + 1) (θ / (2 * π))) := by
  have h := hasSum_one_div_nat_pow_mul_sin hk (mem_Icc_div θ hθ)
  simp only [two_pi_mul_div] at h
  convert h using 2 with n
  ring

/-! ### Complex form: real / imaginary parts of `Σ e^{inθ}/n^s` -/

private lemma summable_cexp_div_pow {s : ℕ} (hs : 1 < s) (θ : ℝ) :
    Summable (fun n : ℕ => Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ s) := by
  refine Summable.of_norm_bounded (Real.summable_one_div_nat_pow.2 hs) (fun n => ?_)
  rw [norm_div, Complex.norm_exp_ofReal_mul_I, norm_pow, Complex.norm_natCast]

private lemma re_cexp_div_pow (n s : ℕ) (θ : ℝ) :
    (Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ s).re
      = Real.cos (n * θ) / (n : ℝ) ^ s := by
  rw [show (n : ℂ) ^ s = (((n : ℝ) ^ s : ℝ) : ℂ) by push_cast; rfl, Complex.div_ofReal_re,
    Complex.exp_ofReal_mul_I_re]

private lemma im_cexp_div_pow (n s : ℕ) (θ : ℝ) :
    (Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ s).im
      = Real.sin (n * θ) / (n : ℝ) ^ s := by
  rw [show (n : ℂ) ^ s = (((n : ℝ) ^ s : ℝ) : ℂ) by push_cast; rfl, Complex.div_ofReal_im,
    Complex.exp_ofReal_mul_I_im]

/-- **`Re Li_{2k}(e^{iθ})` in closed form.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`, the real
part of `Σ_{n≥1} e^{inθ}/n^{2k}` equals `(−1)^{k+1}(2π)^{2k}/(2·(2k)!) · B_{2k}(θ/2π)`. -/
theorem re_polylog_even_exp {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    (∑' n : ℕ, Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ (2 * k)).re
      = (-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k) / 2 / (2 * k)! *
          bernoulliFun (2 * k) (θ / (2 * π)) := by
  rw [Complex.re_tsum (summable_cexp_div_pow (by omega) θ)]
  simp only [re_cexp_div_pow]
  exact (hasSum_cos_div_pow_even hk hθ).tsum_eq

/-- **`Im Li_{2k+1}(e^{iθ})` in closed form.** For `k ≥ 1` and `0 ≤ θ ≤ 2π`, the
imaginary part of `Σ_{n≥1} e^{inθ}/n^{2k+1}` equals
`(−1)^{k+1}(2π)^{2k+1}/(2·(2k+1)!) · B_{2k+1}(θ/2π)`. -/
theorem im_polylog_odd_exp {k : ℕ} (hk : k ≠ 0) {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    (∑' n : ℕ, Complex.exp (((n : ℝ) * θ : ℝ) * Complex.I) / (n : ℂ) ^ (2 * k + 1)).im
      = (-1 : ℝ) ^ (k + 1) * (2 * π) ^ (2 * k + 1) / 2 / (2 * k + 1)! *
          bernoulliFun (2 * k + 1) (θ / (2 * π)) := by
  rw [Complex.im_tsum (summable_cexp_div_pow (by omega) θ)]
  simp only [im_cexp_div_pow]
  exact (hasSum_sin_div_pow_odd hk hθ).tsum_eq

/-! ### `k = 1` explicitly -/

/-- The second Bernoulli polynomial: `B₂(x) = x² − x + 1/6`. -/
theorem bernoulliFun_two (x : ℝ) : bernoulliFun 2 x = x ^ 2 - x + 1 / 6 := by
  simp_rw [bernoulliFun, Polynomial.bernoulli, Polynomial.map_sum, Polynomial.map_monomial,
    Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial]
  rw [Finset.sum_range_zero, Polynomial.eval_zero, zero_add, bernoulli_one,
    bernoulli_eq_bernoulli'_of_ne_one zero_ne_one, bernoulli'_zero,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1), bernoulli'_two]
  norm_num
  ring

/-- The third Bernoulli polynomial: `B₃(x) = x³ − (3/2)x² + (1/2)x`. -/
theorem bernoulliFun_three (x : ℝ) : bernoulliFun 3 x = x ^ 3 - 3 / 2 * x ^ 2 + 1 / 2 * x := by
  simp_rw [bernoulliFun, Polynomial.bernoulli, Polynomial.map_sum, Polynomial.map_monomial,
    Finset.sum_range_succ, Polynomial.eval_add, Polynomial.eval_monomial]
  rw [Finset.sum_range_zero, Polynomial.eval_zero, zero_add, bernoulli_one,
    bernoulli_eq_bernoulli'_of_ne_one zero_ne_one, bernoulli'_zero,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 2 ≠ 1), bernoulli'_two,
    bernoulli_eq_bernoulli'_of_ne_one (by decide : 3 ≠ 1), bernoulli'_three]
  norm_num
  ring

/-- **`Re Li₂(e^{iθ})`.** For `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} cos(nθ)/n² = π²/6 − πθ/2 + θ²/4`. -/
theorem hasSum_cos_div_sq {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.cos (n * θ) / (n : ℝ) ^ 2)
      (π ^ 2 / 6 - π * θ / 2 + θ ^ 2 / 4) := by
  have h := hasSum_cos_div_pow_even one_ne_zero hθ
  rw [show 2 * 1 = 2 from rfl, bernoulliFun_two] at h
  convert h using 1
  have : π ≠ 0 := Real.pi_ne_zero
  norm_num [Nat.factorial]
  field_simp
  ring

/-- **`Im Li₃(e^{iθ})`.** For `0 ≤ θ ≤ 2π`,
`Σ_{n≥1} sin(nθ)/n³ = π²θ/6 − πθ²/4 + θ³/12`. -/
theorem hasSum_sin_div_cube {θ : ℝ} (hθ : θ ∈ Icc 0 (2 * π)) :
    HasSum (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ 3)
      (π ^ 2 * θ / 6 - π * θ ^ 2 / 4 + θ ^ 3 / 12) := by
  have h := hasSum_sin_div_pow_odd one_ne_zero hθ
  rw [show 2 * 1 + 1 = 3 from rfl, bernoulliFun_three] at h
  convert h using 1
  have : π ≠ 0 := Real.pi_ne_zero
  norm_num [Nat.factorial]
  field_simp
  ring

/-! ### Reconciliation with `ClausenSeries.jonquiereWrongParity`'s shape -/

/-- **Even values in Jonquière shape.** For `k ≥ 1`, `K ≥ 1`,
`Σ_{n≥1} cos(2πn/K)/n^{2k} = (−1)^k/2 · (−(2π)^{2k}/(2k)! · B_{2k}(1/K))`;
the bracket is `QOU.Infra.Clausen.jonquiereWrongParity (2k) K (B_{2k}(1/K))`. -/
theorem cos_series_eq_jonquiere_shape {k K : ℕ} (hk : k ≠ 0) (hK : 1 ≤ K) :
    HasSum (fun n : ℕ => Real.cos (n * (2 * π / K)) / (n : ℝ) ^ (2 * k))
      ((-1 : ℝ) ^ k / 2 *
        (-((2 * π) ^ (2 * k) / ((2 * k)! : ℝ)) * bernoulliFun (2 * k) (1 / K))) := by
  have hK' : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hθ : 2 * π / K ∈ Icc 0 (2 * π) :=
    ⟨by positivity, div_le_self (by positivity) hK'⟩
  have h := hasSum_cos_div_pow_even hk hθ
  have hx : 2 * π / K / (2 * π) = 1 / K := by
    have : (2 * π) ≠ 0 := by positivity
    field_simp
  rw [hx] at h
  convert h using 1
  rw [pow_succ]
  ring

/-- **Odd values in Jonquière shape.** For `k ≥ 1`, `K ≥ 1`,
`Σ_{n≥1} sin(2πn/K)/n^{2k+1} = (−1)^k/2 · (−(2π)^{2k+1}/(2k+1)! · B_{2k+1}(1/K))`;
the bracket is `QOU.Infra.Clausen.jonquiereWrongParity (2k+1) K (B_{2k+1}(1/K))`. -/
theorem sin_series_eq_jonquiere_shape {k K : ℕ} (hk : k ≠ 0) (hK : 1 ≤ K) :
    HasSum (fun n : ℕ => Real.sin (n * (2 * π / K)) / (n : ℝ) ^ (2 * k + 1))
      ((-1 : ℝ) ^ k / 2 *
        (-((2 * π) ^ (2 * k + 1) / ((2 * k + 1)! : ℝ)) * bernoulliFun (2 * k + 1) (1 / K))) := by
  have hK' : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hθ : 2 * π / K ∈ Icc 0 (2 * π) :=
    ⟨by positivity, div_le_self (by positivity) hK'⟩
  have h := hasSum_sin_div_pow_odd hk hθ
  have hx : 2 * π / K / (2 * π) = 1 / K := by
    have : (2 * π) ≠ 0 := by positivity
    field_simp
  rw [hx] at h
  convert h using 1
  rw [pow_succ]
  ring

/-! ### The Clausen function `Cl₂` -/

/-- The Clausen function `Cl₂(θ) = Σ_{n≥1} sin(nθ)/n²` (the `n = 0` term is `0`). -/
noncomputable def clausenTwo (θ : ℝ) : ℝ :=
  ∑' n : ℕ, Real.sin (n * θ) / (n : ℝ) ^ 2

/-- The Clausen series `Σ sin(nθ)/n²` converges (absolutely) for every real `θ`. -/
theorem summable_clausenTwo (θ : ℝ) :
    Summable (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ 2) := by
  refine Summable.of_norm_bounded (Real.summable_one_div_nat_pow.2 one_lt_two) (fun n => ?_)
  rw [norm_div, Real.norm_eq_abs, Real.norm_eq_abs, abs_pow, Nat.abs_cast]
  exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) (by positivity)

/-- `Σ sin(nθ)/n²` sums to `Cl₂(θ)`. -/
theorem hasSum_clausenTwo (θ : ℝ) :
    HasSum (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ 2) (clausenTwo θ) :=
  (summable_clausenTwo θ).hasSum

/-- **Reconciliation:** `clausenTwo` is the corpus's `ClausenFunctionMathlibFiller.Cl_2`
(`Σ_{k≥0} sin((k+1)θ)/(k+1)²`). -/
theorem clausenTwo_eq_Cl_2 (θ : ℝ) : clausenTwo θ = ClausenFunctionMathlibFiller.Cl_2 θ := by
  unfold clausenTwo ClausenFunctionMathlibFiller.Cl_2
  rw [(summable_clausenTwo θ).tsum_eq_zero_add]
  simp

/-- `Cl₂(0) = 0`. -/
@[simp] theorem clausenTwo_zero : clausenTwo 0 = 0 := by
  simp [clausenTwo]

/-- `Cl₂(π) = 0`. -/
@[simp] theorem clausenTwo_pi : clausenTwo π = 0 := by
  rw [clausenTwo_eq_Cl_2, ClausenFunctionMathlibFiller.Cl_2_pi]

/-- `Cl₂` is odd: `Cl₂(−θ) = −Cl₂(θ)`. -/
theorem clausenTwo_neg (θ : ℝ) : clausenTwo (-θ) = -clausenTwo θ := by
  unfold clausenTwo
  rw [← tsum_neg]
  congr 1
  ext n
  rw [mul_neg, Real.sin_neg, neg_div]

/-- `sin(n(π − θ)) = −(−1)^n sin(nθ)`. -/
private lemma sin_nat_mul_pi_sub (n : ℕ) (θ : ℝ) :
    Real.sin (n * (π - θ)) = -((-1 : ℝ) ^ n * Real.sin (n * θ)) := by
  rw [mul_sub, Real.sin_sub, Real.sin_nat_mul_pi, cos_nat_mul_pi']
  ring

/-- **Duplication formula for Clausen's function.** For every real `θ`,
`Cl₂(2θ) = 2·Cl₂(θ) − 2·Cl₂(π − θ)`. -/
theorem clausenTwo_two_mul (θ : ℝ) :
    clausenTwo (2 * θ) = 2 * clausenTwo θ - 2 * clausenTwo (π - θ) := by
  set g : ℕ → ℝ := fun n => Real.sin (n * θ) / (n : ℝ) ^ 2
    - Real.sin (n * (π - θ)) / (n : ℝ) ^ 2 with hg
  have h1 : HasSum g (clausenTwo θ - clausenTwo (π - θ)) :=
    (hasSum_clausenTwo θ).sub (hasSum_clausenTwo (π - θ))
  have he : HasSum (fun m : ℕ => g (2 * m)) (clausenTwo (2 * θ) / 2) := by
    refine ((hasSum_clausenTwo (2 * θ)).div_const 2).congr_fun (fun m => ?_)
    simp only [hg, sin_nat_mul_pi_sub, pow_mul, neg_one_sq, one_pow, one_mul]
    push_cast
    rcases eq_or_ne (m : ℝ) 0 with hm | hm
    · simp [hm]
    · field_simp
      ring_nf
  have ho : HasSum (fun m : ℕ => g (2 * m + 1)) 0 := by
    refine hasSum_zero.congr_fun (fun m => ?_)
    simp only [hg, sin_nat_mul_pi_sub, pow_succ, pow_mul]
    ring
  have h2 := he.even_add_odd ho
  have := h1.unique h2
  linarith

/-- **Catalan's constant as `Cl₂(π/2)`.**
`Cl₂(π/2) = Σ_{m≥0} (−1)^m/(2m+1)²` (`= G`, Catalan's constant). -/
theorem clausenTwo_pi_div_two :
    clausenTwo (π / 2) = ∑' m : ℕ, (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2 := by
  set f : ℕ → ℝ := fun n => Real.sin (n * (π / 2)) / (n : ℝ) ^ 2 with hf
  have hs := summable_clausenTwo (π / 2)
  have he : HasSum (fun m : ℕ => f (2 * m)) 0 := by
    refine hasSum_zero.congr_fun (fun m => ?_)
    simp only [hf]
    rw [show ((2 * m : ℕ) : ℝ) * (π / 2) = (m : ℝ) * π by push_cast; ring, Real.sin_nat_mul_pi,
      zero_div]
  have ho : HasSum (fun m : ℕ => f (2 * m + 1))
      (∑' m : ℕ, (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2) := by
    have hso : Summable (fun m : ℕ => f (2 * m + 1)) :=
      hs.comp_injective (fun a b h => by simpa using h)
    have hfun : (fun m : ℕ => f (2 * m + 1)) = fun m : ℕ => (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2 := by
      funext m
      simp only [hf]
      rw [show ((2 * m + 1 : ℕ) : ℝ) * (π / 2) = (m : ℝ) * π + π / 2 by push_cast; ring,
        Real.sin_add_pi_div_two, cos_nat_mul_pi']
      push_cast
      ring
    rw [← hfun]
    exact hso.hasSum
  have h2 := he.even_add_odd ho
  rw [zero_add] at h2
  exact (hasSum_clausenTwo (π / 2)).unique h2

/-- **Corpus Catalan carrier.** The corpus's `ClausenFunctionMathlibFiller.Catalan_constant`
(`= Cl_2(π/2)`) is the Catalan series `Σ_{m≥0} (−1)^m/(2m+1)²`. -/
theorem Cl_2_pi_div_two_eq_catalan_series :
    ClausenFunctionMathlibFiller.Catalan_constant = ∑' m : ℕ, (-1 : ℝ) ^ m / (2 * m + 1 : ℝ) ^ 2 := by
  rw [ClausenFunctionMathlibFiller.catalan_constant_eq_cl_2_pi_over_2, ← clausenTwo_eq_Cl_2,
    clausenTwo_pi_div_two]

end QOU.Transcendental.Polylog.Clausen
