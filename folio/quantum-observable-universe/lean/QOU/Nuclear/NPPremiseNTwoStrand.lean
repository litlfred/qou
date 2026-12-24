import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.FinCases

/-!
# Premise N, two-strand coordinate identity

The one coordinate statement behind P2 of `NPPremiseNSuperselection`: on `V ⊗ V`
(basis `uu, ud, du, dd`) the spin flip `F ⊗ F` and the tensor swap conjugate the
Jimbo braiding to the same matrix. Kept in this thin file so the structural
statements stay basis-free. No measured value.
-/

namespace QOU.Nuclear.NPPremiseNSuperselection

section TwoStrand
variable {R : Type*} [CommRing R]

/-- Jimbo braiding on `V ⊗ V`, basis `uu, ud, du, dd`, `h = q − qi` (corpus convention). -/
def Rj (q qi : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0; 0, 0, 1, 0; 0, 1, q - qi, 0; 0, 0, 0, q]
/-- Spin flip `F ⊗ F` and tensor swap `P`. -/
def FF : Matrix (Fin 4) (Fin 4) R := !![0, 0, 0, 1; 0, 0, 1, 0; 0, 1, 0, 0; 1, 0, 0, 0]
def Sw : Matrix (Fin 4) (Fin 4) R := !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1]

/-- **P2, two-strand identity.** `(F⊗F) Ř (F⊗F) = P Ř P`. -/
theorem flip_eq_swap (q qi : R) : FF * Rj q qi * FF = Sw * Rj q qi * Sw := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [FF, Sw, Rj, Matrix.mul_apply, Fin.sum_univ_four]

end TwoStrand
end QOU.Nuclear.NPPremiseNSuperselection
