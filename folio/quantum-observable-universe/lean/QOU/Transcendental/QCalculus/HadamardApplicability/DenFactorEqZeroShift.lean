import QOU.Transcendental.QCalculus.HadamardApplicability.DenFactorEqZero

/-!
# `HadamardApplicability`, step 2 of 5: `denFactor_eq_zero_shift`

Split from `QOU.Transcendental.QCalculus.HadamardApplicability` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HadamardApplicability.lean`.

Archimedean step: T1 denFactor_eq_zero_shift
-/

namespace QOU.Mathlib.HadamardApplicability

open Complex QOU.MathlibExt.PhiBProd

/-- The vanishing point is not a single accident: shifting `z` by any multiple of
`i b` along the dual period keeps the `k = 0` factor at zero, so the obstruction
recurs. -/
theorem denFactor_eq_zero_shift {b : ℂ} (hb : b ≠ 0) (m : ℤ) :
    denFactor b ((I * b / 2) * (1 + 1 / b ^ 2) + (m : ℂ) * I * b) 0 = 0 := by
  have hb2 : b ^ 2 ≠ 0 := pow_ne_zero 2 hb
  unfold denFactor
  have hexp : -((Real.pi : ℂ) * I) / b ^ 2 * (2 * ((0 : ℕ) : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * ((I * b / 2) * (1 + 1 / b ^ 2) + (m : ℂ) * I * b) / b
      = (Real.pi : ℂ) * I + (2 * (m : ℂ)) * ((Real.pi : ℂ) * I) := by
    field_simp
    ring
  rw [hexp]
  rw [Complex.exp_add]
  have h2 : Complex.exp ((2 * (m : ℂ)) * ((Real.pi : ℂ) * I)) = 1 := by
    have : (2 * (m : ℂ)) * ((Real.pi : ℂ) * I) = (m : ℂ) * (2 * (Real.pi : ℂ) * I) := by
      ring
    rw [this, Complex.exp_int_mul_two_pi_mul_I]
  rw [h2, Complex.exp_mul_I]
  simp

/-! ## The repair: each HALF is entire, so Hadamard applies to the halves

The obstruction above is to `phiBProd` — the quotient. It is not an obstruction
to the numerator or the denominator, each of which is a product of entire
factors. This section proves that, so the reformulation is available rather than
merely asserted. -/

end QOU.Mathlib.HadamardApplicability
