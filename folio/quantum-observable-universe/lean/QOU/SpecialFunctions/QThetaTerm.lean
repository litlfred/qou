import QOU.Core.QRothe
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.Ring.Int.Parity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Bilateral `q`-series: theta terms and `(a; q)_n` for integers `n`

The terms of the theta series and of the bilateral series `₁ψ₀`, over every commutative ring, with `q`,
`a` and `x` units.
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Finset QOU.Core.QRothe

variable {A : Type*} [CommRing A]

/-- `n(n-1)/2` for an integer `n`. -/
def triZ (n : ℤ) : ℤ := n * (n - 1) / 2

/-- `2 · n(n-1)/2 = n(n-1)`. -/
theorem two_mul_triZ (n : ℤ) : 2 * triZ n = n * (n - 1) :=
  Int.mul_ediv_cancel' (by
    have := Int.even_mul_pred_self n
    exact this.two_dvd)

/-- On natural numbers `triZ` is `tri`. -/
theorem triZ_natCast (m : ℕ) : triZ m = tri m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have h1 := two_mul_triZ m
    have h2 := two_mul_triZ ((m + 1 : ℕ) : ℤ)
    rw [tri_succ]; push_cast at *; linarith

/-- The `n`-th term `q^{n(n-1)/2} xⁿ` of the theta series. -/
def thetaTerm (q x : Aˣ) (n : ℤ) : A := ((q ^ triZ n * x ^ n : Aˣ) : A)

/-- `(a; q)_n` for an integer `n`: `∏_{0 ≤ i < n} (1 - a qⁱ)` for `n ≥ 0`, and
`1 / ∏_{1 ≤ j ≤ m} (1 - a q^{-j})` for `n = -m < 0`. -/
noncomputable def pochZ (q a : Aˣ) : ℤ → A
  | Int.ofNat n => ∏ i ∈ range n, (1 - (a * q ^ (i : ℤ) : Aˣ))
  | Int.negSucc n => Ring.inverse (∏ i ∈ range (n + 1), (1 - (a * q ^ (-(i + 1 : ℤ)) : Aˣ)))

/-- A function on `ℤ` with `G (n+1) = (1 - a qⁿ) G n` is `G 0 · (a; q)_n`. -/
theorem eq_mul_pochZ (q a : Aˣ) (G : ℤ → A) (hG : ∀ n, G (n + 1) = (1 - (a * q ^ n : Aˣ)) * G n)
    (hu : ∀ j : ℕ, IsUnit (1 - ((a * q ^ (-(j + 1 : ℤ)) : Aˣ) : A))) (n : ℤ) :
    G n = G 0 * pochZ q a n := by
  have hneg : ∀ k : ℕ, (∏ i ∈ range k, (1 - ((a * q ^ (-(i + 1 : ℤ)) : Aˣ) : A))) * G (-k) = G 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have := hG (-((k + 1 : ℕ) : ℤ))
      rw [show -((k + 1 : ℕ) : ℤ) + 1 = -k by push_cast; ring] at this
      rw [prod_range_succ, mul_assoc, ← ih, this]
      push_cast; ring_nf
  cases n with
  | ofNat n =>
    show G n = _
    simp only [pochZ]
    induction n with
    | zero => simp
    | succ n ih => rw [prod_range_succ, ← mul_assoc, ← ih, Nat.cast_succ, hG]; ring
  | negSucc n =>
    have h := hneg (n + 1)
    have hU : IsUnit (∏ i ∈ range (n + 1), (1 - ((a * q ^ (-(i + 1 : ℤ)) : Aˣ) : A))) :=
      IsUnit.prod_iff.mpr fun i _ => hu i
    show G (Int.negSucc n) = G 0 *
      Ring.inverse (∏ i ∈ range (n + 1), (1 - ((a * q ^ (-(i + 1 : ℤ)) : Aˣ) : A)))
    rw [show Int.negSucc n = -((n + 1 : ℕ) : ℤ) from rfl, ← h]
    linear_combination (-(G (-((n + 1 : ℕ) : ℤ)))) * Ring.mul_inverse_cancel _ hU

/-- The step from one theta term to the next. -/
theorem thetaTerm_succ (q x : Aˣ) (n : ℤ) :
    thetaTerm q x (n + 1) = thetaTerm q x n * ((q ^ n * x : Aˣ) : A) := by
  unfold thetaTerm
  rw [← Units.val_mul]; congr 1
  have : triZ (n + 1) = triZ n + n := by
    have h1 := two_mul_triZ n; have h2 := two_mul_triZ (n + 1); linarith
  rw [this, zpow_add, zpow_add, zpow_one]
  exact mul_mul_mul_comm _ _ _ _

/-- The step from one theta term to the previous one. -/
theorem thetaTerm_neg_succ (q x : Aˣ) (n : ℕ) :
    thetaTerm q x (-((n + 1 : ℕ) : ℤ)) = thetaTerm q x (-n) * ((q : A) ^ n * ((q * x⁻¹ : Aˣ) : A)) := by
  have := thetaTerm_succ q x (-((n + 1 : ℕ) : ℤ))
  rw [show -((n + 1 : ℕ) : ℤ) + 1 = -n by push_cast; ring] at this
  rw [this, mul_assoc, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul]
  have : (q ^ (-((n + 1 : ℕ) : ℤ)) * x * (q ^ n * (q * x⁻¹)) : Aˣ) = 1 := by
    rw [zpow_neg, zpow_natCast, pow_succ]
    have : (q ^ n * q)⁻¹ * x * (q ^ n * (q * x⁻¹)) = ((q ^ n * q)⁻¹ * (q ^ n * q)) * (x * x⁻¹) := by
      simp only [mul_comm, mul_left_comm, mul_assoc]
    rw [this, inv_mul_cancel, mul_inv_cancel, mul_one]
  rw [this, Units.val_one, mul_one]

/-- The theta terms of negative index. -/
theorem thetaTerm_neg (q x : Aˣ) (n : ℕ) :
    thetaTerm q x (-n) = (q : A) ^ tri n * ((q * x⁻¹ : Aˣ) : A) ^ n := by
  induction n with
  | zero => simp [thetaTerm, triZ]
  | succ n ih => rw [thetaTerm_neg_succ, ih, tri_succ, pow_add, pow_succ]; ring

/-- The coefficient of `xⁿ` in the bilateral series
`₁ψ₀(a; -; q, x) = ∑_{n ∈ ℤ} (a; q)_n ((-1)ⁿ q^{n(n-1)/2})⁻¹ xⁿ`, which diverges for every `x ≠ 0`. -/
noncomputable def psiCoeff (q a : Aˣ) (n : ℤ) : A :=
  pochZ q a n * (((-1) ^ n * q ^ triZ n : Aˣ)⁻¹ : Aˣ)

/-- If `1 - q^{j+1}/a` is a unit, so is `1 - a q^{-(j+1)}`. -/
theorem isUnit_neg_pow {q a : Aˣ} (ha : ∀ j : ℕ, IsUnit (1 - ((q ^ (j + 1) * a⁻¹ : Aˣ) : A))) (j : ℕ) :
    IsUnit (1 - ((a * q ^ (-(j + 1 : ℤ)) : Aˣ) : A)) := by
  have h : (1 - ((a * q ^ (-(j + 1 : ℤ)) : Aˣ) : A))
      = ((-(a * q ^ (-(j + 1 : ℤ))) : Aˣ) : A) * (1 - ((q ^ (j + 1) * a⁻¹ : Aˣ) : A)) := by
    have : ((a * q ^ (-(j + 1 : ℤ)) : Aˣ) : A) * ((q ^ (j + 1) * a⁻¹ : Aˣ) : A) = 1 := by
      rw [← Units.val_mul]
      have : a * q ^ (-(j + 1 : ℤ)) * (q ^ (j + 1) * a⁻¹)
          = (a * a⁻¹) * (q ^ (-(j + 1 : ℤ)) * q ^ ((j + 1 : ℕ) : ℤ)) := by
        rw [zpow_natCast]; simp only [mul_comm, mul_left_comm, mul_assoc]
      rw [this, mul_inv_cancel, ← zpow_add, show -(j + 1 : ℤ) + ((j + 1 : ℕ) : ℤ) = 0 by
        push_cast; ring, zpow_zero, mul_one, Units.val_one]
    rw [Units.val_neg]
    linear_combination -this
  rw [h]
  exact (Units.isUnit _).mul (ha j)

end QOU.SpecialFunctions.QBorelLaplace
