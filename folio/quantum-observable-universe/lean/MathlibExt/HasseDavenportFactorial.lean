import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.NumberTheory.Wilson
import MathlibExt.StickelbergerLeadingTerm

/-!
# Digit factorials: Anton's congruence and the multiplication identity mod `p`

`unitPart p x` is `x / p^{v_p(x)}` read mod `p`, and `unitFactorial p A = ∏_{x ≤ A} unitPart p x`
is the unit part of `A!`. **Anton's congruence** (`unitFactorial_eq`):
`unitFactorial p A = (-1)^{v_p(A!)} ∏_i A_i!`, the product over the base-`p` digits of `A`.

**The multiplication identity** (`unitFactorial_mul_identity`): if `n K = p^f - 1` and `c < K`,
`unitFactorial(nc) ∏_{0<j<n} unitFactorial(jK) = n^{cn} ∏_{j<n} unitFactorial(c + jK)` in `ZMod p`.
By induction on `c`: the step multiplies the left side by `∏_{t ≤ n} unitPart(nc + t)` and the right by
`n^n ∏_j unitPart(c + 1 + jK) = ∏_j unitPart(n(c + 1 + jK))`, and
`n(c + 1 + jK) = (nc + n - j) + j p^f`. This is the mod-`p` shadow of Gauss's multiplication
formula, as needed for the Hasse–Davenport product formula over a field with `p^f` elements.

Refs: H. Anton, *Die Elimination aus beliebigen Gleichungen*, Arch. Math. Phys. 49 (1869) 241–308;
L. Washington, *Introduction to Cyclotomic Fields*, §6.2.
-/

set_option autoImplicit false
open Finset Nat

namespace DigitFactorial

variable (p : ℕ) [hp : Fact p.Prime]

/-- `x / p^{v_p(x)}`, read mod `p`. -/
def unitPart (x : ℕ) : ZMod p := ((x / p ^ padicValNat p x : ℕ) : ZMod p)

/-- The unit part of `A!`: `∏_{x ≤ A} unitPart p x`. -/
def unitFactorial (A : ℕ) : ZMod p := ∏ x ∈ range A, unitPart p (x + 1)

variable {p}

theorem unitPart_of_not_dvd {x : ℕ} (hx : ¬ p ∣ x) : unitPart p x = x := by
  rw [unitPart, padicValNat.eq_zero_of_not_dvd hx, pow_zero, Nat.div_one]

theorem unitPart_mul {x y : ℕ} (hx : x ≠ 0) (hy : y ≠ 0) :
    unitPart p (x * y) = unitPart p x * unitPart p y := by
  rw [unitPart, unitPart, unitPart, padicValNat.mul hx hy, pow_add,
    ← Nat.div_mul_div_comm pow_padicValNat_dvd pow_padicValNat_dvd, Nat.cast_mul]

theorem unitPart_prime_mul {x : ℕ} (hx : x ≠ 0) : unitPart p (p * x) = unitPart p x := by
  rw [unitPart_mul hp.out.ne_zero hx, unitPart, padicValNat_self, pow_one,
    Nat.div_self hp.out.pos, Nat.cast_one, one_mul]

/-- Adding a multiple of `p^f` to `0 < x < p^f` does not change the unit part. -/
theorem unitPart_add_mul_pow {x f : ℕ} (hx0 : 0 < x) (hx : x < p ^ f) (j : ℕ) :
    unitPart p (x + j * p ^ f) = unitPart p x := by
  set v := padicValNat p x with hv
  have hvf : v < f := by
    by_contra h
    have : p ^ f ∣ x := (pow_dvd_pow p (not_lt.1 h)).trans pow_padicValNat_dvd
    exact absurd (Nat.le_of_dvd hx0 this) (not_le.2 hx)
  obtain ⟨u, hu⟩ : p ^ v ∣ x := pow_padicValNat_dvd
  have hu0 : u ≠ 0 := by rintro rfl; omega
  have hpu : ¬ p ∣ u := by
    intro h
    obtain ⟨w, rfl⟩ := h
    have : p ^ (v + 1) ∣ x := ⟨w, by rw [hu, pow_succ]; ring⟩
    have h2 := (padicValNat_dvd_iff_le hx0.ne').1 this
    omega
  have hsplit : x + j * p ^ f = p ^ v * (u + j * p ^ (f - v) * 1) := by
    rw [hu, mul_one, mul_add, ← mul_assoc, mul_comm (p ^ v) j, mul_assoc, ← pow_add,
      Nat.add_sub_cancel' hvf.le]
  have hpu' : ¬ p ∣ u + j * p ^ (f - v) * 1 := by
    rw [mul_one]
    intro h
    exact hpu ((Nat.dvd_add_left (dvd_mul_of_dvd_right (dvd_pow_self p (by omega)) j)).1 h)
  have hu' : unitPart p x = u := by
    rw [hu, unitPart_mul (pow_ne_zero _ hp.out.ne_zero) hu0, unitPart_of_not_dvd hpu]
    rw [unitPart, padicValNat.prime_pow, Nat.div_self (pow_pos hp.out.pos _), Nat.cast_one,
      one_mul]
  rw [hsplit, unitPart_mul (pow_ne_zero _ hp.out.ne_zero) (by omega), unitPart_of_not_dvd hpu', hu',
    unitPart, padicValNat.prime_pow, Nat.div_self (pow_pos hp.out.pos _), Nat.cast_one, one_mul]
  have : (p : ZMod p) ^ (f - v) = 0 := by rw [ZMod.natCast_self, zero_pow (by omega)]
  push_cast
  rw [this, mul_zero, zero_mul, add_zero]

theorem unitFactorial_zero : unitFactorial p 0 = 1 := by rw [unitFactorial, range_zero, prod_empty]

theorem unitFactorial_succ (A : ℕ) :
    unitFactorial p (A + 1) = unitFactorial p A * unitPart p (A + 1) := by
  rw [unitFactorial, unitFactorial, prod_range_succ]

theorem unitFactorial_add (A m : ℕ) :
    unitFactorial p (A + m) = unitFactorial p A * ∏ t ∈ range m, unitPart p (A + t + 1) := by
  rw [unitFactorial, unitFactorial, prod_range_add]

/-- The full blocks: `(pB)!` has unit part `(-1)^B` times that of `B!` (Wilson). -/
theorem unitFactorial_prime_mul (B : ℕ) :
    unitFactorial p (p * B) = (-1) ^ B * unitFactorial p B := by
  induction B with
  | zero => rw [mul_zero, unitFactorial_zero, pow_zero, one_mul]
  | succ B ih =>
    obtain ⟨m, hm⟩ : ∃ m, p = m + 1 := ⟨p - 1, by have := hp.out.pos; omega⟩
    rw [mul_add, mul_one, unitFactorial_add, ih, unitFactorial_succ]
    rw [show range p = range (m + 1) by rw [← hm], prod_range_succ]
    have h1 : ∀ t ∈ range m, unitPart p (p * B + t + 1) = ((t + 1 : ℕ) : ZMod p) := by
      intro t ht
      rw [mem_range] at ht
      have hnd : ¬ p ∣ p * B + t + 1 := by
        rw [add_assoc]
        intro h
        have := (Nat.dvd_add_right (dvd_mul_right p B)).1 h
        exact absurd (Nat.le_of_dvd (by omega) this) (by omega)
      rw [unitPart_of_not_dvd hnd]
      push_cast
      rw [ZMod.natCast_self, zero_mul, zero_add]
    rw [prod_congr rfl h1, ← Nat.cast_prod, prod_range_add_one_eq_factorial,
      show p * B + m + 1 = p * (B + 1) by rw [hm]; ring, unitPart_prime_mul (by omega),
      show m = p - 1 by omega, ZMod.wilsons_lemma, pow_succ]
    ring

/-- A full block followed by `r < p` further terms. -/
theorem unitFactorial_prime_mul_add (B : ℕ) {r : ℕ} (hr : r < p) :
    unitFactorial p (p * B + r) = (-1) ^ B * (r ! : ZMod p) * unitFactorial p B := by
  induction r with
  | zero => rw [add_zero, unitFactorial_prime_mul, factorial_zero, Nat.cast_one, mul_one]
  | succ r ih =>
    have hnd : ¬ p ∣ p * B + (r + 1) := by
      intro h
      have := (Nat.dvd_add_right (dvd_mul_right p B)).1 h
      exact absurd (Nat.le_of_dvd (by omega) this) (by omega)
    rw [← add_assoc, unitFactorial_succ, ih (by omega), add_assoc, unitPart_of_not_dvd hnd,
      factorial_succ]
    push_cast
    rw [ZMod.natCast_self, zero_mul, zero_add]
    ring

/-- **Anton's congruence.** The unit part of `A!` is `(-1)^{v_p(A!)} ∏_i A_i!`. -/
theorem unitFactorial_eq (A : ℕ) :
    unitFactorial p A = (-1) ^ padicValNat p A ! * (Stickelberger.digitFactorial p A : ZMod p) := by
  induction A using Nat.strong_induction_on with
  | _ A ih =>
    rcases Nat.eq_zero_or_pos A with rfl | hA
    · simp [unitFactorial_zero, Stickelberger.digitFactorial]
    · have hdiv : A / p < A := Nat.div_lt_self hA hp.out.one_lt
      have hA' : A = p * (A / p) + A % p := (Nat.div_add_mod A p).symm
      have hv : padicValNat p A ! = padicValNat p (A / p) ! + A / p := by
        rw [hA', padicValNat_factorial_mul_add _ (Nat.mod_lt A hp.out.pos),
          padicValNat_factorial_mul, ← hA']
      have hD : Stickelberger.digitFactorial p A =
          (A % p) ! * Stickelberger.digitFactorial p (A / p) := by
        rw [Stickelberger.digitFactorial, Stickelberger.digitFactorial,
          Nat.digits_def' hp.out.one_lt hA, List.map_cons, List.prod_cons]
      conv_lhs => rw [hA']
      rw [unitFactorial_prime_mul_add _ (Nat.mod_lt A hp.out.pos), ih _ hdiv, hv, hD, pow_add]
      push_cast
      ring

/-- **The multiplication identity mod `p`.** If `n K + 1 = p^f` and `c ≤ K`,
`unitFactorial(nc) ∏_{0<j<n} unitFactorial(jK) = n^{cn} ∏_{j<n} unitFactorial(c + jK)`. -/
theorem unitFactorial_mul_identity {n K f : ℕ} (hnK : n * K + 1 = p ^ f) (hn : 0 < n) {c : ℕ}
    (hc : c ≤ K) :
    unitFactorial p (n * c) * ∏ j ∈ range (n - 1), unitFactorial p ((j + 1) * K) =
      (n : ZMod p) ^ (c * n) * ∏ j ∈ range n, unitFactorial p (c + j * K) := by
  induction c with
  | zero =>
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [mul_zero, unitFactorial_zero, one_mul, zero_mul, pow_zero, one_mul, prod_range_succ',
      zero_mul, add_zero, unitFactorial_zero, mul_one, Nat.add_sub_cancel]
    simp only [zero_add]
  | succ c ih =>
    have ih := ih (by omega)
    have hpn : ¬ p ∣ n := by
      intro h
      have h1 : p ∣ p ^ f := by
        rcases f with _ | f
        · rw [pow_zero] at hnK
          have : 1 ≤ n * K := Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero hn.ne' (by omega))
          omega
        · exact dvd_pow_self p (Nat.succ_ne_zero f)
      rw [← hnK] at h1
      exact hp.out.one_lt.ne' (Nat.dvd_one.1 ((Nat.dvd_add_right (dvd_mul_of_dvd_left h K)).1 h1))
    -- the new factors
    have key : ∏ t ∈ range n, unitPart p (n * c + t + 1) =
        (n : ZMod p) ^ n * ∏ j ∈ range n, unitPart p (c + j * K + 1) := by
      rw [show (n : ZMod p) ^ n = ∏ _j ∈ range n, (n : ZMod p) by rw [prod_const, card_range],
        ← prod_mul_distrib]
      have h1 : ∀ j ∈ range n, (n : ZMod p) * unitPart p (c + j * K + 1) =
          unitPart p (n * c + (n - 1 - j) + 1) := by
        intro j hj
        rw [mem_range] at hj
        rw [← unitPart_of_not_dvd hpn, ← unitPart_mul hn.ne' (by omega)]
        have e : n * (c + j * K + 1) = (n * c + (n - 1 - j) + 1) + j * p ^ f := by
          rw [← hnK]
          zify [show j ≤ n - 1 by omega, show 1 ≤ n by omega]
          ring
        rw [e, unitPart_add_mul_pow (by omega)]
        rw [← hnK]
        nlinarith
      rw [prod_congr rfl h1]
      exact (prod_range_reflect (fun t => unitPart p (n * c + t + 1)) n).symm
    rw [show n * (c + 1) = n * c + n by ring, unitFactorial_add, mul_right_comm, ih,
      show (c + 1) * n = c * n + n by ring, pow_add]
    have h2 : ∀ j ∈ range n, unitFactorial p (c + 1 + j * K) =
        unitFactorial p (c + j * K) * unitPart p (c + j * K + 1) := fun j _ => by
      rw [show c + 1 + j * K = c + j * K + 1 by ring, unitFactorial_succ]
    rw [prod_congr rfl h2, prod_mul_distrib, key]
    ring

end DigitFactorial
