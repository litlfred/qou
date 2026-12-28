import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Polynomial.Chebyshev
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Archimedean.ChebyshevTorusCoefficients — crossing coefficients of `T_{2,n}`

The torus knot `T_{2,n}` is the closure of `σ^n` in `H_2(q)`.  With `h = q - q⁻¹`, its
crossing coefficients `(c_n, d_n)` satisfy the recurrence

```
  c_1 = 1,  d_1 = 0
  c_{n+1} = c_n h + d_n
  d_{n+1} = c_n
```

over the ground ring `R_q = ℤ[q, q⁻¹]`.  The recurrence is not only a definition here:

* `crossingStep_iterate`: `n` crossings act on a pair by the transfer matrix `T(c_n, d_n)`;
* `sigma_pow`: `σ^n = c_n σ + d_n` for every `σ` with `σ² = h σ + 1`;
* `cCoeff_eq_chebyshev`: `c_{n+1} = i^{-n} U_n(i h / 2)`, stated with the rescaled Chebyshev
  polynomial `S_n(x) = U_n(x / 2)`, in any ring with an element `i`, `i² = -1`.

LaTeX label: `def:chebyshev-torus-coefficients`

## References
- [leitner2026] §13/chebyshev-torus-coefficients
-/

set_option autoImplicit false

namespace QOU.Archimedean

noncomputable section

/-- Ground ring `R_q = ℤ[q, q⁻¹]`. -/
abbrev R_q := LaurentPolynomial ℤ

/-- The indeterminate `q`. -/
def qParam : R_q := LaurentPolynomial.T 1

/-- The inverse indeterminate `q⁻¹`. -/
def qInvParam : R_q := LaurentPolynomial.T (-1)

/-- The Chebyshev crossing coefficients `(c_n, d_n)` of `T_{2,n}`, defined by the recurrence
    `c_{n+1} = c_n (q - q⁻¹) + d_n`, `d_{n+1} = c_n`.  It starts at `n = 0` with `(0, 1)`, the
    identity; `n = 1` is then the bare crossing `(1, 0)`. -/
def chebyshevTorusCoefficients : ℕ → R_q × R_q
  | 0 => (0, 1)
  | (n + 1) =>
      let (c, d) := chebyshevTorusCoefficients n
      (c * (qParam - qInvParam) + d, c)

/-- The `c_n` component. -/
def cCoeff (n : ℕ) : R_q := (chebyshevTorusCoefficients n).1

/-- The `d_n` component. -/
def dCoeff (n : ℕ) : R_q := (chebyshevTorusCoefficients n).2

theorem cCoeff_succ (n : ℕ) :
    cCoeff (n + 1) = cCoeff n * (qParam - qInvParam) + dCoeff n := rfl

theorem dCoeff_succ (n : ℕ) : dCoeff (n + 1) = cCoeff n := rfl

/-- The bare crossing `T_{2,1}` has `(c_1, d_1) = (1, 0)`. -/
theorem chebyshev_base : chebyshevTorusCoefficients 1 = (1, 0) := by
  simp [chebyshevTorusCoefficients]

/-- A bare crossing acting on a pair, `(x, y) ↦ (h x + y, x)` with `h = q - q⁻¹`. -/
def crossingStep (v : R_q × R_q) : R_q × R_q :=
  ((qParam - qInvParam) * v.1 + v.2, v.1)

/-- `n` crossings in a row act by the transfer matrix `T(c_n, d_n)`:
    `(x, y) ↦ ((c_n h + d_n) x + c_n y, c_n x + d_n y)`. -/
theorem crossingStep_iterate (n : ℕ) (x y : R_q) :
    crossingStep^[n] (x, y) =
      ((cCoeff n * (qParam - qInvParam) + dCoeff n) * x + cCoeff n * y,
        cCoeff n * x + dCoeff n * y) := by
  induction n with
  | zero => simp [cCoeff, dCoeff, chebyshevTorusCoefficients]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, cCoeff_succ, dCoeff_succ]
    ext1 <;> simp only [crossingStep] <;> ring

/-- The coefficients expand the power of the generator: `σ^n = c_n σ + d_n` whenever
    `σ² = (q - q⁻¹) σ + 1`. -/
theorem sigma_pow {H : Type*} [Ring H] [Algebra R_q H] (σ : H)
    (hσ : σ * σ = (qParam - qInvParam) • σ + 1) (n : ℕ) :
    σ ^ n = cCoeff n • σ + algebraMap R_q H (dCoeff n) := by
  induction n with
  | zero => simp [cCoeff, dCoeff, chebyshevTorusCoefficients]
  | succ n ih =>
    rw [pow_succ, ih, cCoeff_succ, dCoeff_succ, add_mul, smul_mul_assoc, hσ, smul_add,
      smul_smul, ← Algebra.smul_def, add_smul, Algebra.algebraMap_eq_smul_one]
    abel

/-- The closed form `c_{n+1} = i^{-n} U_n(i (q - q⁻¹) / 2)`, in any commutative ring `S` over
    `R_q` with an element `i` such that `i² = -1` (so `i⁻¹ = -i`). -/
theorem cCoeff_eq_chebyshev {S : Type*} [CommRing S] (φ : R_q →+* S) (i : S)
    (hi : i * i = -1) (n : ℕ) :
    φ (cCoeff (n + 1)) =
      (-i) ^ n * (Polynomial.Chebyshev.S S n).eval (i * φ (qParam - qInvParam)) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [cCoeff, chebyshevTorusCoefficients]
  | one =>
    have h1 : cCoeff (1 + 1) = qParam - qInvParam := by
      simp [cCoeff, chebyshevTorusCoefficients]
    rw [h1]
    simp only [pow_one, Nat.cast_one, Polynomial.Chebyshev.S_one, Polynomial.eval_X]
    linear_combination φ (qParam - qInvParam) * hi
  | more n h0 h1 =>
    have hS : (Polynomial.Chebyshev.S S ((n + 2 : ℕ) : ℤ)) =
        Polynomial.X * Polynomial.Chebyshev.S S ((n + 1 : ℕ) : ℤ)
          - Polynomial.Chebyshev.S S (n : ℤ) := by
      have := Polynomial.Chebyshev.S_add_two S (n : ℤ)
      push_cast
      exact this
    rw [cCoeff_succ (n + 2), dCoeff_succ (n + 1), map_add, map_mul, h1, h0, hS]
    simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_X]
    generalize (Polynomial.Chebyshev.S S ((n + 1 : ℕ) : ℤ)).eval _ = a
    generalize (Polynomial.Chebyshev.S S (n : ℤ)).eval _ = b
    generalize φ (qParam - qInvParam) = h
    linear_combination ((-i) ^ n * b + (-i) ^ (n + 1) * a * h) * hi

end

end QOU.Archimedean
