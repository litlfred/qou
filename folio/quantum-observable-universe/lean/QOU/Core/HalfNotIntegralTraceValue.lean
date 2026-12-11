import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.Polynomial.Degree.Definitions
import Mathlib.Algebra.Polynomial.Degree.Operations
import Mathlib.Algebra.Polynomial.Monic

/-!
# QOU.Core.HalfNotIntegralTraceValue — the bulk edge share 1/2 is not an integral trace value

Scope-(b) no-go for the edge-share jump (audit `docs/audits/2026-12-07-edge-share-integrality-nogo.md`,
preregistration `computations/probes/edge_share_integrality_nogo/PREREGISTRATION.md`).

Let `S` be the integer polynomials whose leading coefficient is a unit (`±1`), and `R = ℤ[q, q⁻¹][S⁻¹] ⊂ ℚ(q)`.
Quantum integers, `q² + 1`, `q - q⁻¹` and their products lie in `S` up to a power of `q`, so every Markov
(Ocneanu) trace value of an integral Temperley–Lieb / Hecke element with weight `z_D = q³/(q² + 1)`, and every
Jones–Wenzl coefficient, lies in `R`. A rational number `1/m` with `m` not a unit lies in `R` only if
`q^k s = m f` for some `s ∈ S`, `f ∈ ℤ[q]`. This file proves that this never happens: `m` would divide the
leading coefficient of `q^k s`, which is a unit. Hence `R ∩ ℚ = ℤ`, and in particular the bulk share `1/2` and
the jump `z_D - 1/2` are not in `R`: a derivation of the jump from trace values alone is impossible; it needs a
division by a classical count.

What is proved here is the integer-polynomial core (the step after clearing denominators). The passage from
`R` to this statement is the one-line cross-multiplication in the audit; it is not formalised.

Nothing is wired; no measured value; no `sorry`, no axiom beyond Lean's standard three.
-/

namespace QOU.Core

open Polynomial

/-- A polynomial over `ℤ` whose leading coefficient is a unit is not a non-unit integer multiple of another. -/
theorem ne_C_mul_of_isUnit_leadingCoeff {s f : ℤ[X]} {m : ℤ}
    (hs : IsUnit s.leadingCoeff) (hm : ¬ IsUnit m) : s ≠ C m * f := by
  intro h
  apply hm
  have hd : C m ∣ s := ⟨f, h⟩
  have hc : m ∣ s.coeff s.natDegree := (Polynomial.C_dvd_iff_dvd_coeff m s).mp hd s.natDegree
  exact isUnit_of_dvd_unit hc hs

/-- The case `m = 2`: no `q^k s` with unit leading coefficient equals `2 f`, so `1/2 ≠ f / (q^k s)`. -/
theorem ne_two_mul_of_isUnit_leadingCoeff {s f : ℤ[X]} (hs : IsUnit s.leadingCoeff) :
    s ≠ C 2 * f :=
  ne_C_mul_of_isUnit_leadingCoeff hs (by
    intro h2
    rcases Int.isUnit_iff.mp h2 with h | h <;> omega)

/-- Monic polynomials (quantum-integer numerators, `q² + 1`, powers of `q`) have unit leading coefficient. -/
theorem isUnit_leadingCoeff_of_monic {s : ℤ[X]} (hs : s.Monic) : IsUnit s.leadingCoeff := by
  rw [hs.leadingCoeff]; exact isUnit_one

/-- Unit leading coefficients are closed under products, so `S` is a multiplicative set. -/
theorem isUnit_leadingCoeff_mul {s t : ℤ[X]} (hs : IsUnit s.leadingCoeff) (ht : IsUnit t.leadingCoeff) :
    IsUnit (s * t).leadingCoeff := by
  rw [Polynomial.leadingCoeff_mul]; exact hs.mul ht

/-- The denominator of `z_D = q³/(q² + 1)` times any power of `q` is monic. -/
theorem monic_X_pow_mul_zD_denom (k : ℕ) : ((X : ℤ[X]) ^ k * (X ^ 2 + 1)).Monic :=
  Polynomial.Monic.mul (monic_X_pow k) (by
    have : ((X : ℤ[X]) ^ 2 + 1) = X ^ 2 + C 1 := by simp
    rw [this]; exact monic_X_pow_add_C 1 (by norm_num))

/-- Bulk-share no-go, instance: `1/2 ≠ f / (q^k (q² + 1) t)` for every integral `f` and every `t` with unit leading
coefficient; that is, `1/2` is not a trace value with the `z_D` denominator. -/
theorem half_ne_zD_denom_value (k : ℕ) {t f : ℤ[X]} (ht : IsUnit t.leadingCoeff) :
    (X : ℤ[X]) ^ k * (X ^ 2 + 1) * t ≠ C 2 * f :=
  ne_two_mul_of_isUnit_leadingCoeff
    (isUnit_leadingCoeff_mul (isUnit_leadingCoeff_of_monic (monic_X_pow_mul_zD_denom k)) ht)

end QOU.Core
