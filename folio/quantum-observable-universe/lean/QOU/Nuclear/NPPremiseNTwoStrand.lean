import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import QOU.MassTheory.TensorPowerCompression

/-!
# Premise N, two-strand coordinate identity

The one coordinate statement behind P2 of `NPPremiseNSuperselection`: on `V ⊗ V`
(basis `uu, ud, du, dd`, written as `Fin 4 → R`) the spin flip `F ⊗ F` and the tensor swap
conjugate the Jimbo braiding to the same endomorphism. Each operator is an element of
`Module.End R (Fin 4 → R)`: the braid generator `genEnd` of `V^{⊗2}`, the flip and the strand
exchange, read on the four words by `compress`. The lemmas `…_pi` give the coordinate functionals. Kept in this thin file so the
structural statements stay basis-free. No measured value.
-/

namespace QOU.Nuclear.NPPremiseNSuperselection

section TwoStrand
open QOU.MassTheory.FlipSymmetryAtOne QOU.MassTheory.FlipSymmetryFirstOrder
open QOU.MassTheory.TensorPowerCompression

variable {R : Type*} [CommRing R]

/-- The four words `uu, ud, du, dd` of `V ⊗ V` (`false = u`, `true = d`). -/
def words : Fin 4 → St 2 := ![![false, false], ![false, true], ![true, false], ![true, true]]

theorem words_injective : Function.Injective words := by decide

local notation "π" => LinearMap.proj (R := R) (φ := fun _ : Fin 4 => R)

/-- Jimbo braiding on `V ⊗ V`, basis `uu, ud, du, dd`, `h = q − qi` (corpus convention):
`uu ↦ q uu`, `ud ↦ du`, `du ↦ ud + (q − qi) du`, `dd ↦ q dd`. -/
def Rj (q qi : R) : Module.End R (Fin 4 → R) := compress words (genEnd q (q - qi) 0 1)

theorem Rj_pi (q qi : R) :
    Rj q qi = LinearMap.pi ![q • π 0, π 2, π 1 + (q - qi) • π 2, q • π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [Rj, compress_genEnd_apply words_injective ![0, 2, 1, 3] (by decide)]
  fin_cases a <;> simp [words] <;> ring

/-- Spin flip `F ⊗ F`: reverses the basis. -/
def FF : Module.End R (Fin 4 → R) := compress words flipOp

theorem FF_pi : (FF : Module.End R (Fin 4 → R)) = LinearMap.pi ![π 3, π 2, π 1, π 0] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [FF, flipOp, compress_funLeft_apply words_injective ![3, 2, 1, 0] (by decide)]
  fin_cases a <;> rfl

/-- Tensor swap `P`: exchanges `ud` and `du`. -/
def Sw : Module.End R (Fin 4 → R) := compress words (swapOp 0 1)

theorem Sw_pi : (Sw : Module.End R (Fin 4 → R)) = LinearMap.pi ![π 0, π 2, π 1, π 3] := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [Sw, swapOp, compress_funLeft_apply words_injective ![0, 2, 1, 3] (by decide)]
  fin_cases a <;> rfl

/-- **P2, two-strand identity.** `(F⊗F) Ř (F⊗F) = P Ř P`. -/
theorem flip_eq_swap (q qi : R) : FF * Rj q qi * FF = Sw * Rj q qi * Sw := by
  rw [FF_pi, Sw_pi, Rj_pi]
  ext v i; fin_cases i <;> simp

end TwoStrand
end QOU.Nuclear.NPPremiseNSuperselection
