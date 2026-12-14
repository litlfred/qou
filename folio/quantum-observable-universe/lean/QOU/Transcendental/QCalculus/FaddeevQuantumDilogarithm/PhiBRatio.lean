import QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm.PhiBinvRatio

/-!
# `FaddeevQuantumDilogarithm`, step 3 of 4: `phi_b_ratio`

Split from `QOU.Transcendental.QCalculus.FaddeevQuantumDilogarithm` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevQuantumDilogarithm.lean`.

Archimedean step: T1 phi_b_ratio
-/

namespace QOU.MathlibExt.FaddeevQuantumDilogarithm

open Complex

variable {b : ℂ} {Φ : ℂ → ℂ}
/-- **Ratio form of the `b`-shift** (where `Φ` does not vanish): the defining
quotient `Φ_b(z - ib/2) / Φ_b(z + ib/2) = 1 + e^{2π b z}`. -/
theorem phi_b_ratio [h : FaddeevPhi b Φ] (z : ℂ) (hne : Φ (z + I * (b / 2)) ≠ 0) :
    Φ (z - I * (b / 2)) / Φ (z + I * (b / 2)) = 1 + Complex.exp (2 * (Real.pi : ℂ) * b * z) := by
  rw [h.shift_b z, mul_div_assoc, div_self hne, mul_one]

end QOU.MathlibExt.FaddeevQuantumDilogarithm
