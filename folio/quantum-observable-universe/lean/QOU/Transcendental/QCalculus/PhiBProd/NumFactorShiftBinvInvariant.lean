import QOU.Transcendental.QCalculus.PhiBProd.DenFactorShiftBInvariant

/-!
# `PhiBProd`, step 6 of 22: `numFactor_shift_binv_invariant`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 numFactor_shift_binv_invariant
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

lemma numFactor_shift_binv_invariant (hb0 : b ≠ 0) (z : ℂ) (k : ℕ) :
    numFactor b (z - I / (2 * b)) k = numFactor b (z + I / (2 * b)) k := by
  unfold numFactor
  have hminus : (Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * b * (z - I / (2 * b))
      = ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
          + 2 * (Real.pi : ℂ) * b * z) + -((Real.pi : ℂ) * I) := by
    field_simp
    ring
  have hplus : (Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * b * (z + I / (2 * b))
      = ((Real.pi : ℂ) * I * b ^ 2 * (2 * (k : ℂ) + 1)
          + 2 * (Real.pi : ℂ) * b * z) + (Real.pi : ℂ) * I := by
    field_simp
    ring
  rw [hminus, hplus]
  simp [Complex.exp_add, Complex.exp_neg, Complex.exp_pi_mul_I]

end QOU.MathlibExt.PhiBProd
