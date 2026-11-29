-- TODO upstream: Mathlib.RingTheory.FormalGroup.DistPowCoeff
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.CharP.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Nat.Multiplicity
import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Chapter 5 of the 2005 thesis: the coefficient of `δ_{x^{p^{r+1}}}` in `δ_{x^{p^r}}^p`

F. C. Leitner, *Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic*,
thesis, U. Arizona 2005, Remark 5.1.1.3. By (5.1.1.1.2), `δ_{x^I} δ_{x^J} = C(I+J, I) δ_{x^{I+J}}`
plus lower terms, so the leading coefficient of `δ_{x^{p^r}}^p` is
`c_r = ∏_{j=1}^{p-1} C((j+1)p^r, p^r)`. The thesis prints `p!`.

Erratum E5.1 (in the folio's errata list) says:

* `c_r = (p^{r+1})! / ((p^r)!)^p`, which is `p!` only for `r = 0`;
* the conclusion `c_r = 0` in characteristic `p` still holds.

This file proves both: `distPowCoeff_mul_factorial_pow`, `distPowCoeff_zero` and `distPowCoeff_cast_eq_zero`. It also
proves `padicValNat_distPowCoeff`, that `c_r` has `p`-adic valuation exactly `1`, as `p!` has. That is
the fact used in the suspected erratum E7.4, which concerns the relation `F'_η = p! η^p − R_η`
over `ℤ_p`.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Remark 5.1.1.3, Ch. 7.
-/

open Finset

namespace Nat

/-- `(∏_{j<m} C((j+1)a, a)) · (a!)^m = (m a)!`. -/
theorem prod_choose_mul_factorial_pow (a : ℕ) : ∀ m : ℕ,
    (∏ j ∈ range m, ((j + 1) * a).choose a) * (a !) ^ m = (m * a)!
  | 0 => by simp
  | m + 1 => by
    have h := Nat.choose_mul_factorial_mul_factorial (n := (m + 1) * a) (k := a)
      (by nlinarith)
    rw [show (m + 1) * a - a = m * a by rw [add_mul, one_mul, Nat.add_sub_cancel]] at h
    rw [prod_range_succ, pow_succ, ← h, ← prod_choose_mul_factorial_pow a m]
    ring

end Nat

namespace FormalGroup

open Nat

/-- The leading coefficient `c_r = ∏_{j=1}^{p-1} C((j+1)p^r, p^r)` of `δ_{x^{p^r}}^p`
(Remark 5.1.1.3; the factor `j = 0` is `1`). -/
def distPowCoeff (p r : ℕ) : ℕ :=
  ∏ j ∈ range p, ((j + 1) * p ^ r).choose (p ^ r)

/-- Erratum E5.1: `c_r · ((p^r)!)^p = (p^{r+1})!`. -/
theorem distPowCoeff_mul_factorial_pow (p r : ℕ) :
    distPowCoeff p r * ((p ^ r)!) ^ p = (p ^ (r + 1))! := by
  rw [distPowCoeff, prod_choose_mul_factorial_pow, pow_succ']

/-- For `r = 0` the coefficient is `p!`, as printed. -/
theorem distPowCoeff_zero (p : ℕ) : distPowCoeff p 0 = p ! := by
  have h := distPowCoeff_mul_factorial_pow p 0
  simpa using h

/-- `p ∣ c_r`: the factor `j = p − 1` is `C(p^{r+1}, p^r)`. -/
theorem prime_dvd_distPowCoeff {p : ℕ} (hp : p.Prime) (r : ℕ) : p ∣ distPowCoeff p r := by
  have hmem : p - 1 ∈ range p := mem_range.mpr (Nat.sub_lt hp.pos one_pos)
  refine dvd_trans ?_ (dvd_prod_of_mem _ hmem)
  rw [Nat.sub_add_cancel hp.one_lt.le, ← pow_succ']
  refine hp.dvd_choose_pow (pow_ne_zero _ hp.ne_zero) ?_
  intro h
  have := Nat.pow_right_injective hp.two_le h
  omega

/-- Erratum E5.1, the conclusion: in a ring of characteristic `p`, `c_r = 0`, so
`δ_{x^{p^r}}^p` has no `δ_{x^{p^{r+1}}}` term. -/
theorem distPowCoeff_cast_eq_zero {p : ℕ} (hp : p.Prime) (A : Type*) [Ring A] [CharP A p] (r : ℕ) :
    (distPowCoeff p r : A) = 0 :=
  (CharP.cast_eq_zero_iff A p _).mpr (prime_dvd_distPowCoeff hp r)

end FormalGroup

namespace Nat

theorem digits_sum_prime_pow {p : ℕ} (hp : p.Prime) (n : ℕ) : (p.digits (p ^ n)).sum = 1 := by
  have h := Nat.digits_base_pow_mul (b := p) (k := n) (m := 1) hp.one_lt one_pos
  rw [mul_one] at h
  rw [h, Nat.digits_of_lt p 1 one_ne_zero hp.one_lt]
  simp

end Nat

namespace FormalGroup

open Nat

/-- `c_r` has `p`-adic valuation exactly `1`, the valuation of `p!`. -/
theorem padicValNat_distPowCoeff {p : ℕ} [hp : Fact p.Prime] (r : ℕ) :
    padicValNat p (distPowCoeff p r) = 1 := by
  have hp' := hp.out
  set a := p ^ r with ha
  have ha1 : 1 ≤ a := Nat.one_le_pow _ _ hp'.pos
  have hc0 : distPowCoeff p r ≠ 0 := by
    intro h0
    have := distPowCoeff_mul_factorial_pow p r
    rw [h0, zero_mul] at this
    exact (Nat.factorial_ne_zero _) this.symm
  have h1 : padicValNat p (distPowCoeff p r) + p * padicValNat p (a !) =
      padicValNat p ((p ^ (r + 1))!) := by
    rw [← distPowCoeff_mul_factorial_pow p r, padicValNat.mul hc0 (pow_ne_zero _ (factorial_ne_zero _)),
      padicValNat.pow _ (factorial_ne_zero _)]
  have h2 := sub_one_mul_padicValNat_factorial (p := p) (p ^ (r + 1))
  have h3 := sub_one_mul_padicValNat_factorial (p := p) a
  rw [digits_sum_prime_pow hp'] at h2
  rw [ha, digits_sum_prime_pow hp', ← ha] at h3
  rw [pow_succ', ← ha] at h2 h1
  obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, (Nat.sub_add_cancel hp'.one_lt.le).symm⟩
  have hq : q ≠ 0 := by have := hp'.two_le; omega
  simp only [Nat.add_sub_cancel] at h2 h3
  have hpa : 1 ≤ (q + 1) * a := by nlinarith
  generalize padicValNat (q + 1) (distPowCoeff (q + 1) r) = vc at h1 ⊢
  generalize padicValNat (q + 1) (a !) = va at h1 h3
  generalize padicValNat (q + 1) (((q + 1) * a)!) = vN at h1 h2
  have e1 : (vc : ℤ) + ((q : ℤ) + 1) * va = vN := by exact_mod_cast h1
  have e2 : (q : ℤ) * vN = ((q : ℤ) + 1) * a - 1 := by
    have : q * vN + 1 = (q + 1) * a := by omega
    have h : ((q * vN + 1 : ℕ) : ℤ) = ((q + 1) * a : ℕ) := by rw [this]
    push_cast at h; linarith
  have e3 : (q : ℤ) * va = a - 1 := by
    have : q * va + 1 = a := by omega
    have h : ((q * va + 1 : ℕ) : ℤ) = (a : ℕ) := by rw [this]
    push_cast at h; linarith
  have key : (q : ℤ) * vc = q * 1 := by
    linear_combination (q : ℤ) * e1 + e2 - ((q : ℤ) + 1) * e3
  have := mul_left_cancel₀ (by exact_mod_cast hq) key
  exact_mod_cast this

end FormalGroup
