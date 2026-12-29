import BraidKnotOctonion.QuantumSl2QArith
import Mathlib.Algebra.BigOperators.NatAntidiagonal

/-!
# A quantum Vandermonde sum

`hbin A a` is the symmetric quantum binomial coefficient `[A + a - 1 choose a]`.

* `hbin_mul`: `[A + 1 + a - 1 choose a] [A]! [a]! = [A + a]!`.
* `hbin_vandermonde`: `∑_{a+b=i} q^{a(A+B)} hbin A a · hbin B b = q^{iA} hbin (A+B) i`.

*Why it holds.* Both sides satisfy the same recursion in `A`, by the Pascal rule for `hbin`.
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2 Finset

variable {R : Type*} [CommRing R] (q qi : R)

/-- The quantum factorial `[m]!`. -/
def qfac (m : ℕ) : R := ∏ r ∈ range m, qintOf q qi (r + 1)

theorem qfac_succ (m : ℕ) : qfac q qi (m + 1) = qfac q qi m * qintOf q qi (m + 1) :=
  prod_range_succ _ _

@[simp] theorem qfac_zero : qfac q qi 0 = 1 := rfl

/-- The quantum binomial coefficient `[A + a - 1 choose a]`, by its Pascal rule. -/
def hbin : ℕ → ℕ → R
  | _, 0 => 1
  | 0, _ + 1 => 0
  | A + 1, a + 1 => qi ^ (a + 1) * hbin A (a + 1) + q ^ A * hbin (A + 1) a

@[simp] theorem hbin_zero_right (A : ℕ) : hbin q qi A 0 = 1 := by cases A <;> rw [hbin]

@[simp] theorem hbin_zero_succ (a : ℕ) : hbin q qi 0 (a + 1) = 0 := by rw [hbin]

theorem hbin_succ (A a : ℕ) :
    hbin q qi (A + 1) (a + 1) =
      qi ^ (a + 1) * hbin q qi A (a + 1) + q ^ A * hbin q qi (A + 1) a := by
  rw [hbin]

variable {q qi}

theorem qintOf_add (m k : ℕ) :
    qintOf q qi (m + k) = qi ^ k * qintOf q qi m + q ^ m * qintOf q qi k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [← add_assoc, qintOf_succ, ih, qintOf_succ q qi k]; ring

theorem hbin_mul (A : ℕ) : ∀ a, hbin q qi (A + 1) a * (qfac q qi A * qfac q qi a) =
    qfac q qi (A + a) := by
  induction A with
  | zero =>
    intro a
    have h : ∀ a, hbin q qi 1 a = 1 := fun a => by
      induction a with
      | zero => simp
      | succ a ih => rw [hbin_succ, ih]; simp
    simp [h]
  | succ A ihA =>
    intro a
    induction a with
    | zero => simp
    | succ a iha =>
      have h1 := ihA (a + 1)
      rw [show A + (a + 1) = A + 1 + a by ring] at h1
      rw [hbin_succ, ← add_assoc, qfac_succ q qi (A + 1 + a),
        show A + 1 + a + 1 = A + 1 + (a + 1) by ring,
        qintOf_add, qfac_succ q qi A]
      rw [qfac_succ q qi A] at iha
      rw [qfac_succ q qi a] at h1 ⊢
      linear_combination qi ^ (a + 1) * qintOf q qi (A + 1) * h1 +
        q ^ (A + 1) * qintOf q qi (a + 1) * iha

/-- **The quantum Vandermonde sum.** -/
theorem hbin_vandermonde (hq : q * qi = 1) (A B : ℕ) : ∀ i,
    ∑ p ∈ antidiagonal i, q ^ (p.1 * (A + B)) * hbin q qi A p.1 * hbin q qi B p.2 =
      q ^ (i * A) * hbin q qi (A + B) i := by
  have hp : ∀ m, q ^ m * qi ^ m = 1 := fun m => by rw [← mul_pow, hq, one_pow]
  induction A with
  | zero =>
    intro i
    cases i with
    | zero => simp
    | succ i => rw [Nat.sum_antidiagonal_succ]; simp
  | succ A ihA =>
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      have h1 := ihA (i + 1)
      rw [Nat.sum_antidiagonal_succ] at h1 ⊢
      have h2 : ∀ p ∈ antidiagonal i,
          q ^ ((p.1 + 1) * (A + 1 + B)) * hbin q qi (A + 1) (p.1 + 1) * hbin q qi B p.2 =
          q ^ ((p.1 + 1) * (A + B)) * hbin q qi A (p.1 + 1) * hbin q qi B p.2 +
          q ^ (2 * A + B + 1) *
            (q ^ (p.1 * (A + 1 + B)) * hbin q qi (A + 1) p.1 * hbin q qi B p.2) :=
        fun p _ => by
          have e1 : q ^ ((p.1 + 1) * (A + 1 + B)) = q ^ ((p.1 + 1) * (A + B)) * q ^ (p.1 + 1) := by
            rw [← pow_add]; ring
          have e2 : q ^ ((p.1 + 1) * (A + 1 + B)) * q ^ A =
              q ^ (2 * A + B + 1) * q ^ (p.1 * (A + 1 + B)) := by
            rw [← pow_add, ← pow_add]; ring
          rw [hbin_succ]
          linear_combination hbin q qi B p.2 * qi ^ (p.1 + 1) * hbin q qi A (p.1 + 1) * e1 +
            hbin q qi B p.2 * hbin q qi A (p.1 + 1) * q ^ ((p.1 + 1) * (A + B)) * hp (p.1 + 1) +
            hbin q qi B p.2 * hbin q qi (A + 1) p.1 * e2
      rw [sum_congr rfl h2, sum_add_distrib, ← mul_sum, ih, show A + 1 + B = A + B + 1 by ring,
        hbin_succ]
      simp only [zero_mul, pow_zero, hbin_zero_right, one_mul] at h1 ⊢
      have e3 : q ^ ((i + 1) * (A + 1)) = q ^ ((i + 1) * A) * q ^ (i + 1) := by
        rw [← pow_add]; ring
      have e4 : q ^ ((i + 1) * (A + 1)) * q ^ (A + B) =
          q ^ (2 * A + B + 1) * q ^ (i * (A + 1)) := by
        rw [← pow_add, ← pow_add]; ring
      linear_combination h1 - hbin q qi (A + B) (i + 1) * qi ^ (i + 1) * e3 -
        hbin q qi (A + B) (i + 1) * q ^ ((i + 1) * A) * hp (i + 1) - hbin q qi (A + B + 1) i * e4

end QOU.Mass.QuantumSl2.Alg
