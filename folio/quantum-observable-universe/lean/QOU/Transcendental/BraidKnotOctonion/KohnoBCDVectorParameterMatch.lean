import BraidKnotOctonion.BMWVectorFamily
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDLoopParameter
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorParameterZero

/-!
# The parameters of the KZ monodromy are those of the `R`-matrix

With `s = e^{πiκ/2}` the parameters `z = q - q⁻¹` and `r = ε q^{ε - N}` of the KZ monodromy are the
parameters of the vector `R`-matrix.

Archimedean step: T1 `par_match`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

/-- **The parameters agree.** -/
theorem par_match (ε : ℤˣ) (N : ℕ) (κ : ℂ) :
    zPar κ = (sPar κ ^ 2 : ℂˣ).1 - ((sPar κ ^ 2)⁻¹ : ℂˣ).1 ∧
      rPar (sgn ℂ ε : ℂ) N κ = (rUnit ε N (sPar κ)).1 := by
  have e : ((sPar κ ^ 2 : ℂˣ) : ℂ) = Complex.exp (κ * (Real.pi * Complex.I)) := by
    rw [Units.val_pow_eq_pow_val, sPar, Units.val_mk0, ← Complex.exp_nat_mul]
    congr 1; push_cast; ring
  refine ⟨by rw [zPar, qPar, Units.val_inv_eq_inv_val, e], ?_⟩
  rw [rPar, rUnit, Units.val_mul, Units.val_zpow_eq_zpow_val, e, ← Complex.exp_int_mul]
  congr 2
  have : ((sgn ℂ ε : ℂˣ) : ℂ) = ((ε : ℤ) : ℂ) := rfl
  rw [this]; push_cast; ring

end QOU.KohnoBCD.BMWTensor
