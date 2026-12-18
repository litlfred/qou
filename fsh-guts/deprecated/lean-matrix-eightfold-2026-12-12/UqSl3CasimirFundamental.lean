import QOU.Transcendental.EightfoldWay.UqSl3FundamentalGenerators
import QOU.EightfoldWay.UqSl3QuantumCasimir

/-!
# The twisted-central element on the fundamental module (candidate, scope (a), nothing wired)

The explicit 3×3 generators of `UqSl3FundamentalGenerators` satisfy `UqSl3Rel`, and the
twisted-central element `casX` of `UqSl3QuantumCasimir` evaluates there to a diagonal matrix
`diag(1 + qi⁴ + qi⁶, q² + qi² + qi⁴, q² + qi² + qi⁴)`. With `M = diag(m₁, m₂, m₂)`,
`m₁ = q² m₂`, the product `casX · M` is the scalar `m₂ (q² + qi² + qi⁴)`; for the
cube-root normalisation `m₂ = q^{-2/3}` this is `q^{-14/3}(1 + q² + q⁶)`. No measured value
enters; no real numbers.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3Casimir

open QOU.EightfoldWay.UqSl3 Matrix

variable {R : Type*} [CommRing R]

section
variable (q qi : R) (h : q * qi = 1)
include h

theorem fundamental_rel :
    UqSl3Rel q qi (E1 : Matrix (Fin 3) (Fin 3) R) E2 F1 F2 (K1 q qi) (K2 q qi) (K1 qi q)
      (K2 qi q) where
  hq := h
  K1K1i := K1_mul_K1inv q qi h
  K1iK1 := by
    have := K1_mul_K1inv qi q (by rw [mul_comm]; exact h)
    exact this
  K2K2i := K2_mul_K2inv q qi h
  K2iK2 := by
    have := K2_mul_K2inv qi q (by rw [mul_comm]; exact h)
    exact this
  K1K2 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [K1, K2, Matrix.mul_apply, Fin.sum_univ_three, mul_comm]
  K1E1 := K1_E1 q qi h
  K1E2 := K1_E2 q qi h
  K2E1 := K2_E1 q qi h
  K2E2 := K2_E2 q qi h
  K1F1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [K1, F1, Matrix.mul_apply, Fin.sum_univ_three] <;> grind
  K1F2 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [K1, F2, Matrix.mul_apply, Fin.sum_univ_three] <;> grind
  K2F1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [K2, F1, Matrix.mul_apply, Fin.sum_univ_three] <;> grind
  K2F2 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [K2, F2, Matrix.mul_apply, Fin.sum_univ_three] <;> grind
  EF11 := E1F1_comm q qi h
  EF22 := E2F2_comm q qi h
  EF12 := by
    rw [E1F2_comm, sub_self, smul_zero]
  EF21 := by
    rw [E2F1_comm, sub_self, smul_zero]
  serreE12 := serre_E q qi
  serreE21 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [E1, E2, Matrix.mul_apply, Fin.sum_univ_three]
  serreF12 := serre_F q qi
  serreF21 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [F1, F2, Matrix.mul_apply, Fin.sum_univ_three]

/-- The evaluation of the twisted-central element on the fundamental module. -/
theorem casX_fundamental :
    casX q qi (E1 : Matrix (Fin 3) (Fin 3) R) E2 F1 F2 (K1 q qi) (K2 q qi) (K1 qi q) (K2 qi q)
      = !![1 + qi ^ 4 + qi ^ 6, 0, 0; 0, q ^ 2 + qi ^ 2 + qi ^ 4, 0;
           0, 0, q ^ 2 + qi ^ 2 + qi ^ 4] := by
  unfold casX casE12 casF12
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [K1, K2, E1, E2, F1, F2, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

/-- `M = diag(q² m, m, m)` (the weight-lattice companion `K_{2ε₁}` up to the scalar `m`). -/
def fundM (q m : R) : Matrix (Fin 3) (Fin 3) R := !![q ^ 2 * m, 0, 0; 0, m, 0; 0, 0, m]

theorem fundM_companion (m : R) :
    TwistCompanion q qi (E1 : Matrix (Fin 3) (Fin 3) R) E2 F1 F2 (K1 q qi) (K2 q qi)
      (K1 qi q) (K2 qi q) (fundM q m) where
  ME1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, K1, E1, Matrix.mul_apply, Fin.sum_univ_three] <;> grind
  ME2 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, E2, Matrix.mul_apply, Fin.sum_univ_three]
  MF1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, F1, Matrix.mul_apply, Fin.sum_univ_three] <;> grind
  MF2 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, F2, Matrix.mul_apply, Fin.sum_univ_three]
  MK1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, K1, Matrix.mul_apply, Fin.sum_univ_three, mul_comm]
  MK2 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, K2, Matrix.mul_apply, Fin.sum_univ_three, mul_comm]
  MK1i := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, K1, Matrix.mul_apply, Fin.sum_univ_three, mul_comm]
  MK2i := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [fundM, K2, Matrix.mul_apply, Fin.sum_univ_three, mul_comm]

/-- The central element `casX * M` acts on the fundamental module as the scalar
`m (q² + qi² + qi⁴)`; for `m = q^{-2/3}` it is `q^{-14/3} (1 + q² + q⁶)`. -/
theorem casC_fundamental (m : R) :
    casX q qi (E1 : Matrix (Fin 3) (Fin 3) R) E2 F1 F2 (K1 q qi) (K2 q qi) (K1 qi q) (K2 qi q)
      * fundM q m = (m * (q ^ 2 + qi ^ 2 + qi ^ 4)) • (1 : Matrix (Fin 3) (Fin 3) R) := by
  rw [casX_fundamental q qi h]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [fundM, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

end

end QOU.EightfoldWay.UqSl3Casimir
