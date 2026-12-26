import BraidKnotOctonion.WenzlPath.Corollary
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Tactic

/-!
# The coefficients `a_d(q)` of Wenzl's representations (Wenzl 1988, Lemma 2.1)

For a unit `q` of a commutative ring and `d ∈ ℤ` let `{d}` be the q-integer with
`(1 - q) {d} = 1 - q^d`, that is `{d} = 1 + q + ⋯ + q^{d-1}` for `d ≥ 0` and
`{-d} = -q^{-d} {d}`. Wenzl's coefficient is

`a_d(q) = {d + 1} / ((1 + q) {d})`, which is `(1 - q^{d+1}) / ((1 + q) (1 - q^d))` for `q ≠ 1`.

`wenzl_lemma_2_1` proves the parts (i), (ii), (iii) and (vi) of the lemma where the q-integers that
occur in a denominator, and `1 + q`, are units. The statement (ii) is

`q / (1 + q)² = a_k a_{-l} + a_{-k} a_{-m} - a_{-l} a_{-m}`, `k + m = l`,

with the two forms that come from it by (i), and `a_d a_{-d-1} = q / (1 + q)²`.

With `y_d = {d}⁻¹` one has `(1 + q) a_d = q + y_d` and `y_{-d} = 1 - q - y_d`, and the addition rule
`{k + m} = {k} + q^k {m}` becomes `y_k y_m = y_{k+m} (y_k + y_m - (1 - q))`. All identities follow.

The parts (iv) and (v), on real `q ≥ 1` and on `q = e^{2πix}`, are in
`QOU.Transcendental.BraidKnotOctonion.WenzlPath.CoefficientsReal` and `…CoefficientsCircle`; the
inequalities they need are here. For `q = u²` the coefficient is the `coeff` of
`BraidKnotOctonion.WenzlPath.Corollary` (`coeff_eq_aCoeff`).

Reference: H. Wenzl, *Hecke algebras of type A_n and subfactors*, Invent. Math. 92 (1988), p. 362.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.LemmaTwoOne

open Finset

section Ring

variable {R : Type*} [CommRing R]

/-- The q-integer `{d}` for `d ∈ ℤ`. -/
def qInt (q : Rˣ) : ℤ → R
  | Int.ofNat n => ∑ i ∈ range n, (q : R) ^ i
  | Int.negSucc n => -(((q⁻¹ : Rˣ) : R) ^ (n + 1) * ∑ i ∈ range (n + 1), (q : R) ^ i)

/-- `a_d(q) = {d + 1} / ((1 + q) {d})`. -/
noncomputable def aCoeff (q : Rˣ) (d : ℤ) : R :=
  qInt q (d + 1) * Ring.inverse ((1 + (q : R)) * qInt q d)

variable (q : Rˣ)

@[simp] theorem qInt_zero : qInt q 0 = 0 := by change ∑ i ∈ range 0, _ = _; simp

@[simp] theorem qInt_one : qInt q 1 = 1 := by change ∑ i ∈ range 1, _ = _; simp

/-- `(1 - q) {d} = 1 - q^d`. -/
theorem one_sub_mul_qInt (d : ℤ) : (1 - (q : R)) * qInt q d = 1 - ((q ^ d : Rˣ) : R) := by
  cases d with
  | ofNat n =>
    change (1 - (q : R)) * ∑ i ∈ range n, (q : R) ^ i = _
    rw [mul_neg_geom_sum]; simp
  | negSucc n =>
    change (1 - (q : R)) * -(((q⁻¹ : Rˣ) : R) ^ (n + 1) * ∑ i ∈ range (n + 1), (q : R) ^ i) = _
    have h1 : (1 - (q : R)) * ∑ i ∈ range (n + 1), (q : R) ^ i = 1 - (q : R) ^ (n + 1) :=
      mul_neg_geom_sum _ _
    have h2 : ((q⁻¹ : Rˣ) : R) ^ (n + 1) * (q : R) ^ (n + 1) = 1 := by
      rw [← mul_pow, Units.inv_mul, one_pow]
    have h3 : ((q ^ Int.negSucc n : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ (n + 1) := by
      rw [zpow_negSucc, ← inv_pow, Units.val_pow_eq_pow_val]
    rw [h3]
    linear_combination -((q⁻¹ : Rˣ) : R) ^ (n + 1) * h1 + h2

/-- `{d + 1} = {d} + q^d`. -/
theorem qInt_add_one (d : ℤ) : qInt q (d + 1) = qInt q d + ((q ^ d : Rˣ) : R) := by
  cases d with
  | ofNat n =>
    change ∑ i ∈ range (n + 1), (q : R) ^ i = ∑ i ∈ range n, (q : R) ^ i + _
    rw [sum_range_succ]; simp
  | negSucc n =>
    have h3 : ((q ^ Int.negSucc n : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ (n + 1) := by
      rw [zpow_negSucc, ← inv_pow, Units.val_pow_eq_pow_val]
    have h4 : qInt q (Int.negSucc n) = -(((q⁻¹ : Rˣ) : R) ^ (n + 1) *
      ∑ i ∈ range (n + 1), (q : R) ^ i) := rfl
    have h5 : qInt q (Int.negSucc n + 1) = -(((q⁻¹ : Rˣ) : R) ^ n * ∑ i ∈ range n, (q : R) ^ i) := by
      cases n with
      | zero => change qInt q 0 = _; simp
      | succ n => rfl
    have h6 : ((q⁻¹ : Rˣ) : R) * q = 1 := Units.inv_mul q
    rw [h5, h3, h4, sum_range_succ']
    simp only [pow_succ (q : R), ← sum_mul, pow_zero]
    linear_combination ((q⁻¹ : Rˣ) : R) ^ n * (∑ i ∈ range n, (q : R) ^ i) * h6

/-- `{k + m} = {k} + q^k {m}`. -/
theorem qInt_add (k m : ℤ) : qInt q (k + m) = qInt q k + ((q ^ k : Rˣ) : R) * qInt q m := by
  induction m using Int.induction_on with
  | zero => simp
  | succ m ih =>
    rw [← add_assoc, qInt_add_one, ih, qInt_add_one, zpow_add, Units.val_mul]; ring
  | pred m ih =>
    have h1 := qInt_add_one q (k + (-(m : ℤ) - 1))
    have h2 := qInt_add_one q (-(m : ℤ) - 1)
    rw [show k + (-(m : ℤ) - 1) + 1 = k + -(m : ℤ) by ring, ih, zpow_add, Units.val_mul] at h1
    rw [sub_add_cancel] at h2
    linear_combination -h1 + ((q ^ k : Rˣ) : R) * h2

theorem qInt_one_add (d : ℤ) : qInt q (d + 1) = 1 + q * qInt q d := by
  rw [add_comm, qInt_add]; simp

variable {q}

theorem isUnit_qInt_neg {d : ℤ} (h : IsUnit (qInt q d)) : IsUnit (qInt q (-d)) := by
  have h1 := qInt_add q (-d) d
  rw [neg_add_cancel, qInt_zero] at h1
  rw [show qInt q (-d) = -((q ^ (-d) : Rˣ) : R) * qInt q d by linear_combination -h1]
  exact (Units.isUnit _).neg.mul h

variable (hq : IsUnit (1 + (q : R)))

include hq

/-- `(1 + q) a_d = q + {d}⁻¹`. -/
theorem aCoeff_spec {d : ℤ} (hd : IsUnit (qInt q d)) :
    (1 + (q : R)) * aCoeff q d = q + Ring.inverse (qInt q d) := by
  have h1 := Ring.mul_inverse_cancel _ hq
  have h2 := Ring.mul_inverse_cancel _ hd
  rw [aCoeff, Ring.mul_inverse_rev, qInt_one_add]
  linear_combination (1 + q * qInt q d) * Ring.inverse (qInt q d) * h1 + (q : R) * h2

omit hq in
theorem inverse_qInt_neg {d : ℤ} (hd : IsUnit (qInt q d)) :
    Ring.inverse (qInt q (-d)) = 1 - q - Ring.inverse (qInt q d) := by
  have h1 := qInt_add q d (-d)
  have h2 := Ring.mul_inverse_cancel _ hd
  have h3 := Ring.mul_inverse_cancel _ (isUnit_qInt_neg hd)
  have h4 := one_sub_mul_qInt q d
  rw [add_neg_cancel, qInt_zero] at h1
  linear_combination -(Ring.inverse (qInt q d) * Ring.inverse (qInt q (-d))) * h1
    - Ring.inverse (qInt q (-d)) * h2 - ((q ^ d : Rˣ) : R) * Ring.inverse (qInt q d) * h3
    + (1 - (q : R)) * h2 - Ring.inverse (qInt q d) * h4

omit hq in
/-- `y_k y_m = y_{k+m} (y_k + y_m - (1 - q))`. -/
theorem inverse_qInt_mul {k m : ℤ} (hk : IsUnit (qInt q k)) (hm : IsUnit (qInt q m))
    (hl : IsUnit (qInt q (k + m))) :
    Ring.inverse (qInt q k) * Ring.inverse (qInt q m) = Ring.inverse (qInt q (k + m)) *
      (Ring.inverse (qInt q k) + Ring.inverse (qInt q m) - (1 - q)) := by
  have h1 := Ring.mul_inverse_cancel _ hk
  have h2 := Ring.mul_inverse_cancel _ hm
  have h3 := Ring.mul_inverse_cancel _ hl
  have h4 := one_sub_mul_qInt q k
  have h5 := qInt_add q k m
  set a := Ring.inverse (qInt q k)
  set b := Ring.inverse (qInt q m)
  set l := Ring.inverse (qInt q (k + m))
  linear_combination -(a * b) * h3 + l * (a * b * h5 + a * b * qInt q m * h4 + b * h1 + a * h2
    - (1 - (q : R)) * (b * qInt q m * h1 + h2))

variable (q) in
omit hq in
/-- `{d}` at `q⁻¹`: `q^d {d}_{q⁻¹} = q {d}_q`. -/
theorem qInt_inv (d : ℤ) : ((q ^ d : Rˣ) : R) * qInt q⁻¹ d = q * qInt q d := by
  have step : ∀ e : ℤ, ((q ^ (e + 1) : Rˣ) : R) * qInt q⁻¹ (e + 1) - q * qInt q (e + 1)
      = ((q ^ e : Rˣ) : R) * qInt q⁻¹ e - q * qInt q e := fun e => by
    have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
    rw [qInt_one_add, qInt_add_one q, zpow_add_one, Units.val_mul]
    linear_combination ((q ^ e : Rˣ) : R) * qInt q⁻¹ e * h
  induction d using Int.induction_on with
  | zero => simp
  | succ d ih => linear_combination step d + ih
  | pred d ih =>
    have h := step (-(d : ℤ) - 1)
    rw [sub_add_cancel] at h
    linear_combination ih - h

/-- **Wenzl 1988, Lemma 2.1, (i), (ii), (iii), (vi)**, over a commutative ring in which `1 + q` and the
q-integers in the denominators are units; `q = 1` is allowed in (i)–(iii).

* (i) `a_d + a_{-d} = 1`;
* (ii) for `k + m = l`: `q/(1+q)² = a_k a_{-l} + a_{-k} a_{-m} - a_{-l} a_{-m}`, the same with all signs
  reversed, `= a_k a_{-l} + a_l a_{-m} - a_k a_{-m}`, and `a_d a_{-d-1} = q/(1+q)²`;
* (iii) `a_d(q) = a_d(q⁻¹)`;
* (vi) if `1 - q` is not a zero divisor, then `a_m = a_n` if and only if `q^{m-n} = 1`.

Parts (iv) and (v) are `wenzl_lemma_2_1_iv` and `wenzl_lemma_2_1_v`; the whole lemma is `wenzl_lemma_2_1`. -/
theorem wenzl_lemma_2_1_algebraic :
    (∀ d : ℤ, IsUnit (qInt q d) → aCoeff q d + aCoeff q (-d) = 1) ∧
    (∀ k m l : ℤ, k + m = l → IsUnit (qInt q k) → IsUnit (qInt q m) → IsUnit (qInt q l) →
      (1 + (q : R)) ^ 2 * (aCoeff q k * aCoeff q (-l) + aCoeff q (-k) * aCoeff q (-m)
        - aCoeff q (-l) * aCoeff q (-m)) = q ∧
      (1 + (q : R)) ^ 2 * (aCoeff q (-k) * aCoeff q l + aCoeff q k * aCoeff q m
        - aCoeff q l * aCoeff q m) = q ∧
      (1 + (q : R)) ^ 2 * (aCoeff q k * aCoeff q (-l) + aCoeff q l * aCoeff q (-m)
        - aCoeff q k * aCoeff q (-m)) = q) ∧
    (∀ d : ℤ, IsUnit (qInt q d) → IsUnit (qInt q (d + 1)) →
      (1 + (q : R)) ^ 2 * (aCoeff q d * aCoeff q (-d - 1)) = q) ∧
    (∀ d : ℤ, IsUnit (qInt q d) → aCoeff q⁻¹ d = aCoeff q d) ∧
    ((∀ r : R, (1 - (q : R)) * r = 0 → r = 0) → ∀ m n : ℤ, IsUnit (qInt q m) → IsUnit (qInt q n) →
      (aCoeff q m = aCoeff q n ↔ q ^ (m - n) = 1)) := by
  have hi : ∀ d : ℤ, IsUnit (qInt q d) → aCoeff q d + aCoeff q (-d) = 1 := fun d hd => by
    apply hq.mul_left_cancel
    linear_combination aCoeff_spec hq hd + aCoeff_spec hq (isUnit_qInt_neg hd) + inverse_qInt_neg hd
  refine ⟨hi, ?_, fun d h1 h2 => ?_, fun d hd => ?_, fun hr m n hm hn => ?_⟩
  · rintro k m l rfl hk hm hl
    have ek := aCoeff_spec hq hk
    have em := aCoeff_spec hq hm
    have el := aCoeff_spec hq hl
    have r := inverse_qInt_mul hk hm hl
    have ik := hi k hk
    have im := hi m hm
    have il := hi _ hl
    set A := aCoeff q k
    set B := aCoeff q m
    set L := aCoeff q (k + m)
    have key : (1 + (q : R)) ^ 2 * (A * B - L * (A + B - 1)) = q := by
      linear_combination (1 + (q : R)) * B * ek + (q + Ring.inverse (qInt q k)) * em
        - ((1 + (q : R)) * (A + B - 1)) * el
        - (q + Ring.inverse (qInt q (k + m))) * (ek + em) + r
    have e1 : aCoeff q (-k) = 1 - A := by linear_combination ik
    have e2 : aCoeff q (-m) = 1 - B := by linear_combination im
    have e3 : aCoeff q (-(k + m)) = 1 - L := by linear_combination il
    rw [e1, e2, e3]
    refine ⟨?_, ?_, ?_⟩ <;> linear_combination key
  · have ea := aCoeff_spec hq h1
    have eb := aCoeff_spec hq h2
    have ei := hi _ h2
    have e1 := Ring.mul_inverse_cancel _ h1
    have e2 := Ring.mul_inverse_cancel _ h2
    have e3 := qInt_one_add q d
    rw [show -d - 1 = -(d + 1) by ring,
      show aCoeff q (-(d + 1)) = 1 - aCoeff q (d + 1) by linear_combination ei]
    set y := Ring.inverse (qInt q d)
    set Y := Ring.inverse (qInt q (d + 1))
    linear_combination ((1 + (q : R)) * (1 - aCoeff q (d + 1))) * ea - (q + y) * eb - y * e2
      + y * Y * e3 + q * Y * e1
  · have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
    have hn := qInt_inv q d
    have hd' : IsUnit (qInt q⁻¹ d) := by
      have : IsUnit (((q ^ d : Rˣ) : R) * qInt q⁻¹ d) := hn ▸ (Units.isUnit q).mul hd
      exact isUnit_of_mul_isUnit_right this
    have hq' : IsUnit (1 + ((q⁻¹ : Rˣ) : R)) := by
      rw [show 1 + ((q⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) * (1 + q) by linear_combination -h]
      exact (Units.isUnit _).mul hq
    have ea := aCoeff_spec hq hd
    have eb := aCoeff_spec hq' hd'
    have e1 := Ring.mul_inverse_cancel _ hd
    have e2 := Ring.mul_inverse_cancel _ hd'
    have e4 := one_sub_mul_qInt q d
    set y := Ring.inverse (qInt q d)
    set y' := Ring.inverse (qInt q⁻¹ d)
    have e5 : (q : R) * y' = ((q ^ d : Rˣ) : R) * y := by
      linear_combination -(y * y') * hn + ((q ^ d : Rˣ) : R) * y * e2 - q * y' * e1
    apply hq.mul_left_cancel
    linear_combination q * eb - ea + e5 - (1 - (q : R)) * e1 + y * e4
      + (1 - aCoeff q⁻¹ d) * h
  · have ea := aCoeff_spec hq hm
    have eb := aCoeff_spec hq hn
    have e1 := Ring.mul_inverse_cancel _ hm
    have e2 := Ring.mul_inverse_cancel _ hn
    have e3 := one_sub_mul_qInt q m
    have e4 := one_sub_mul_qInt q n
    have hz : q ^ (m - n) = 1 ↔ ((q ^ m : Rˣ) : R) = ((q ^ n : Rˣ) : R) := by
      rw [zpow_sub, mul_inv_eq_one, Units.val_inj]
    rw [hz]
    constructor
    · intro h
      have hy : Ring.inverse (qInt q m) = Ring.inverse (qInt q n) := by
        linear_combination (1 + (q : R)) * h - ea + eb
      have hN : qInt q m = qInt q n := by
        rw [hy] at e1
        linear_combination qInt q n * e1 - qInt q m * e2
      rw [hN] at e3
      linear_combination e3 - e4
    · intro h
      have hN : qInt q m = qInt q n := sub_eq_zero.mp (hr _ (by linear_combination e3 - e4 - h))
      apply hq.mul_left_cancel
      rw [ea, eb, hN]

end Ring

/-! ## The coefficient of the path model -/

section Path

variable {R : Type*} [CommRing R]

open QOU.SchurWeyl.HeckeSeparable in
theorem num_eq_qInt (u : Rˣ) (d : ℤ) : num (u : R) ((u⁻¹ : Rˣ) : R) d = u * qInt (u ^ 2) d := by
  have hu : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := Units.mul_inv u
  have step : ∀ e : ℤ, num (u : R) ((u⁻¹ : Rˣ) : R) (e + 1) - u * qInt (u ^ 2) (e + 1)
      = (u : R) ^ 2 * (num (u : R) ((u⁻¹ : Rˣ) : R) e - u * qInt (u ^ 2) e) := fun e => by
    rw [num_one_add hu, qInt_one_add, Units.val_pow_eq_pow_val]; ring
  induction d using Int.induction_on with
  | zero => rw [num_zero, qInt_zero, mul_zero]
  | succ d ih => rw [← sub_eq_zero, step, sub_eq_zero.mpr ih, mul_zero]
  | pred d ih =>
    have h := step (-(d : ℤ) - 1)
    rw [sub_add_cancel, sub_eq_zero.mpr ih] at h
    exact sub_eq_zero.mp (((Units.isUnit u).pow 2).mul_left_cancel (by rw [← h, mul_zero]))

/-- The coefficient of `BraidKnotOctonion.WenzlPath.Corollary` is Wenzl's `a_d` at `q = u²`. -/
theorem coeff_eq_aCoeff (u : Rˣ) (d : ℤ) :
    coeff (u : R) ((u⁻¹ : Rˣ) : R) d = aCoeff (u ^ 2) d := by
  have h := Ring.mul_inverse_cancel _ (Units.isUnit u)
  rw [coeff, aCoeff, num_eq_qInt, num_eq_qInt, Ring.mul_inverse_rev, Ring.mul_inverse_rev,
    Units.val_pow_eq_pow_val]
  linear_combination Ring.inverse (1 + (u : R) ^ 2) * qInt (u ^ 2) (d + 1)
    * Ring.inverse (qInt (u ^ 2) d) * h

end Path

/-! ## Order -/

section Order

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {q : Aˣ}

omit [LinearOrder A] [IsStrictOrderedRing A] in
theorem qInt_natCast (n : ℕ) : qInt q (n : ℤ) = ∑ i ∈ range n, (q : A) ^ i := rfl

/-- `1 ≤ {d}` for `q > 0` and `d ≥ 1`. -/
theorem one_le_qInt (h0 : 0 < (q : A)) (d : ℕ) : 1 ≤ qInt q ((d : ℤ) + 1) := by
  rw [show (d : ℤ) + 1 = ((d + 1 : ℕ) : ℤ) by push_cast; ring, qInt_natCast, sum_range_succ']
  have : 0 ≤ ∑ i ∈ range d, (q : A) ^ (i + 1) := sum_nonneg fun i _ => (pow_pos h0 _).le
  rw [pow_zero]
  linarith

/-- For `q > 0` in an ordered ring, where the q-integers that occur are units: `a_{d+1} < a_d` and
`a_{-d} < a_{-(d+1)}` for `d ≥ 1`, and `a_d ≥ 0`, `a_{-d} ≥ 0`. -/
theorem aCoeff_order (h0 : 0 < (q : A)) (hq : IsUnit (1 + (q : A)))
    (hu : ∀ d : ℕ, IsUnit (qInt q ((d : ℤ) + 1))) (d : ℕ) :
    aCoeff q ((d : ℤ) + 1 + 1) < aCoeff q ((d : ℤ) + 1) ∧
    aCoeff q (-((d : ℤ) + 1)) < aCoeff q (-((d : ℤ) + 1 + 1)) ∧
    0 ≤ aCoeff q ((d : ℤ) + 1) ∧ 0 ≤ aCoeff q (-((d : ℤ) + 1)) := by
  have h1 : 0 < 1 + (q : A) := by linarith
  have u1 := hu d
  have u2 : IsUnit (qInt q ((d : ℤ) + 1 + 1)) := by simpa using hu (d + 1)
  have l1 := one_le_qInt h0 d
  have l2 : 1 ≤ qInt q ((d : ℤ) + 1 + 1) := by simpa using one_le_qInt h0 (d + 1)
  have e1 := aCoeff_spec hq u1
  have e2 := aCoeff_spec hq u2
  have i1 := (wenzl_lemma_2_1_algebraic hq).1 _ u1
  have i2 := (wenzl_lemma_2_1_algebraic hq).1 _ u2
  have m1 := Ring.mul_inverse_cancel _ u1
  have m2 := Ring.mul_inverse_cancel _ u2
  have hN : qInt q ((d : ℤ) + 1) < qInt q ((d : ℤ) + 1 + 1) := by
    rw [qInt_add_one q ((d : ℤ) + 1), show (d : ℤ) + 1 = ((d + 1 : ℕ) : ℤ) by push_cast; ring,
      zpow_natCast, Units.val_pow_eq_pow_val]
    linarith [pow_pos h0 (d + 1)]
  set y := Ring.inverse (qInt q ((d : ℤ) + 1))
  set z := Ring.inverse (qInt q ((d : ℤ) + 1 + 1))
  have py : 0 < y := pos_of_mul_pos_right (m1 ▸ one_pos) (zero_le_one.trans l1)
  have pz : 0 < z := pos_of_mul_pos_right (m2 ▸ one_pos) (zero_le_one.trans l2)
  have hy : y ≤ 1 := by nlinarith
  have hzy : z < y := by
    have h := mul_lt_mul_of_pos_right hN (mul_pos py pz)
    have a1 : qInt q ((d : ℤ) + 1) * (y * z) = z := by linear_combination z * m1
    have a2 : qInt q ((d : ℤ) + 1 + 1) * (y * z) = y := by linear_combination y * m2
    rwa [a1, a2] at h
  have k1 : aCoeff q ((d : ℤ) + 1 + 1) < aCoeff q ((d : ℤ) + 1) :=
    lt_of_mul_lt_mul_left (by rw [e1, e2]; linarith) h1.le
  refine ⟨k1, by linarith, ?_, ?_⟩
  · exact le_of_mul_le_mul_left (by rw [mul_zero, e1]; linarith) h1
  · refine le_of_mul_le_mul_left (a := 1 + (q : A)) ?_ h1
    rw [mul_zero, show aCoeff q (-((d : ℤ) + 1)) = 1 - aCoeff q ((d : ℤ) + 1) by linear_combination i1,
      mul_sub, e1]
    linarith

end Order

end QOU.WenzlPath.LemmaTwoOne
