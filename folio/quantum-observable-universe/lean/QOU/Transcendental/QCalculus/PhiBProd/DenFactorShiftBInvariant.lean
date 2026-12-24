import QOU.Transcendental.QCalculus.PhiBProd.NumEvenZero

/-!
# `PhiBProd`, step 5 of 22: `denFactor_shift_b_invariant`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T1 denFactor_shift_b_invariant
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

lemma denFactor_shift_b_invariant (hb0 : b ≠ 0) (z : ℂ) (k : ℕ) :
    denFactor b (z - I * (b / 2)) k = denFactor b (z + I * (b / 2)) k := by
  unfold denFactor
  have hminus : -((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * (z - I * (b / 2)) / b
      = (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
          + 2 * (Real.pi : ℂ) * z / b) + -((Real.pi : ℂ) * I) := by
    field_simp
    ring
  have hplus : -((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * (z + I * (b / 2)) / b
      = (-((Real.pi : ℂ) * I) / b ^ 2 * (2 * (k : ℂ) + 1)
          + 2 * (Real.pi : ℂ) * z / b) + (Real.pi : ℂ) * I := by
    field_simp
    ring
  rw [hminus, hplus]
  simp [Complex.exp_add, Complex.exp_neg, Complex.exp_pi_mul_I]

end QOU.MathlibExt.PhiBProd
