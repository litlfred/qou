import Mathlib.NumberTheory.Bernoulli
import MathlibExt.VonStaudtClausen

/-!
# Kummer congruences: the first step toward the `p`-adic zeta function

The values `ζ(1−k) = −B_k/k` (`k ≥ 2` even) are rational. In QOU they come with no analytic
continuation, as constant terms of the rational polylogarithms `Li_{−k}(q)` at `q = 1`
(`MathlibExt.NegativePolylogRational`, PR #11397) and as finite root-of-unity sums
(distribution relation, PR #11417). Removing the Euler factor at `p` gives the regularised values

`ζ*(1−k) = −(1 − p^{k−1}) · B_k / k`  (`zetaReg p k`).

Kummer's congruences say these values are `p`-adically continuous in `k` on each residue class
mod `p − 1` (excluding the class `k ≡ 0`, where the pole sits). That continuity is exactly what
lets them be interpolated by one element of the Iwasawa algebra `ℤ_p⟦T⟧`, the Kubota–Leopoldt
`p`-adic zeta function `ζ_p`. This is analytic continuation done purely algebraically, from the
values at negative integers and congruences between them. The Habiro ring maps into the
completions `ℤ_p⟦q − ζ⟧`, which is how the QOU tower meets this construction.

**Honest scope.** This continues `ζ_p`, a function of a `p`-adic variable. It says nothing about
the complex `ζ(s)` off the negative integers, and nothing about its zeros.

Contents (sorry-free, axiom-free; every value is computed from Mathlib's `bernoulli'_def`):
* `zetaReg p k`, `CongrModPow p e a b` (`a ≡ b` mod `p^e` for `p`-integral differences).
* `KummerCongruence p`: the general statement. It is proved for every prime `p` in
  `MathlibExt.KummerAdams` (`kummerCongruence`).
* `kummerCongruence_level_one`: **the first level (`e = 1`) proved for every prime `p`**, under
  the extra hypothesis `p ∤ k, k'` (from `MathlibExt.VonStaudtClausen`). Every level with
  `p ∤ k, k'` is `MathlibExt.KummerLevels` (`kummerCongruence_coprime`, Voronoi's congruence
  over the units mod `p^e`), and the classes `p ∣ k`, with Adams' theorem, are
  `MathlibExt.KummerAdams`.
* Explicit instances at `p = 5` and `p = 7`, the second `5`-adic level
  (`kummer_5_2_22_mod25`), and the excluded pole class at `p = 7`, `k = 6`.

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83 (1997),
Corollary 5.14 and §5.2.
-/

namespace Kummer

open Finset

/-- The `p`-regularised value `ζ*(1−k) = −(1 − p^{k−1}) · B_k / k`, with Mathlib's `bernoulli`.
For even `k ≥ 2`, Mathlib gives `riemannZeta (1 − k) = −B_k / k`, so this is `ζ(1−k)` with
its Euler factor at `p` removed. -/
def zetaReg (p k : ℕ) : ℚ := -(1 - (p : ℚ) ^ (k - 1)) * bernoulli k / k

/-- `a ≡ b` mod `p^e`: `a − b = p^e · n / d` with `d` an integer prime to `p`. -/
def CongrModPow (p e : ℕ) (a b : ℚ) : Prop :=
  ∃ n d : ℤ, ¬ (p : ℤ) ∣ d ∧ a - b = (p : ℚ) ^ e * n / d

/-- **Kummer's congruences** (proved for every prime as
`MathlibExt.KummerAdams.kummerCongruence`). For an odd prime `p` and even
`k, k' ≥ 2` with `k ≡ k'` mod `(p − 1) p^{e−1}` and `p − 1 ∤ k`, the regularised values agree
mod `p^e`. Ref: Washington, *Introduction to Cyclotomic Fields*, Cor. 5.14. -/
def KummerCongruence (p : ℕ) : Prop :=
  ∀ e k k' : ℕ, 1 ≤ e → 2 ≤ k → 2 ≤ k' → Even k → Even k' → ¬ (p - 1) ∣ k →
    k ≡ k' [MOD (p - 1) * p ^ (e - 1)] → CongrModPow p e (zetaReg p k) (zetaReg p k')

/-! ## Bernoulli values, computed from the recursion -/

private theorem b'_5 : bernoulli' 5 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_6 : bernoulli' 6 = 1/42 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5]
  norm_num [Nat.choose]

private theorem b'_7 : bernoulli' 7 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_8 : bernoulli' 8 = -1/30 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7]
  norm_num [Nat.choose]

private theorem b'_9 : bernoulli' 9 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_10 : bernoulli' 10 = 5/66 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9]
  norm_num [Nat.choose]

private theorem b'_11 : bernoulli' 11 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_12 : bernoulli' 12 = -691/2730 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11]
  norm_num [Nat.choose]

private theorem b'_13 : bernoulli' 13 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_14 : bernoulli' 14 = 7/6 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13]
  norm_num [Nat.choose]

private theorem b'_15 : bernoulli' 15 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_16 : bernoulli' 16 = -3617/510 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13, b'_14, b'_15]
  norm_num [Nat.choose]

private theorem b'_17 : bernoulli' 17 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_18 : bernoulli' 18 = 43867/798 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13, b'_14, b'_15, b'_16, b'_17]
  norm_num [Nat.choose]

private theorem b'_19 : bernoulli' 19 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_20 : bernoulli' 20 = -174611/330 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13, b'_14, b'_15, b'_16, b'_17, b'_18, b'_19]
  norm_num [Nat.choose]

private theorem b'_21 : bernoulli' 21 = 0 :=
  bernoulli'_eq_zero_of_odd (by decide) (by norm_num)

private theorem b'_22 : bernoulli' 22 = 854513/138 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13, b'_14, b'_15, b'_16, b'_17, b'_18, b'_19, b'_20, b'_21]
  norm_num [Nat.choose]

/-! ## Explicit congruences -/

/-- Kummer congruence at `p = 5`: `ζ*(1−2) ≡ ζ*(1−6)` mod `5` (`2 ≡ 6` mod `4`). -/
theorem kummer_5_2_6 : CongrModPow 5 1 (zetaReg 5 2) (zetaReg 5 6) :=
  ⟨-152, 63, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), bernoulli'_two, b'_6]
    norm_num⟩

/-- Kummer congruence at `p = 5`: `ζ*(1−6) ≡ ζ*(1−10)` mod `5` (`6 ≡ 10` mod `4`). -/
theorem kummer_5_6_10 : CongrModPow 5 1 (zetaReg 5 6) (zetaReg 5 10) :=
  ⟨-2049062, 693, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), b'_6, b'_10]
    norm_num⟩

/-- Kummer congruence at `p = 5`: `ζ*(1−10) ≡ ζ*(1−14)` mod `5` (`10 ≡ 14` mod `4`). -/
theorem kummer_5_10_14 : CongrModPow 5 1 (zetaReg 5 10) (zetaReg 5 14) :=
  ⟨-671289062, 33, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), b'_10, b'_14]
    norm_num⟩

/-- Kummer congruence at `p = 5`: `ζ*(1−2) ≡ ζ*(1−10)` mod `5` (`2 ≡ 10` mod `4`). -/
theorem kummer_5_2_10 : CongrModPow 5 1 (zetaReg 5 2) (zetaReg 5 10) :=
  ⟨-97654, 33, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), bernoulli'_two, b'_10]
    norm_num⟩

/-- Kummer congruence at `p = 7`: `ζ*(1−2) ≡ ζ*(1−8)` mod `7` (`2 ≡ 8` mod `6`). -/
theorem kummer_7_2_8 : CongrModPow 7 1 (zetaReg 7 2) (zetaReg 7 8) :=
  ⟨19611, 40, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), bernoulli'_two, b'_8]
    norm_num⟩

/-- Kummer congruence at `p = 7`: `ζ*(1−4) ≡ ζ*(1−10)` mod `7` (`4 ≡ 10` mod `6`). -/
theorem kummer_7_4_10 : CongrModPow 7 1 (zetaReg 7 4) (zetaReg 7 10) :=
  ⟨-9608091, 220, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), bernoulli'_four, b'_10]
    norm_num⟩

/-- Kummer congruence at `p = 7`: `ζ*(1−8) ≡ ζ*(1−14)` mod `7` (`8 ≡ 14` mod `6`). -/
theorem kummer_7_8_14 : CongrModPow 7 1 (zetaReg 7 8) (zetaReg 7 14) :=
  ⟨-46137643611, 40, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), b'_8, b'_14]
    norm_num⟩

/-- **Second level of `5`-adic continuity**: `k = 2` and `k' = 22` agree mod `20 = 5·4`,
and `ζ*(1−2) ≡ ζ*(1−22)` holds mod `25`. -/
theorem kummer_5_2_22_mod25 : CongrModPow 5 2 (zetaReg 5 2) (zetaReg 5 22) :=
  ⟨-370421409606932816, 69, by decide, by
    rw [zetaReg, zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide),
      bernoulli_eq_bernoulli'_of_ne_one (by decide), bernoulli'_two, b'_22]
    norm_num⟩

/-- **The excluded class is the pole.** At `p = 7`, `k = 6` has `p − 1 ∣ k`, and the
regularised value `ζ*(1−6) = 2801/42` has `7` in its denominator
(von Staudt–Clausen): the `p`-adic zeta has its pole on this residue class. -/
theorem zetaReg_7_6 : zetaReg 7 6 = 2801/42 := by
  rw [zetaReg, bernoulli_eq_bernoulli'_of_ne_one (by decide), b'_6]
  norm_num

/-! ## The first level, for every prime -/

open VonStaudt in
/-- `‖a − b‖_p ≤ 1/p` gives `a ≡ b (mod p)` in the sense of `CongrModPow`. -/
theorem congrModPow_one_of_padicNorm_le {p : ℕ} [hp : Fact p.Prime] {a b : ℚ}
    (h : padicNorm p (a - b) ≤ (p : ℚ)⁻¹) : CongrModPow p 1 a b := by
  set y := (a - b) / p with hy
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.out.ne_zero
  have hyle : padicNorm p y ≤ 1 := by
    rw [hy, padicNorm.div, padicNorm.padicNorm_p_of_prime, div_le_one₀ (inv_pos.2
      (by exact_mod_cast hp.out.pos))]
    exact h
  refine ⟨y.num, y.den, not_dvd_den_of_padicNorm_le_one hyle, ?_⟩
  rw [pow_one, mul_div_assoc, show ((y.den : ℤ) : ℚ) = (y.den : ℚ) by norm_cast, Rat.num_div_den,
    hy]
  exact (mul_div_cancel₀ (a - b) hp0).symm

open VonStaudt in
/-- The regularised values are `p`-adically close along `k, k + t(p − 1)` (`p ≥ 5`, `p ∤ k, k'`). -/
theorem padicNorm_zetaReg_sub_le {p : ℕ} [hp : Fact p.Prime] (hp5 : 5 ≤ p) (k t : ℕ)
    (hk2 : 2 ≤ k) (hke : Even k) (hk : ¬ (p - 1) ∣ k) (hpk : ¬ p ∣ k)
    (hpk' : ¬ p ∣ k + t * (p - 1)) :
    padicNorm p (zetaReg p k - zetaReg p (k + t * (p - 1))) ≤ (p : ℚ)⁻¹ := by
  have hcross := padicNorm_bernoulli_cross_le hp5 k t hk2 hke hk
  set k' := k + t * (p - 1) with hk'
  have hk'd : ¬ (p - 1) ∣ k' := fun h =>
    hk ((Nat.dvd_add_left (dvd_mul_left (p - 1) t)).1 h)
  have hnk : padicNorm p (k : ℚ) = 1 := (padicNorm.nat_eq_one_iff k).2 hpk
  have hnk' : padicNorm p (k' : ℚ) = 1 := (padicNorm.nat_eq_one_iff k').2 hpk'
  have hk0 : (k : ℚ) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
  have hk'0 : (k' : ℚ) ≠ 0 := by exact_mod_cast (by omega : k' ≠ 0)
  have hpinv0 : (0 : ℚ) ≤ (p : ℚ)⁻¹ := inv_nonneg.2 (Nat.cast_nonneg _)
  have hpinv1 : (p : ℚ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by exact_mod_cast hp.out.one_le)
  -- the Euler factor `p^{n-1} B_n / n` is `≡ 0 (mod p)` for `n ≥ 2`, `(p − 1) ∤ n`, `p ∤ n`
  have euler : ∀ n : ℕ, 2 ≤ n → ¬ (p - 1) ∣ n → padicNorm p (n : ℚ) = 1 →
      padicNorm p ((p : ℚ) ^ (n - 1) * bernoulli n / n) ≤ (p : ℚ)⁻¹ := by
    intro n hn hnd hnn
    rw [padicNorm.div, padicNorm.mul, hnn, div_one, padicNorm_p_pow]
    calc _ ≤ (p : ℚ)⁻¹ ^ (n - 1) * 1 := by
          gcongr
          exact padicNorm_bernoulli_le_one n hnd
      _ ≤ (p : ℚ)⁻¹ := by rw [mul_one]; exact pow_le_of_le_one hpinv0 hpinv1 (by omega)
  have hsplit : zetaReg p k - zetaReg p k' =
      ((k : ℚ) * bernoulli k' - (k' : ℚ) * bernoulli k) / ((k : ℚ) * k') +
        ((p : ℚ) ^ (k - 1) * bernoulli k / k + -((p : ℚ) ^ (k' - 1) * bernoulli k' / k')) := by
    unfold zetaReg; simp only [div_eq_mul_inv, mul_inv]
    have ek := mul_inv_cancel₀ hk0
    have ek' := mul_inv_cancel₀ hk'0
    linear_combination (-(bernoulli k' * (k' : ℚ)⁻¹)) * ek
      + (bernoulli k * (k : ℚ)⁻¹) * ek'
  rw [hsplit]
  refine padicNorm.nonarchimedean.trans (max_le ?_ (padicNorm.nonarchimedean.trans (max_le ?_ ?_)))
  · rw [padicNorm.div, padicNorm.mul, hnk, hnk', mul_one, div_one]; exact hcross
  · exact euler k hk2 hk hnk
  · rw [padicNorm.neg]; exact euler k' (by omega) hk'd hnk'

/-- **Kummer's congruence at the first level.** For every prime `p`, even `k, k' ≥ 2` with
`k ≡ k' (mod p − 1)`, `(p − 1) ∤ k`, and `p ∤ k, k'`:
`ζ*(1−k) ≡ ζ*(1−k') (mod p)`. For `p = 2, 3` the hypotheses are vacuous (`p − 1 ∣` every even
`k`); for `p ≥ 5` this is `padicNorm_zetaReg_sub_le`. -/
theorem kummer_mod_p {p : ℕ} [hp : Fact p.Prime] {k k' : ℕ} (hk2 : 2 ≤ k) (hk'2 : 2 ≤ k')
    (hke : Even k) (hk'e : Even k') (hk : ¬ (p - 1) ∣ k) (hpk : ¬ p ∣ k) (hpk' : ¬ p ∣ k')
    (hkk : k ≡ k' [MOD p - 1]) : CongrModPow p 1 (zetaReg p k) (zetaReg p k') := by
  have hp2 := hp.out.two_le
  rcases Nat.lt_or_ge p 5 with hp5 | hp5
  · exfalso
    have : p - 1 ∣ 2 := by
      interval_cases p
      · exact one_dvd _
      · exact dvd_refl _
      · exact absurd hp.out (by decide)
    exact hk (this.trans (even_iff_two_dvd.1 hke))
  apply congrModPow_one_of_padicNorm_le
  rcases le_total k k' with hle | hle
  · obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hle).1 hkk
    have hk' : k' = k + t * (p - 1) := by
      have := Nat.sub_add_cancel hle; rw [ht] at this; rw [mul_comm]; omega
    subst hk'
    exact padicNorm_zetaReg_sub_le hp5 k t hk2 hke hk hpk hpk'
  · obtain ⟨t, ht⟩ := (Nat.modEq_iff_dvd' hle).1 hkk.symm
    have hk : k = k' + t * (p - 1) := by
      have := Nat.sub_add_cancel hle; rw [ht] at this; rw [mul_comm]; omega
    have hk'd : ¬ (p - 1) ∣ k' := fun h => by
      apply ‹¬ (p - 1) ∣ k›; rw [hk]; exact dvd_add h (dvd_mul_left _ _)
    rw [← padicNorm.neg, neg_sub]
    subst hk
    exact padicNorm_zetaReg_sub_le hp5 k' t hk'2 hk'e hk'd hpk' hpk

/-- **`KummerCongruence p` at level `e = 1`, for every prime `p`, when `p ∤ k, k'`.** The
levels `e ≥ 2` (with `p ∤ k, k'`) are `MathlibExt.KummerLevels.kummerCongruence_coprime`; the
full statement is `MathlibExt.KummerAdams.kummerCongruence`. -/
theorem kummerCongruence_level_one (p : ℕ) [Fact p.Prime] :
    ∀ k k' : ℕ, 2 ≤ k → 2 ≤ k' → Even k → Even k' → ¬ (p - 1) ∣ k → ¬ p ∣ k → ¬ p ∣ k' →
      k ≡ k' [MOD (p - 1) * p ^ (1 - 1)] → CongrModPow p 1 (zetaReg p k) (zetaReg p k') := by
  intro k k' hk2 hk'2 hke hk'e hk hpk hpk' hkk
  simp only [Nat.sub_self, pow_zero, mul_one] at hkk
  exact kummer_mod_p hk2 hk'2 hke hk'e hk hpk hpk' hkk

end Kummer
