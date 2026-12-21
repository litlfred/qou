import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# Premise N, two-strand coordinate identity

The one coordinate statement behind P2 of `NPPremiseNSuperselection`: on `V ⊗ V`
(basis `uu, ud, du, dd`, written as `Fin 4 → R`) the spin flip `F ⊗ F` and the tensor swap
conjugate the Jimbo braiding to the same endomorphism. Each operator is an element of
`Module.End R (Fin 4 → R)`, given by its coordinate functionals. Kept in this thin file so the
structural statements stay basis-free. No measured value.
-/

namespace QOU.Nuclear.NPPremiseNSuperselection

section TwoStrand
variable {R : Type*} [CommRing R]

local notation "π" => LinearMap.proj (R := R) (φ := fun _ : Fin 4 => R)

/-- Jimbo braiding on `V ⊗ V`, basis `uu, ud, du, dd`, `h = q − qi` (corpus convention):
`uu ↦ q uu`, `ud ↦ du`, `du ↦ ud + (q − qi) du`, `dd ↦ q dd`. -/
def Rj (q qi : R) : Module.End R (Fin 4 → R) :=
  LinearMap.pi ![q • π 0, π 2, π 1 + (q - qi) • π 2, q • π 3]
/-- Spin flip `F ⊗ F`: reverses the basis. -/
def FF : Module.End R (Fin 4 → R) := LinearMap.pi ![π 3, π 2, π 1, π 0]
/-- Tensor swap `P`: exchanges `ud` and `du`. -/
def Sw : Module.End R (Fin 4 → R) := LinearMap.pi ![π 0, π 2, π 1, π 3]

/-- **P2, two-strand identity.** `(F⊗F) Ř (F⊗F) = P Ř P`. -/
theorem flip_eq_swap (q qi : R) : FF * Rj q qi * FF = Sw * Rj q qi * Sw := by
  ext v i; fin_cases i <;> simp [FF, Sw, Rj] <;> ring

end TwoStrand
end QOU.Nuclear.NPPremiseNSuperselection
