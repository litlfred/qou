import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# Algebraic lemmas for the TF edge-share no-go (issue qou#12781)

The ring-level half of `QOU/Transcendental/Nuclear/EdgeShare*.lean`; audit
`docs/audits/2026-12-07-tf-edge-share-gluing.md`. Everything here is over a commutative ring (an
integral domain where root multiplicities are added), division-free.

* `u`, `three_pow_mul_eq_u`, `u_ne_zero_mod_three`: a sequence `C` with `C 0 = 1`, `C 1 = c`,
  `3c = 1` and the Chebyshev recurrence `C (n+2) = 2c·C (n+1) − C n` has `3ⁿ C n = u n` with
  `u n` an integer prime to 3. Applied to `C n = cos (n θ)`, `cos θ = 1/3`, this is the
  Chebyshev step behind the irrationality of `arccos (1/3)/π`.
* `poly_split`, `rootMultiplicity_pow'`, `dvd_of_pow_eq`: the multiplicity count behind the
  branch-point no-go.
* `two_mul_lt_sq_add_one`: `2q < q² + 1` for `q ≠ 1`, i.e. `1/[2]_q < 1/2` off the classical
  point.
-/

namespace QOU.Core.EdgeShareTraceAlgebra

open Polynomial

/-- `u n = 3ⁿ cos (n θ)` for `cos θ = 1/3`, as an integer sequence. -/
def u : ℕ → ℤ
  | 0 => 1
  | 1 => 1
  | n + 2 => 2 * u (n + 1) - 9 * u n

/-- The Chebyshev recurrence with `3c = 1` gives `3ⁿ C n = u n`. -/
theorem three_pow_mul_eq_u {R : Type*} [CommRing R] {c : R} (hc : 3 * c = 1) (C : ℕ → R)
    (h0 : C 0 = 1) (h1 : C 1 = c) (hrec : ∀ n, C (n + 2) = 2 * c * C (n + 1) - C n) (n : ℕ) :
    (3 : R) ^ n * C n = u n ∧ (3 : R) ^ (n + 1) * C (n + 1) = u (n + 1) := by
  induction n with
  | zero => simp [u, h0, h1, hc]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    show (3 : R) ^ (n + 2) * C (n + 2) = u (n + 2)
    rw [hrec]
    simp only [u, Int.cast_sub, Int.cast_mul, Int.cast_ofNat]
    linear_combination (2 * 3 ^ (n + 1) * C (n + 1)) * hc + 2 * ih.2 - 9 * ih.1

theorem u_ne_zero_mod_three (n : ℕ) : (u n : ZMod 3) ≠ 0 ∧ (u (n + 1) : ZMod 3) ≠ 0 := by
  induction n with
  | zero => simp [u]
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    show ((2 * u (n + 1) - 9 * u n : ℤ) : ZMod 3) ≠ 0
    push_cast
    have h9 : (9 : ZMod 3) = 0 := by decide
    rw [h9, zero_mul, sub_zero]
    have key : ∀ z : ZMod 3, z ≠ 0 → 2 * z ≠ 0 := by decide
    exact key _ ih.2

/-- `u n ^ 2 ≠ 9 ^ n` for `n ≥ 1`: `3 ∤ u n`. -/
theorem u_sq_ne (n : ℕ) (hn : n ≠ 0) : u n ^ 2 ≠ 9 ^ n := by
  intro h
  have hmod := congrArg (fun z : ℤ => (z : ZMod 3)) h
  simp only [Int.cast_pow] at hmod
  have h9 : ((9 : ℤ) : ZMod 3) = 0 := by decide
  rw [h9, zero_pow hn] at hmod
  have key : ∀ z : ZMod 3, z ^ 2 = 0 → z = 0 := by decide
  exact (u_ne_zero_mod_three n).1 (key _ hmod)

/-- Split off the power of `X` dividing a nonzero polynomial. -/
theorem poly_split {R : Type*} [CommRing R] {P : R[X]} (hP : P ≠ 0) :
    ∃ (a : ℕ) (P1 : R[X]), P = X ^ a * P1 ∧ P1.eval 0 ≠ 0 := by
  obtain ⟨P1, hP1, hnd⟩ := P.exists_eq_pow_rootMultiplicity_mul_and_not_dvd hP 0
  refine ⟨_, P1, by simpa using hP1, ?_⟩
  intro h0
  apply hnd
  simpa [X_dvd_iff, coeff_zero_eq_eval_zero] using h0

theorem rootMultiplicity_pow' {R : Type*} [CommRing R] [IsDomain R] {p : R[X]} (hp : p ≠ 0)
    (x : R) (n : ℕ) : (p ^ n).rootMultiplicity x = n * p.rootMultiplicity x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, rootMultiplicity_mul (mul_ne_zero (pow_ne_zero _ hp) hp), ih]; ring

/-- **Multiplicity core.** If `P^m F^e G = Q^m H` with `F` having a simple root `ζ` at which
`G` and `H` do not vanish, then `m ∣ e`. -/
theorem dvd_of_pow_eq {R : Type*} [CommRing R] [IsDomain R] {P Q F G H : R[X]} {ζ : R}
    {m e : ℕ} (hP : P ≠ 0) (hQ : Q ≠ 0) (hF : F ≠ 0) (hG : G ≠ 0)
    (hFζ : F.rootMultiplicity ζ = 1) (hGζ : ¬ G.IsRoot ζ) (hHζ : ¬ H.IsRoot ζ)
    (h : P ^ m * F ^ e * G = Q ^ m * H) : m ∣ e := by
  have hL : P ^ m * F ^ e * G ≠ 0 :=
    mul_ne_zero (mul_ne_zero (pow_ne_zero _ hP) (pow_ne_zero _ hF)) hG
  have h1 := congrArg (rootMultiplicity ζ) h
  rw [rootMultiplicity_mul hL, rootMultiplicity_mul (left_ne_zero_of_mul hL),
    rootMultiplicity_mul (h ▸ hL), rootMultiplicity_pow' hP, rootMultiplicity_pow' hF,
    rootMultiplicity_pow' hQ, hFζ, rootMultiplicity_eq_zero hGζ,
    rootMultiplicity_eq_zero hHζ] at h1
  have : e = m * rootMultiplicity ζ Q - m * rootMultiplicity ζ P := by omega
  rw [this]
  exact Nat.dvd_sub (dvd_mul_right _ _) (dvd_mul_right _ _)

/-- `2q < q² + 1` for `q ≠ 1`: the mirror endpoint `q/(q² + 1) = 1/[2]_q` lies strictly below
`1/2` off the classical point. -/
theorem two_mul_lt_sq_add_one {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq1 : q ≠ 1) : 2 * q < q ^ 2 + 1 := by
  have hne : q - 1 ≠ 0 := sub_ne_zero.mpr hq1
  have : 0 < (q - 1) ^ 2 := by positivity
  nlinarith

end QOU.Core.EdgeShareTraceAlgebra
