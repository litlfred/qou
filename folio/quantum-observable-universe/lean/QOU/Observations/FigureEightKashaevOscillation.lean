import QOU.Core.GaroufalidisZagierTorsionDenominators

/-!
# QOU.Observations.FigureEightKashaevOscillation — the 4₁ Kashaev series oscillates with period 4 (orders 0–9)

Bean `qou-tr5s`, stage 3 (owner, 2026-11-28: *"Do a_i oscillating? Can we characterize in
qou?"*). Finite and algebraic: no `ℝ`, no `ℂ`, no limit, no float.

## Setting

The asymptotic series of the figure-eight Kashaev invariant is

  `Φ(h) = ∑_{n ≥ 0} a_n x^n`,  `x = h / (72 √−3)`,  `a_n = A_n / (B_n · n!)`,

with `A_n`, `B_n` the OEIS sequences A301732 / A301733 (Garoufalidis; Garoufalidis–Zagier).
That `Φ` is the asymptotic expansion of the Kashaev invariant is the **cited** statement
(`-- Ref:` below); this file takes `a_n` from the corpus as
`garoufalidisExpCoeff n / n!` (`QOU.Core.GaroufalidisZagierTorsionDenominators`, where
`garoufalidisExpCoeff n = A_n / B_n` is proved in lowest terms for `n ≤ 9`).

`√−3` enters only as a ring element `s` with `s² = −3` (owner ruling 2026-11-27: roots are
parameters). Then `(72 s)² = −15552`, so `x² = −h²/15552`, which this file uses in the
division-free form `15552 · x² = −t` with `t = h²`.

## Relation to what was already on `main`

The rotation half of stage 3 is already proved in
`QOU.BraidsAndKnots.HabiroAdicCutAndHahnTransseriesError` (#10810):
`QSqrtNeg3.borelBase41_even_odd` / `borelBase41_period_four_signs` give the period-4 phase of
`(72√−3)^k` times an **assumed** positive rational `c`. That file never shows the actual
coefficients are positive, so it does not by itself answer "do the `a_n` oscillate?". This
file supplies the missing input (`kashaevCoeff_pos`, from the corpus's lowest-terms OEIS
bridge) and restates the rotation for the inverse powers `x^n = h^n (72√−3)^{-n}` over any
commutative ring, division-free.

## What is proved (sorry-free)

* `kashaevCoeff_pos`: `a_n > 0` for `n = 0, …, 9` (from the lowest-terms OEIS bridge).
* `pow_two_mul`, `pow_two_mul_add_one`: in any commutative ring, from `15552 x² = −t`,
  `15552^m x^{2m} = (−t)^m` and `15552^m x^{2m+1} = (−t)^m x`.
* `term_normal_form`: `15552^{⌊n/2⌋} · a_n x^n = ((−1)^{⌊n/2⌋} a_n) · t^{⌊n/2⌋} x^{n mod 2}`.
  So in the basis `{t^m, t^m x}` (real and `√−3`-imaginary parts, for real `h`) the
  coefficient of order `n` is `(−1)^{⌊n/2⌋} a_n` up to the positive factor `15552^{-⌊n/2⌋}`.
* `signedCoeff_pos_iff`: for `n ≤ 9`, that coefficient is positive iff `n mod 4 ∈ {0, 1}`:
  signs `+ + − − + + − − + +`. **This is the oscillation, with period 4, through order 9.**
* `x_sq_of_sqrt_neg_three`: the hypothesis is realised by `x = h/(72 s)` in any commutative ring (`2`, `3` units) with
  `s² = −3` (non-vacuity).

## What is NOT proved (stays cited, behind `QOU/Transcendental/`)

* That the pattern continues for all `n`. The large-order law
  `a_n ~ (3/2πi) Γ(n) (2v/72√3)^{−n}` (Borel singularity at the conjugate volume, i.e. the
  complex-conjugate point of the 4₁ character variety) is a theorem about analytic
  continuation and is not formalised here.
* That `Φ` is the asymptotic expansion of the Kashaev invariant.

-- Ref: [garoufalidis2018] arXiv:1201.3314 (OEIS A301732, A301733)
-- Ref: [garoufalidis-zagier2023] Garoufalidis & Zagier, Res. Math. Sci. 10 (2023)
-/

set_option autoImplicit false

namespace QOU.Observations.FigureEightKashaevOscillation

open QOU.Core.GaroufalidisZagierTorsionDenominators

/-- The `n`-th coefficient of the 4₁ Kashaev series in the variable `x = h/(72√−3)`:
    `a_n = A_n / (B_n · n!)`. -/
def kashaevCoeff (n : ℕ) : ℚ := garoufalidisExpCoeff n / (Nat.factorial n : ℚ)

/-- Denominator-free form: `n! · a_n = A_n / B_n`, the coefficient of the
divided-power monomial `x^{[n]}` (bean qou-dk7p). -/
theorem kashaevCoeff_mul_factorial (n : ℕ) :
    kashaevCoeff n * (Nat.factorial n : ℚ) = garoufalidisExpCoeff n :=
  div_mul_cancel₀ _ (Nat.cast_ne_zero.mpr n.factorial_ne_zero)

/-- `a_n > 0` for `n = 0, …, 9`. -/
theorem kashaevCoeff_pos : ∀ n ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
    0 < kashaevCoeff n := by
  intro n hn
  have h := (oeis_A301732_A301733_bridge n hn).2.2
  rw [kashaevCoeff, h]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    norm_num [oeisA301732, oeisA301733, Nat.factorial]

section Ring

variable {R : Type*} [CommRing R]

/-- From `15552 x² = −t`: `15552^m x^{2m} = (−t)^m`. -/
theorem pow_two_mul {x t : R} (hx : (15552 : R) * x ^ 2 = -t) (m : ℕ) :
    (15552 : R) ^ m * x ^ (2 * m) = (-t) ^ m := by
  rw [pow_mul, ← mul_pow, hx]

/-- From `15552 x² = −t`: `15552^m x^{2m+1} = (−t)^m x`. -/
theorem pow_two_mul_add_one {x t : R} (hx : (15552 : R) * x ^ 2 = -t) (m : ℕ) :
    (15552 : R) ^ m * x ^ (2 * m + 1) = (-t) ^ m * x := by
  rw [pow_succ, ← mul_assoc, pow_two_mul hx]

variable [Algebra ℚ R]

/-- **Normal form of the order-`n` term.** With `m = ⌊n/2⌋` and `r = n mod 2`,
    `15552^m · a_n x^n = ((−1)^m a_n) · t^m x^r`. -/
theorem term_normal_form {x t : R} (hx : (15552 : R) * x ^ 2 = -t) (n : ℕ) :
    (15552 : R) ^ (n / 2) * (algebraMap ℚ R (kashaevCoeff n) * x ^ n)
      = algebraMap ℚ R ((-1) ^ (n / 2) * kashaevCoeff n) * (t ^ (n / 2) * x ^ (n % 2)) := by
  obtain ⟨m, rfl | rfl⟩ : ∃ m, n = 2 * m ∨ n = 2 * m + 1 := ⟨n / 2, by omega⟩
  · have h1 : 2 * m / 2 = m := by omega
    have h2 : 2 * m % 2 = 0 := by omega
    rw [h1, h2, pow_zero, mul_one, mul_left_comm, pow_two_mul hx, map_mul, map_pow, map_neg,
      map_one, neg_pow]
    ring
  · have h1 : (2 * m + 1) / 2 = m := by omega
    have h2 : (2 * m + 1) % 2 = 1 := by omega
    rw [h1, h2, pow_one, mul_left_comm, pow_two_mul_add_one hx, map_mul, map_pow, map_neg,
      map_one, neg_pow]
    ring

end Ring

/-- The normalised order-`n` coefficient `(−1)^{⌊n/2⌋} a_n`. -/
def signedCoeff (n : ℕ) : ℚ := (-1) ^ (n / 2) * kashaevCoeff n

/-- **Period-4 oscillation through order 9.** For `n ≤ 9` the normalised coefficient is
    positive exactly when `n ≡ 0, 1 (mod 4)`: signs `+ + − − + + − − + +`. -/
theorem signedCoeff_pos_iff : ∀ n ∈ ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9] : List ℕ),
    (0 < signedCoeff n ↔ n % 4 = 0 ∨ n % 4 = 1) ∧ signedCoeff n ≠ 0 := by
  intro n hn
  have hpos := kashaevCoeff_pos n hn
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    refine ⟨?_, ?_⟩ <;> simp only [signedCoeff] <;> norm_num <;>
    first | exact hpos | exact hpos.ne' | exact hpos.le

/-- Non-vacuity: in any commutative ring with `s² = −3` and `2`, `3` units, `x = h/(72 s)`
satisfies `15552 x² = −h²` (`/` read as `* Ring.inverse`, the quotient over a field). -/
theorem x_sq_of_sqrt_neg_three {K : Type*} [CommRing K] {s : K} (hs : s ^ 2 = -3)
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h : K) :
    (15552 : K) * (h * Ring.inverse (72 * s)) ^ 2 = -(h ^ 2) := by
  -- `72 s` is a unit, with inverse `(−s/3) / 72`.
  have hs3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel _ h3
  have hs2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have hm : 72 * s * (Ring.inverse 2 ^ 3 * Ring.inverse 3 ^ 2 * (-s * Ring.inverse 3)) = 1 := by
    linear_combination (-72*(Ring.inverse 2)^3*(Ring.inverse 3)^3) * hs + (108*(Ring.inverse 2)^2*(Ring.inverse 3)^3 + 54*(Ring.inverse 2)*(Ring.inverse 3)^3 + 27*(Ring.inverse 3)^3) * hs2 + (9*(Ring.inverse 3)^2 + 3*(Ring.inverse 3) + 1) * hs3
  have h72 : Ring.inverse (72 * s) =
      Ring.inverse 2 ^ 3 * Ring.inverse 3 ^ 2 * (-s * Ring.inverse 3) :=
    Ring.inverse_unit (⟨72 * s, _, hm, by rw [mul_comm]; exact hm⟩ : Kˣ)
  rw [h72]
  linear_combination (15552*(Ring.inverse 2)^6*(Ring.inverse 3)^6*h^2) * hs + (-23328*(Ring.inverse 2)^5*(Ring.inverse 3)^6*h^2 - 11664*(Ring.inverse 2)^4*(Ring.inverse 3)^6*h^2 - 5832*(Ring.inverse 2)^3*(Ring.inverse 3)^6*h^2 - 2916*(Ring.inverse 2)^2*(Ring.inverse 3)^6*h^2 - 1458*(Ring.inverse 2)*(Ring.inverse 3)^6*h^2 - 729*(Ring.inverse 3)^6*h^2) * hs2 + (-243*(Ring.inverse 3)^5*h^2 - 81*(Ring.inverse 3)^4*h^2 - 27*(Ring.inverse 3)^3*h^2 - 9*(Ring.inverse 3)^2*h^2 - 3*(Ring.inverse 3)*h^2 - h^2) * hs3

end QOU.Observations.FigureEightKashaevOscillation
