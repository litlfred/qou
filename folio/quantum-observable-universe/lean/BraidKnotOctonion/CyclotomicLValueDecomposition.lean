import MathlibExt.Polylogarithm
import Mathlib.NumberTheory.GaussSum
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Ring.Finite
import Mathlib.Analysis.Complex.Basic

/-!
# Cyclotomic Cl_n decomposes into Dirichlet L-values (algebraic period-symbol core)

Compiled formalisation of
`prop:cyclotomic-l-value-decomposition` from
`folio/quantum-observable-universe/q-geometric-langlands/cyclotomic-l-value-decomposition.md`.

Scope. The `lean.ref` URI
`qou:QOU.BraidKnot.CyclotomicLValueDecomposition.twisted_char_sum_eq_inv_mul_gaussSum`
points to the finite Gauss-sum core of the decomposition: for a multiplicative character `χ`
and an additive character `ψ` of a finite commutative ring, the twisted character sum
`∑ₐ χ(a) ψ(u a)` equals `χ⁻¹(u) · G(χ, ψ)` for every unit `u`, and vanishes at `u = 0` when
`χ ≠ 1`. Summing this coefficient identity against `m⁻ⁿ` over `m ≥ 1` (the polylogarithm and
Dirichlet series as absolutely convergent series, `n ≥ 2`) is the analytic step of the
narrative proof. Section `Analytic` proves it for `K` prime (bean `qou-u7cl`):
`sum_char_mul_charPolylog` (`Σ_a χ(a) Li_n(ψ(a)) = G(χ, ψ) L(χ⁻¹, n)`), the parity split
(`sum_char_mul_im_eq_zero_of_even`, `sum_char_mul_re_eq_zero_of_odd`), and the two Clausen
forms (`sum_char_mul_re_of_even`, `sum_char_mul_im_of_odd`). Not yet formalised: the
inversion by character orthogonality with the trivial-character term `(K^{1-n} − 1) ζ(n)`.
`beta_3_from_jonquiere` is only the arithmetic step `(K - 1)(K - 2)/(3K³) = 1/32` at `K = 4`
of the `β(3)` corollary, with period symbol `pi3 : K` (`0` `Real.pi`); the conditional class
`LValueDecomposition` records the remaining chain and is not a proof of it.

References:
- [bloch2000] Bloch, Higher regulators and L-values.
- [zagier1986] Zagier, polylog / L-value identities.
- [lewin1981] Lewin, *Polylogarithms and Associated Functions*.
-/

namespace QOU.BraidKnot.CyclotomicLValueDecomposition

open Polylogarithm

open AddChar MulChar in
/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, finite Gauss-sum core).**
For a multiplicative character `χ` and an additive character `ψ` of a finite commutative ring
`F` (for the proposition, `F = ZMod K`, `K` prime, `ψ(x) = ζ_K^x`), with values in a domain:
for every unit `u`, `∑ₐ χ(a) ψ(u a) = χ⁻¹(u) · G(χ, ψ)`; and for `χ ≠ 1` the sum at `u = 0`
vanishes. These are the Fourier coefficients of `a ↦ χ(a)` that the narrative proof sums
against `m⁻ⁿ`. -/
theorem twisted_char_sum_eq_inv_mul_gaussSum {F : Type*} [CommRing F] [Fintype F]
    {R' : Type*} [CommRing R'] [IsDomain R']
    (χ : MulChar F R') (ψ : AddChar F R') :
    (∀ u : Fˣ, ∑ a, χ a * ψ ((u : F) * a) = χ⁻¹ (u : F) * gaussSum χ ψ) ∧
      (χ ≠ 1 → ∑ a, χ a * ψ (0 * a) = 0) := by
  refine ⟨fun u => ?_, fun hχ => ?_⟩
  · have h := gaussSum_mulShift χ ψ u
    have hinv : χ⁻¹ (u : F) * χ (u : F) = 1 := by
      rw [MulChar.inv_apply_eq_inv]
      exact Ring.inverse_mul_cancel _ (IsUnit.map χ u.isUnit)
    rw [← h, ← mul_assoc, hinv, one_mul]
    simp only [gaussSum, mulShift_apply]
  · simp only [zero_mul, AddChar.map_zero_eq_one, mul_one]
    exact MulChar.sum_eq_zero_of_ne_one hχ

/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, `β(3)` arithmetic step only).**
Forwards to `Polylogarithm.beta3_from_jonquiere` over any
characteristic-zero field `K` and period symbol `pi3 : K`. -/
theorem beta_3_from_jonquiere {K : Type*} [Field K] [CharZero K] (pi3 : K) :
    imLi3ZetaPredicted (4 : K) pi3 = beta3 pi3 :=
  Polylogarithm.beta3_from_jonquiere pi3

/-- **Conditional-class wrapper for the full L-value decomposition over `[Field K]`.**
Records the full chain `L(χ₄, 3) = Im Li₃(i) = β(3) = pi3 / 32` with period symbol `pi3 : K`
and Dirichlet series value `lChi4_3 : K`. -/
class LValueDecomposition (K : Type*) [Field K] (pi3 lChi4_3 : K) : Prop where
  /-- Identification of `L(χ₄, 3)` with `β(3) = pi3 / 32`. -/
  full_decomposition : lChi4_3 = beta3 pi3 ∧ beta3 pi3 = pi3 / 32

section Analytic

open AddChar MulChar

variable {K : ℕ} [Fact K.Prime]

/-- The twisted polylogarithm `Li_n(ψ(a)) = Σ_{m ≥ 1} ψ(a m) / m^n`. The `m = 0` term is
`ψ(0)/0 = 0` in Lean, so the sum may run over all of `ℕ`. -/
noncomputable def charPolylog (ψ : AddChar (ZMod K) ℂ) (n : ℕ) (a : ZMod K) : ℂ :=
  ∑' m : ℕ, ψ (a * m) / (m : ℂ) ^ n

/-- The Dirichlet series `L(χ, n) = Σ_{m ≥ 1} χ(m) / m^n` of a character mod `K`. -/
noncomputable def charLSeries (χ : MulChar (ZMod K) ℂ) (n : ℕ) : ℂ :=
  ∑' m : ℕ, χ (m : ZMod K) / (m : ℂ) ^ n

omit [Fact K.Prime] in
/-- Each term is bounded by `1/m^n`, so the series converge absolutely for `n ≥ 2`. -/
theorem summable_char_div_pow (f : ℕ → ℂ) (hf : ∀ m, ‖f m‖ ≤ 1) {n : ℕ} (hn : 2 ≤ n) :
    Summable fun m : ℕ => f m / (m : ℂ) ^ n := by
  apply Summable.of_norm_bounded (g := fun m : ℕ => 1 / (m : ℝ) ^ n)
  · exact Real.summable_one_div_nat_pow.mpr (by omega)
  · intro m
    rw [norm_div, norm_pow, Complex.norm_natCast]
    exact div_le_div_of_nonneg_right (hf m) (by positivity)

/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, analytic step).** For `K` prime, a
nontrivial multiplicative character `χ` and an additive character `ψ` of `ZMod K` with values
in `ℂ`, and `n ≥ 2`:
`Σ_a χ(a) Li_n(ψ(a)) = G(χ, ψ) · L(χ⁻¹, n)`.
It sums the finite core `twisted_char_sum_eq_inv_mul_gaussSum` against `m⁻ⁿ`: for `m` a unit
mod `K` the coefficient is `χ⁻¹(m) G(χ, ψ)`, and for `K ∣ m` it is `0 = χ⁻¹(0)`. -/
theorem sum_char_mul_charPolylog (χ : MulChar (ZMod K) ℂ) (hχ : χ ≠ 1)
    (ψ : AddChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) :
    ∑ a, χ a * charPolylog ψ n a = gaussSum χ ψ * charLSeries χ⁻¹ n := by
  have hsum : ∀ a : ZMod K, Summable fun m : ℕ => ψ (a * m) / (m : ℂ) ^ n :=
    fun a => summable_char_div_pow _ (fun m => (AddChar.norm_apply ψ _).le) hn
  simp only [charPolylog, charLSeries]
  rw [← tsum_mul_left]
  simp_rw [← tsum_mul_left]
  rw [← Summable.tsum_finsetSum fun a _ => (hsum a).mul_left (χ a)]
  congr 1
  funext m
  have hcore := twisted_char_sum_eq_inv_mul_gaussSum χ ψ
  by_cases hu : IsUnit (m : ZMod K)
  · have := hcore.1 hu.unit
    simp only [IsUnit.unit_spec] at this
    calc ∑ a, χ a * (ψ (a * m) / (m : ℂ) ^ n)
        = (∑ a, χ a * ψ ((m : ZMod K) * a)) / (m : ℂ) ^ n := by
          rw [Finset.sum_div]; congr 1; funext a; rw [mul_comm a]; ring
      _ = gaussSum χ ψ * (χ⁻¹ (m : ZMod K) / (m : ℂ) ^ n) := by rw [this]; ring
  · have h0 : (m : ZMod K) = 0 := by
      by_contra h; exact hu (Ne.isUnit h)
    have hinv : χ⁻¹ (m : ZMod K) = 0 := MulChar.map_nonunit _ hu
    rw [hinv, zero_div, mul_zero]
    have := hcore.2 hχ
    calc ∑ a, χ a * (ψ (a * m) / (m : ℂ) ^ n)
        = (∑ a, χ a * ψ (0 * a)) / (m : ℂ) ^ n := by
          rw [Finset.sum_div]; congr 1; funext a; rw [h0, mul_zero, zero_mul]; ring
      _ = 0 := by rw [this, zero_div]

/-- `Li_n(ψ(−a))` is the complex conjugate of `Li_n(ψ(a))`: `ψ` takes unit-norm values, so
`ψ(−x) = ψ(x)⁻¹ = conj ψ(x)`. -/
theorem charPolylog_neg (ψ : AddChar (ZMod K) ℂ) (n : ℕ) (a : ZMod K) :
    charPolylog ψ n (-a) = (starRingEnd ℂ) (charPolylog ψ n a) := by
  simp only [charPolylog, Complex.conj_tsum, map_div₀, map_pow, Complex.conj_natCast]
  congr 1; funext m
  rw [neg_mul, AddChar.map_neg_eq_inv, Complex.inv_eq_conj (AddChar.norm_apply ψ _)]

/-- **Parity split.** For an even character the imaginary parts cancel in the character sum,
and for an odd character the real parts cancel. -/
theorem sum_char_mul_im_eq_zero_of_even (χ : MulChar (ZMod K) ℂ) (hχ : χ (-1) = 1)
    (ψ : AddChar (ZMod K) ℂ) (n : ℕ) :
    ∑ a, χ a * ((charPolylog ψ n a).im : ℂ) = 0 := by
  have h : ∑ a, χ a * ((charPolylog ψ n a).im : ℂ) =
      ∑ a, χ (-a) * ((charPolylog ψ n (-a)).im : ℂ) :=
    (Fintype.sum_equiv (Equiv.neg _) _ _ fun a => rfl).symm
  have hneg : ∀ a, χ (-a) * ((charPolylog ψ n (-a)).im : ℂ) =
      -(χ a * ((charPolylog ψ n a).im : ℂ)) := by
    intro a
    rw [charPolylog_neg, Complex.conj_im, neg_eq_neg_one_mul a, map_mul, hχ]
    push_cast; ring
  simp_rw [hneg, Finset.sum_neg_distrib] at h
  linear_combination h / 2

theorem sum_char_mul_re_eq_zero_of_odd (χ : MulChar (ZMod K) ℂ) (hχ : χ (-1) = -1)
    (ψ : AddChar (ZMod K) ℂ) (n : ℕ) :
    ∑ a, χ a * ((charPolylog ψ n a).re : ℂ) = 0 := by
  have h : ∑ a, χ a * ((charPolylog ψ n a).re : ℂ) =
      ∑ a, χ (-a) * ((charPolylog ψ n (-a)).re : ℂ) :=
    (Fintype.sum_equiv (Equiv.neg _) _ _ fun a => rfl).symm
  have hneg : ∀ a, χ (-a) * ((charPolylog ψ n (-a)).re : ℂ) =
      -(χ a * ((charPolylog ψ n a).re : ℂ)) := by
    intro a
    rw [charPolylog_neg, Complex.conj_re, neg_eq_neg_one_mul a, map_mul, hχ]
    ring
  simp_rw [hneg, Finset.sum_neg_distrib] at h
  linear_combination h / 2

/-- **Clausen form, even characters.** For `χ ≠ 1` even, only the real (cosine) parts survive:
`Σ_a χ(a) Re Li_n(ψ(a)) = G(χ, ψ) L(χ⁻¹, n)`. With `ψ(x) = e^{2πix/K}` and `n` odd, the real
part is `Cl_n(2πa/K)`, the displayed formula with `ε_n = 1`. -/
theorem sum_char_mul_re_of_even (χ : MulChar (ZMod K) ℂ) (hχ1 : χ ≠ 1) (hχ : χ (-1) = 1)
    (ψ : AddChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) :
    ∑ a, χ a * ((charPolylog ψ n a).re : ℂ) = gaussSum χ ψ * charLSeries χ⁻¹ n := by
  rw [← sum_char_mul_charPolylog χ hχ1 ψ hn]
  have him := sum_char_mul_im_eq_zero_of_even χ hχ ψ n
  have : ∀ a, χ a * charPolylog ψ n a =
      χ a * ((charPolylog ψ n a).re : ℂ) + Complex.I * (χ a * ((charPolylog ψ n a).im : ℂ)) := by
    intro a; conv_lhs => rw [← Complex.re_add_im (charPolylog ψ n a)]
    ring
  simp_rw [this, Finset.sum_add_distrib, ← Finset.mul_sum, him, mul_zero, add_zero]

/-- **Clausen form, odd characters.** For `χ` odd, only the imaginary (sine) parts survive:
`i · Σ_a χ(a) Im Li_n(ψ(a)) = G(χ, ψ) L(χ⁻¹, n)`. With `ψ(x) = e^{2πix/K}` and `n` even, the
imaginary part is `Cl_n(2πa/K)`, the displayed formula with `ε_n = i`. -/
theorem sum_char_mul_im_of_odd (χ : MulChar (ZMod K) ℂ) (hχ : χ (-1) = -1)
    (ψ : AddChar (ZMod K) ℂ) {n : ℕ} (hn : 2 ≤ n) :
    Complex.I * ∑ a, χ a * ((charPolylog ψ n a).im : ℂ) = gaussSum χ ψ * charLSeries χ⁻¹ n := by
  have hχ1 : χ ≠ 1 := by
    rintro rfl
    rw [MulChar.one_apply isUnit_one.neg] at hχ
    have h2 : (2 : ℂ) = 0 := by linear_combination hχ
    norm_num at h2
  rw [← sum_char_mul_charPolylog χ hχ1 ψ hn]
  have hre := sum_char_mul_re_eq_zero_of_odd χ hχ ψ n
  have : ∀ a, χ a * charPolylog ψ n a =
      χ a * ((charPolylog ψ n a).re : ℂ) + Complex.I * (χ a * ((charPolylog ψ n a).im : ℂ)) := by
    intro a; conv_lhs => rw [← Complex.re_add_im (charPolylog ψ n a)]
    ring
  simp_rw [this, Finset.sum_add_distrib, ← Finset.mul_sum, hre, zero_add]

end Analytic

end QOU.BraidKnot.CyclotomicLValueDecomposition
