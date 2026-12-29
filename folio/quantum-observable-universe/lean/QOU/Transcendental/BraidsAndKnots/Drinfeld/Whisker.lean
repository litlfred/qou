import QOU.BraidsAndKnots.Drinfeld.LegBlocks
import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator.KzPhiN
import QOU.Transcendental.BraidsAndKnots.DrinfeldAssociator
import Mathlib.Analysis.Matrix.Normed

/-!
# Whiskering: `X ↦ X ⊗ 1` and `X ↦ 1 ⊗ X` carry the KZ associator to the KZ associator

Stage S2 of bean `qou-zoyv`.

* The leg embeddings `inl`, `inr` turn flips into flips: `P_{ij} ⊗ 1 = P_{inl i, inl j}`
  (`kron_flip_one`), and similarly block Casimirs (`kron_tB_one`, `one_kron_tB`).
* `X ↦ X ⊗ 1` and `X ↦ 1 ⊗ X` are continuous `ℂ`-algebra maps (`whL`, `whR`). By
  `KZFunctorial.map_Φ` they carry `Φ(A, B)` to `Φ(A ⊗ 1, B ⊗ 1)` (`kron_Φ_one`, `one_kron_Φ`).

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2)

The flip and block-Casimir whiskering lemmas are algebraic and live in
`QOU/BraidsAndKnots/Drinfeld/LegBlocks.lean` (bean `qou-tnz5`).
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues QOU.KZ.DrinfeldAssociator

universe u

variable {L L' : Type u} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']

section Normed

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (L L')

/-- `X ↦ X ⊗ 1` as a `ℂ`-algebra map (stated with the normed-ring instances). -/
def whL : @AlgHom ℂ (EndL L) (EndL (L ⊕ L')) _
    (NormedRing.toRing (α := EndL L)).toSemiring (NormedRing.toRing (α := EndL (L ⊕ L'))).toSemiring
    (NormedAlgebra.toAlgebra (𝕜 := ℂ) (𝕜' := EndL L))
    (NormedAlgebra.toAlgebra (𝕜 := ℂ) (𝕜' := EndL (L ⊕ L'))) where
  toFun X := kron X 1
  map_one' := kron_one
  map_mul' X Y := by
    show kron (X * Y) 1 = kron X 1 * kron Y 1
    rw [kron_mul, Matrix.one_mul]
  map_zero' := by ext; simp [kron_apply]
  map_add' X Y := kron_add_left X Y 1
  commutes' r := by
    show kron (algebraMap ℂ (EndL L) r) 1 = algebraMap ℂ (EndL (L ⊕ L')) r
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, kron_smul_left, kron_one]

/-- `X ↦ 1 ⊗ X` as a `ℂ`-algebra map. -/
def whR : @AlgHom ℂ (EndL L') (EndL (L ⊕ L')) _
    (NormedRing.toRing (α := EndL L')).toSemiring (NormedRing.toRing (α := EndL (L ⊕ L'))).toSemiring
    (NormedAlgebra.toAlgebra (𝕜 := ℂ) (𝕜' := EndL L'))
    (NormedAlgebra.toAlgebra (𝕜 := ℂ) (𝕜' := EndL (L ⊕ L'))) where
  toFun X := kron 1 X
  map_one' := kron_one
  map_mul' X Y := by
    show kron 1 (X * Y) = kron 1 X * kron 1 Y
    rw [kron_mul, Matrix.one_mul]
  map_zero' := by ext; simp [kron_apply]
  map_add' X Y := kron_add_right 1 X Y
  commutes' r := by
    show kron 1 (algebraMap ℂ (EndL L') r) = algebraMap ℂ (EndL (L ⊕ L')) r
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, kron_smul_right, kron_one]

variable {L L'} (Ψ : Associator.{u})

/-- `Φ(A, B) ⊗ 1 = Φ(A ⊗ 1, B ⊗ 1)`. -/
theorem kron_Φ_one (A B : EndL L) (hA : NonResonant A) (hB : NonResonant B)
    (hA' : NonResonant (kron A (1 : EndL L'))) (hB' : NonResonant (kron B (1 : EndL L'))) :
    kron (Ψ.ΦN A B hA hB) (1 : EndL L') = Ψ.ΦN (kron A 1) (kron B 1) hA' hB' :=
  Ψ.map_ΦN (whL L L') (LinearMap.continuous_of_finiteDimensional (whL L L').toLinearMap)
    A B hA hB hA' hB'

/-- `1 ⊗ Φ(A, B) = Φ(1 ⊗ A, 1 ⊗ B)`. -/
theorem one_kron_Φ (A B : EndL L') (hA : NonResonant A) (hB : NonResonant B)
    (hA' : NonResonant (kron (1 : EndL L) A)) (hB' : NonResonant (kron (1 : EndL L) B)) :
    kron (1 : EndL L) (Ψ.ΦN A B hA hB) = Ψ.ΦN (kron 1 A) (kron 1 B) hA' hB' :=
  Ψ.map_ΦN (whR L L') (LinearMap.continuous_of_finiteDimensional (whR L L').toLinearMap)
    A B hA hB hA' hB'

end Normed

end QOU.KZ.Drinfeld
