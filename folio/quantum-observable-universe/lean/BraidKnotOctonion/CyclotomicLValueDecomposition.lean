import MathlibExt.Polylogarithm
import Mathlib.NumberTheory.GaussSum
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Normed.Ring.Finite
import Mathlib.Analysis.Complex.Basic
import Mathlib.NumberTheory.DirichletCharacter.Orthogonality
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.Analysis.Complex.Polynomial.Basic
import QOU.Transcendental.MathlibExt.DirichletL

/-!
# Cyclotomic Cl_n decomposes into Dirichlet L-values (algebraic period-symbol core)

Compiled formalisation of
`prop:cyclotomic-l-value-decomposition` from
`folio/speculative-open-problems/q-geometric-langlands/cyclotomic-l-value-decomposition.md`.

Scope. The `lean.ref` URI
`qou:QOU.BraidKnot.CyclotomicLValueDecomposition.charPolylog_eq_zeta_add_gauss`
points to the inversion formula (below). Its finite core is
`twisted_char_sum_eq_inv_mul_gaussSum`: for a multiplicative character `χ`
and an additive character `ψ` of a finite commutative ring, the twisted character sum
`∑ₐ χ(a) ψ(u a)` equals `χ⁻¹(u) · G(χ, ψ)` for every unit `u`, and vanishes at `u = 0` when
`χ ≠ 1`. Summing this coefficient identity against `m⁻ⁿ` over `m ≥ 1` (the polylogarithm and
Dirichlet series as absolutely convergent series, `n ≥ 2`) is the analytic step of the
narrative proof. Section `Analytic` proves it for `K` prime (bean `qou-u7cl`):
`sum_char_mul_charPolylog` (`Σ_a χ(a) Li_n(ψ(a)) = G(χ, ψ) L(χ⁻¹, n)`), the parity split
(`sum_char_mul_im_eq_zero_of_even`, `sum_char_mul_re_eq_zero_of_odd`), and the two Clausen
forms (`sum_char_mul_re_of_even`, `sum_char_mul_im_of_odd`). For primitive `ψ` it also proves
the inversion: `sum_charPolylog` (`Σ_a Li_n(ψ(a)) = K^{1-n} ζ(n)`), the trivial-character term
`sum_one_mul_charPolylog` (`(K^{1-n} − 1) ζ(n)`), character orthogonality
`charPolylog_eq_sum_characters`, and the explicit formula `charPolylog_eq_zeta_add_gauss`:
`(K − 1) Li_n(ψ(b)) = (K^{1-n} − 1) ζ(n) + Σ_{χ ≠ 1} χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)` for each unit `b`.
Its parity-restricted (Clausen) form is `charPolylog_add_neg_eq_even` (real part: only even `χ`
and the `ζ(n)` term) and `charPolylog_sub_neg_eq_odd` (imaginary part: only odd `χ`), with
`charPolylog_add_neg_eq_re` identifying the two left sides as `2 Re` and `2i Im`.
`beta_3_from_jonquiere` is only the arithmetic step `(K - 1)(K - 2)/(3K³) = 1/32` at `K = 4`
of the `β(3)` corollary, with period symbol `pi3 : K` (`0` `Real.pi`). The conditional class
`LValueDecomposition` records the chain `L(χ₄, 3) = β(3) = pi3 / 32`; over `ℝ` it has the
instance `lValueDecomposition_real`, with `pi3 = π³` and `lChi4_3 = ∑' n, χ₄(n)/n³`, from
Euler's `β(3) = π³/32` (`DirichletL.beta3IsLChi4_3_holds`, Mathlib's Bernoulli Fourier series).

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

/-- `ζ(n) = Σ_{m ≥ 1} 1/m^n`, written over all of `ℕ` (the `m = 0` term is `1/0 = 0`). -/
noncomputable def zetaNat (n : ℕ) : ℂ := ∑' m : ℕ, 1 / (m : ℂ) ^ n

/-- At `a = 0` the twisted polylogarithm is `ζ(n)`. -/
theorem charPolylog_zero (ψ : AddChar (ZMod K) ℂ) (n : ℕ) :
    charPolylog ψ n 0 = zetaNat n := by
  simp [charPolylog, zetaNat]

/-- **Sum over all `a`.** For a primitive `ψ`, `Σ_a Li_n(ψ(a)) = K^{1-n} ζ(n)`, written as
`K / K^n · ζ(n)`: summing `ψ(a m)` over `a` gives `K` when `K ∣ m` and `0` otherwise, and the
surviving terms `m = K j` contribute `K / (K j)^n`. -/
theorem sum_charPolylog (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ} (hn : 2 ≤ n) :
    ∑ a, charPolylog ψ n a = (K : ℂ) / (K : ℂ) ^ n * zetaNat n := by
  have hsum : ∀ a : ZMod K, Summable fun m : ℕ => ψ (a * m) / (m : ℂ) ^ n :=
    fun a => summable_char_div_pow _ (fun m => (AddChar.norm_apply ψ _).le) hn
  simp only [charPolylog]
  rw [← Summable.tsum_finsetSum fun a _ => hsum a]
  simp_rw [← Finset.sum_div]
  have hK : (K : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Fact.out : K.Prime).ne_zero
  set f : ℕ → ℂ := fun m => (∑ a : ZMod K, ψ (a * m)) / (m : ℂ) ^ n with hf
  have hfm : ∀ m : ℕ, f m = if (m : ZMod K) = 0 then (K : ℂ) / (m : ℂ) ^ n else 0 := by
    intro m
    simp only [hf, AddChar.sum_mulShift (m : ZMod K) hψ, ZMod.card]
    split_ifs <;> simp
  have hinj : Function.Injective fun j : ℕ => K * j :=
    fun _ _ h => Nat.eq_of_mul_eq_mul_left (Fact.out : K.Prime).pos h
  have hsupp : Function.support f ⊆ Set.range fun j : ℕ => K * j := by
    intro m hm
    rw [Function.mem_support, hfm] at hm
    split_ifs at hm with h
    · obtain ⟨j, rfl⟩ := (ZMod.natCast_eq_zero_iff m K).mp h
      exact ⟨j, rfl⟩
    · exact absurd rfl hm
  rw [← hinj.tsum_eq hsupp, zetaNat, ← tsum_mul_left]
  congr 1
  funext j
  rw [hfm]
  simp only [Nat.cast_mul, ZMod.natCast_self, zero_mul, if_true, mul_pow]
  field_simp

/-- **The trivial-character term.** For a primitive `ψ`, the sum of `Li_n(ψ(a))` over the units
`a` (the trivial character's support) is `(K^{1-n} - 1) ζ(n)`. -/
theorem sum_one_mul_charPolylog (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) :
    ∑ a, (1 : MulChar (ZMod K) ℂ) a * charPolylog ψ n a =
      ((K : ℂ) / (K : ℂ) ^ n - 1) * zetaNat n := by
  have hsplit : ∀ a : ZMod K, charPolylog ψ n a =
      (1 : MulChar (ZMod K) ℂ) a * charPolylog ψ n a +
        if a = 0 then charPolylog ψ n a else 0 := by
    intro a
    by_cases ha : a = 0
    · subst ha; simp
    · simp [ha, MulChar.one_apply (Ne.isUnit ha)]
  have htot := sum_charPolylog ψ hψ hn
  rw [Finset.sum_congr rfl fun a _ => hsplit a, Finset.sum_add_distrib,
    Finset.sum_ite_eq' Finset.univ (0 : ZMod K), if_pos (Finset.mem_univ _),
    charPolylog_zero] at htot
  linear_combination htot

/-- **Theorem (`prop:cyclotomic-l-value-decomposition`, inversion).** For `K` prime, `ψ` a
primitive additive character, `n ≥ 2` and `b` a unit of `ZMod K`, character orthogonality
recovers each twisted polylogarithm from the twisted sums:
`(K - 1) Li_n(ψ(b)) = Σ_χ χ(b⁻¹) Σ_a χ(a) Li_n(ψ(a))`. The trivial character contributes
`(K^{1-n} - 1) ζ(n)` (`sum_one_mul_charPolylog`) and every other `χ` contributes
`χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)` (`sum_char_mul_charPolylog`). -/
theorem charPolylog_eq_sum_characters (ψ : AddChar (ZMod K) ℂ) (n : ℕ) {b : ZMod K}
    (hb : IsUnit b) :
    ((K : ℂ) - 1) * charPolylog ψ n b =
      ∑ χ : DirichletCharacter ℂ K, χ b⁻¹ * ∑ a, χ a * charPolylog ψ n a := by
  haveI : NeZero K := ⟨(Fact.out : K.Prime).ne_zero⟩
  simp_rw [Finset.mul_sum, ← mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.sum_mul, DirichletCharacter.sum_char_inv_mul_char_eq ℂ hb,
    ite_mul, zero_mul, Finset.sum_ite_eq Finset.univ b, if_pos (Finset.mem_univ _),
    Nat.totient_prime (Fact.out : K.Prime)]
  rw [Nat.cast_sub (Fact.out : K.Prime).one_le, Nat.cast_one]

/-- **Corollary: the explicit Clausen-value formula.** Combining the inversion with the two
twisted-sum evaluations, for primitive `ψ`, `n ≥ 2` and a unit `b`:
`(K - 1) Li_n(ψ(b)) = (K^{1-n} - 1) ζ(n) + Σ_{χ ≠ 1} χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)`. -/
theorem charPolylog_eq_zeta_add_gauss [DecidableEq (DirichletCharacter ℂ K)]
    (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) {b : ZMod K} (hb : IsUnit b) :
    ((K : ℂ) - 1) * charPolylog ψ n b =
      ((K : ℂ) / (K : ℂ) ^ n - 1) * zetaNat n +
        ∑ χ ∈ Finset.univ.erase (1 : DirichletCharacter ℂ K),
          χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) := by
  rw [charPolylog_eq_sum_characters ψ n hb,
    ← Finset.add_sum_erase _ _ (Finset.mem_univ (1 : DirichletCharacter ℂ K))]
  congr 1
  · have hb' : IsUnit b⁻¹ := isUnit_iff_ne_zero.mpr (inv_ne_zero (isUnit_iff_ne_zero.mp hb))
    rw [MulChar.one_apply hb', one_mul]
    exact sum_one_mul_charPolylog ψ hψ hn
  · refine Finset.sum_congr rfl fun χ hχ => ?_
    rw [sum_char_mul_charPolylog χ (Finset.ne_of_mem_erase hχ) ψ hn]

/-- `χ((-b)⁻¹) = χ(-1) χ(b⁻¹)`. -/
theorem char_neg_inv (χ : DirichletCharacter ℂ K) (b : ZMod K) :
    χ (-b)⁻¹ = χ (-1) * χ b⁻¹ := by
  rw [inv_neg, neg_eq_neg_one_mul, map_mul]

/-- **Parity-restricted inversion, even part.** Adding the inversion at `b` and `-b`, the
character `χ` enters with weight `1 + χ(-1)`, which is `2` for even `χ` and `0` for odd `χ`:
`(K - 1)(Li_n(ψ(b)) + Li_n(ψ(-b))) = 2(K^{1-n} - 1) ζ(n) + 2 Σ_{χ ≠ 1 even} χ(b⁻¹) G(χ, ψ) L(χ⁻¹, n)`.
Since `Li_n(ψ(-b))` is the conjugate of `Li_n(ψ(b))` (`charPolylog_neg`), the left side is
`2(K - 1) Re Li_n(ψ(b))`; for `ψ(x) = e^{2πix/K}` this is the cosine sum, the Clausen value at
odd `n`. -/
theorem charPolylog_add_neg_eq_even [DecidableEq (DirichletCharacter ℂ K)]
    [∀ χ : DirichletCharacter ℂ K, Decidable (χ (-1) = 1)]
    (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) {b : ZMod K} (hb : IsUnit b) :
    ((K : ℂ) - 1) * (charPolylog ψ n b + charPolylog ψ n (-b)) =
      2 * (((K : ℂ) / (K : ℂ) ^ n - 1) * zetaNat n) +
        2 * ∑ χ ∈ (Finset.univ.erase (1 : DirichletCharacter ℂ K)).filter (fun χ => χ (-1) = 1),
          χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) := by
  have hnb : IsUnit (-b) := hb.neg
  rw [mul_add, charPolylog_eq_zeta_add_gauss ψ hψ hn hb,
    charPolylog_eq_zeta_add_gauss ψ hψ hn hnb, Finset.sum_filter, Finset.mul_sum]
  have : ∀ χ ∈ Finset.univ.erase (1 : DirichletCharacter ℂ K),
      χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) + χ (-b)⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n)
        = 2 * (if χ (-1) = 1 then χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) else 0) := by
    intro χ _
    rw [char_neg_inv]
    rcases χ.even_or_odd with h | h
    · have h : χ (-1) = 1 := h
      rw [if_pos h, h]; ring
    · have h : χ (-1) = -1 := h
      have h' : χ (-1) ≠ 1 := by rw [h]; norm_num
      rw [if_neg h', h]; ring
  rw [← Finset.sum_congr rfl this, Finset.sum_add_distrib]
  ring

/-- **Parity-restricted inversion, odd part.** Subtracting, `χ` enters with weight
`1 - χ(-1)`: only odd characters survive and the trivial-character `ζ(n)` term cancels.
The left side is `2i(K - 1) Im Li_n(ψ(b))`, the sine sum, which is the Clausen value at even
`n`. -/
theorem charPolylog_sub_neg_eq_odd [DecidableEq (DirichletCharacter ℂ K)]
    [∀ χ : DirichletCharacter ℂ K, Decidable (χ (-1) = -1)]
    (ψ : AddChar (ZMod K) ℂ) (hψ : ψ.IsPrimitive) {n : ℕ}
    (hn : 2 ≤ n) {b : ZMod K} (hb : IsUnit b) :
    ((K : ℂ) - 1) * (charPolylog ψ n b - charPolylog ψ n (-b)) =
      2 * ∑ χ ∈ (Finset.univ.erase (1 : DirichletCharacter ℂ K)).filter (fun χ => χ (-1) = -1),
          χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) := by
  have hnb : IsUnit (-b) := hb.neg
  rw [mul_sub, charPolylog_eq_zeta_add_gauss ψ hψ hn hb,
    charPolylog_eq_zeta_add_gauss ψ hψ hn hnb, Finset.sum_filter, Finset.mul_sum]
  have : ∀ χ ∈ Finset.univ.erase (1 : DirichletCharacter ℂ K),
      χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) - χ (-b)⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n)
        = 2 * (if χ (-1) = -1 then χ b⁻¹ * (gaussSum χ ψ * charLSeries χ⁻¹ n) else 0) := by
    intro χ _
    rw [char_neg_inv]
    rcases χ.even_or_odd with h | h
    · have h : χ (-1) = 1 := h
      have h' : χ (-1) ≠ -1 := by rw [h]; norm_num
      rw [if_neg h', h]; ring
    · have h : χ (-1) = -1 := h
      rw [if_pos h, h]; ring
  rw [← Finset.sum_congr rfl this, Finset.sum_sub_distrib]
  ring

/-- `Li_n(ψ(b)) + Li_n(ψ(-b)) = 2 Re Li_n(ψ(b))` and `Li_n(ψ(b)) - Li_n(ψ(-b)) = 2i Im Li_n(ψ(b))`:
the left sides of the two parity-restricted inversions are the real (cosine) and imaginary
(sine) parts. -/
theorem charPolylog_add_neg_eq_re (ψ : AddChar (ZMod K) ℂ) (n : ℕ) (b : ZMod K) :
    charPolylog ψ n b + charPolylog ψ n (-b) = 2 * ((charPolylog ψ n b).re : ℂ) ∧
      charPolylog ψ n b - charPolylog ψ n (-b) =
        2 * Complex.I * ((charPolylog ψ n b).im : ℂ) := by
  rw [charPolylog_neg]
  constructor
  · rw [Complex.add_conj]; push_cast; ring
  · rw [Complex.sub_conj]; push_cast; ring

end Analytic

/-- **`L(χ₄, 3) = β(3) = π³/32` over `ℝ`.** The conditional class `LValueDecomposition` holds
at `pi3 = π³` with `lChi4_3` the Dirichlet series `∑' n, χ₄(n)/n³`: the series sums to
`π³/32` by Euler's evaluation (`DirichletL.beta3IsLChi4_3_holds`), and `β(3) = pi3/32` is the
definition of `beta3`. -/
instance lValueDecomposition_real :
    LValueDecomposition ℝ (Real.pi ^ 3)
      (∑' n : ℕ, DirichletL.chi4 n / (n : ℝ) ^ 3) where
  full_decomposition := ⟨DirichletL.beta3IsLChi4_3_holds.tsum_eq, rfl⟩

end QOU.BraidKnot.CyclotomicLValueDecomposition
