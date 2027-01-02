import QOU.Transcendental.QCalculus.PhiBProd
import Mathlib.Analysis.Normed.Module.MultipliableUniformlyOn
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# `HadamardApplicability`, step 1 of 5: `denFactor_eq_zero`

Split from `QOU.Transcendental.QCalculus.HadamardApplicability` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HadamardApplicability.lean`.

Archimedean step: T1 denFactor_eq_zero
-/

namespace QOU.Mathlib.HadamardApplicability

open Complex QOU.MathlibExt.PhiBProd

/-- The `k = 0` denominator factor of the modular-double product vanishes at an
explicit point, for every `b ≠ 0`.

`phiBProd` is defined as a quotient by `∏' k, denFactor b z k`, so this is the
obstruction to `phiBProd` being entire — see the module docstring for exactly
what is and is not concluded from it. -/
theorem denFactor_eq_zero {b : ℂ} (hb : b ≠ 0) :
    denFactor b ((I * b / 2) * (1 + 1 / b ^ 2)) 0 = 0 := by
  have hb2 : b ^ 2 ≠ 0 := pow_ne_zero 2 hb
  unfold denFactor
  have hexp : -((Real.pi : ℂ) * I) / b ^ 2 * (2 * ((0 : ℕ) : ℂ) + 1)
      + 2 * (Real.pi : ℂ) * ((I * b / 2) * (1 + 1 / b ^ 2)) / b
      = (Real.pi : ℂ) * I := by
    field_simp
    ring
  rw [hexp, Complex.exp_mul_I]
  simp

end QOU.Mathlib.HadamardApplicability
