import Mathlib.NumberTheory.Bernoulli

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
* `KummerCongruence p`: the general statement, as a named Prop with its citation.
* Explicit instances at `p = 5` and `p = 7`, the second `5`-adic level
  (`kummer_5_2_22_mod25`), and the excluded pole class at `p = 7`, `k = 6`.

Reference: L. C. Washington, *Introduction to Cyclotomic Fields*, 2nd ed., GTM 83 (1997),
Corollary 5.14 and §5.2.
-/

namespace QOU.Infra.Kummer

open Finset

/-- The `p`-regularised value `ζ*(1−k) = −(1 − p^{k−1}) · B_k / k`, with Mathlib's `bernoulli`.
For even `k ≥ 2`, Mathlib gives `riemannZeta (1 − k) = −B_k / k`, so this is `ζ(1−k)` with
its Euler factor at `p` removed. -/
def zetaReg (p k : ℕ) : ℚ := -(1 - (p : ℚ) ^ (k - 1)) * bernoulli k / k

/-- `a ≡ b` mod `p^e`: `a − b = p^e · n / d` with `d` an integer prime to `p`. -/
def CongrModPow (p e : ℕ) (a b : ℚ) : Prop :=
  ∃ n d : ℤ, ¬ (p : ℤ) ∣ d ∧ a - b = (p : ℚ) ^ e * n / d

/-- **Kummer's congruences (cited, not proved here).** For an odd prime `p` and even
`k, k' ≥ 2` with `k ≡ k'` mod `(p − 1) p^{e−1}` and `p − 1 ∤ k`, the regularised values agree
mod `p^e`. Ref: Washington, *Introduction to Cyclotomic Fields*, Cor. 5.14. -/
def KummerCongruence (p : ℕ) : Prop :=
  ∀ e k k' : ℕ, 1 ≤ e → 2 ≤ k → 2 ≤ k' → Even k → Even k' → ¬ (p - 1) ∣ k →
    k ≡ k' [MOD (p - 1) * p ^ (e - 1)] → CongrModPow p e (zetaReg p k) (zetaReg p k')

/-! ## Bernoulli values, computed from the recursion -/

private theorem b'_5 : bernoulli' 5 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_6 : bernoulli' 6 = 1/42 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5]
  norm_num [Nat.choose]

private theorem b'_7 : bernoulli' 7 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_8 : bernoulli' 8 = -1/30 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7]
  norm_num [Nat.choose]

private theorem b'_9 : bernoulli' 9 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_10 : bernoulli' 10 = 5/66 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9]
  norm_num [Nat.choose]

private theorem b'_11 : bernoulli' 11 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_12 : bernoulli' 12 = -691/2730 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11]
  norm_num [Nat.choose]

private theorem b'_13 : bernoulli' 13 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_14 : bernoulli' 14 = 7/6 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13]
  norm_num [Nat.choose]

private theorem b'_15 : bernoulli' 15 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_16 : bernoulli' 16 = -3617/510 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13, b'_14, b'_15]
  norm_num [Nat.choose]

private theorem b'_17 : bernoulli' 17 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_18 : bernoulli' 18 = 43867/798 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13, b'_14, b'_15, b'_16, b'_17]
  norm_num [Nat.choose]

private theorem b'_19 : bernoulli' 19 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

private theorem b'_20 : bernoulli' 20 = -174611/330 := by
  rw [bernoulli'_def]
  simp only [sum_range_succ, sum_range_zero, bernoulli'_zero, bernoulli'_one, bernoulli'_two, bernoulli'_three, bernoulli'_four, b'_5, b'_6, b'_7, b'_8, b'_9, b'_10, b'_11, b'_12, b'_13, b'_14, b'_15, b'_16, b'_17, b'_18, b'_19]
  norm_num [Nat.choose]

private theorem b'_21 : bernoulli' 21 = 0 :=
  bernoulli'_odd_eq_zero (by decide) (by norm_num)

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

end QOU.Infra.Kummer
