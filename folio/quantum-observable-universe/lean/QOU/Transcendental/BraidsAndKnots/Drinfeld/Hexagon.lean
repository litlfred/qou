import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Pentagon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra

/-!
# The hexagons of `D_ℏ`

Stage S3 of bean `qou-zoyv`. The block hexagon

  `Φ(t₂₃, t₁₃) e^{iπ t^{sl}_{1,23}} Φ(t₁₂, t₂₃) = e^{iπ t^{sl}_{13}} Φ(t₁₂, t₁₃) e^{iπ t^{sl}_{12}}`

(`hexagon_sl`) follows from `BlockResidues.hexagon_blocks` through
`KZHexagonCentral.hexagon_rearranged`; the scalar parts `½|S||T|` separating the `𝔤𝔩₂` and
`sl₂` residues are central and cancel. Pulled back along the leg bijections this gives
Mathlib's two hexagon axioms in matrix form. Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S3)
This file is split into a chain under `Hexagon/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import `QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat` for the whole file.

Archimedean step: T2 expi_eq_eπ
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.DrinfeldAssociator Obj

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section Block

variable {L : Type} [Fintype L] [DecidableEq L] (Ψ : Associator.{0}) {c : ℂ}
  (hc : Transcendental ℚ c)

/-- `Φ(ℏ t_{S,T}, ℏ t_{U,V})` on `V^{⊗L}`. -/
def Φt (S T U V : Finset L) : EndL L :=
  Ψ.ΦN (c • tB ℂ 2 S T) (c • tB ℂ 2 U V) (nonResonant_tB Ψ hc S T) (nonResonant_tB Ψ hc U V)

theorem ΦB_eq_Φt (S T U : Finset L) : ΦB Ψ hc S T U = Φt Ψ hc S T T U := rfl

theorem Φt_congr {S T U V S' T' U' V' : Finset L} (h1 : tB ℂ 2 S T = tB ℂ 2 S' T')
    (h2 : tB ℂ 2 U V = tB ℂ 2 U' V') : Φt Ψ hc S T U V = Φt Ψ hc S' T' U' V' :=
  Ψ.ΦN_congr (by rw [h1]) (by rw [h2]) _ _ _ _

omit [Fintype L] [DecidableEq L] in
theorem expi_eq_eπ {L : Type*} [Fintype L] [DecidableEq L] (M : EndL L) :
    expi M = KZHexagon.eπ (-M) := by
  unfold expi KZHexagon.eπ; rw [neg_smul_neg]

end Block

section Transport

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']
  (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

include Ψ hc in
theorem reidx_Φt (e : L ≃ L') (S T U V : Finset L) :
    reidx e * Φt Ψ hc S T U V =
      Φt Ψ hc (S.map e.toEmbedding) (T.map e.toEmbedding) (U.map e.toEmbedding)
        (V.map e.toEmbedding) * reidx e :=
  Ψ.ΦN_intertwine _ _ _ _ (reidx e)
    (by rw [Matrix.mul_smul, Matrix.smul_mul, reidx_tB])
    (by rw [Matrix.mul_smul, Matrix.smul_mul, reidx_tB])
    _ _ _ _ (nonResonant_fromBlocks_tB Ψ hc _ _ _ _) (nonResonant_fromBlocks_tB Ψ hc _ _ _ _)

end Transport

section Whiskered

variable (c : ℂ)

end Whiskered

section Forward

variable (X Y Z : Obj)

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

end Forward

section Reverse

variable (X Y Z : Obj)

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)

theorem αinv_eq (X Y Z : Obj) : αinv Ψ hc X Y Z =
    Φt Ψ hc (blkY X Y Z) (blkZ X Y Z) (blkX X Y Z) (blkY X Y Z) * reidx (assocLegs X Y Z).symm :=
  rfl

end Reverse

end QOU.KZ.Drinfeld
