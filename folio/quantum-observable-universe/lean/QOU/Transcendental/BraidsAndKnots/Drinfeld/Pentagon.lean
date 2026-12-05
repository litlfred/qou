import QOU.Transcendental.BraidsAndKnots.Drinfeld.Transport
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics

/-!
# The pentagon for the associator of `D_ℏ`

Stage S2 of bean `qou-zoyv`. The matrix identity behind `MonoidalCategory.pentagon`:

  `(1 ⊗ α_{X,Y,Z}) · α_{W, X⊗Y, Z} · (α_{W,X,Y} ⊗ 1) = α_{W, X, Y⊗Z} · α_{W⊗X, Y, Z}`.

All reindexings are moved to the left (`reidx_ΦB`). Whiskering is handled by `kron_ΦB_one` and
`one_kron_ΦB`. What remains is `BlockResidues.pentagon_blocks` for the four leg blocks of
`((W ⊗ X) ⊗ Y) ⊗ Z`.

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2)
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues QOU.KZ.DrinfeldAssociator Obj

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)
include Ψ hc

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']

theorem ΦB_mul_reidx (e : L ≃ L') (S T U : Finset L') :
    ΦB Ψ hc S T U * reidx e =
      reidx e * ΦB Ψ hc (S.map e.symm.toEmbedding) (T.map e.symm.toEmbedding)
        (U.map e.symm.toEmbedding) := by
  have h := reidx_ΦB Ψ hc e.symm S T U
  calc ΦB Ψ hc S T U * reidx e = reidx e * (reidx e.symm * ΦB Ψ hc S T U) * reidx e := by
        rw [← Matrix.mul_assoc, reidx_mul, Equiv.symm_trans_self, reidx_refl, Matrix.one_mul]
    _ = _ := by
        rw [h, Matrix.mul_assoc, Matrix.mul_assoc, reidx_mul, Equiv.self_trans_symm, reidx_refl,
          Matrix.mul_one]

section Pent

variable (W X Y Z : Obj)

/-- The block pentagon in terms of `ΦB`. -/
theorem pentagon_ΦB :
    ΦB Ψ hc (P2 W X Y Z) (P3 W X Y Z) (P4 W X Y Z) *
        ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z ∪ P3 W X Y Z) (P4 W X Y Z) *
        ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z) (P3 W X Y Z) =
      ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z) (P3 W X Y Z ∪ P4 W X Y Z) *
        ΦB Ψ hc (P1 W X Y Z ∪ P2 W X Y Z) (P3 W X Y Z) (P4 W X Y Z) := by
  have PB := Ψ.pentagon_blocksN (n := 2) hc (blocks4 W X Y Z)
  have q1 : ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z ∪ P3 W X Y Z) (P4 W X Y Z) =
      Ψ.ΦN ((blockRes 2 c (blocks4 W X Y Z)).t12 + (blockRes 2 c (blocks4 W X Y Z)).t13)
        ((blockRes 2 c (blocks4 W X Y Z)).t24 + (blockRes 2 c (blocks4 W X Y Z)).t34)
        (nr1213 hc _) (nr2434 hc _) :=
    Ψ.ΦN_congr
      (by
        show c • tB ℂ 2 (P1 W X Y Z) (P2 W X Y Z ∪ P3 W X Y Z) =
          c • tB ℂ 2 (P1 W X Y Z) (P2 W X Y Z) + c • tB ℂ 2 (P1 W X Y Z) (P3 W X Y Z)
        rw [tB_union_right (show Disjoint (P2 W X Y Z) (P3 W X Y Z) from (blocks4 W X Y Z).d23),
          smul_add])
      (by
        show c • tB ℂ 2 (P2 W X Y Z ∪ P3 W X Y Z) (P4 W X Y Z) =
          c • tB ℂ 2 (P2 W X Y Z) (P4 W X Y Z) + c • tB ℂ 2 (P3 W X Y Z) (P4 W X Y Z)
        rw [tB_union_left (show Disjoint (P2 W X Y Z) (P3 W X Y Z) from (blocks4 W X Y Z).d23),
          smul_add]) _ _ _ _
  have q2 : ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z) (P3 W X Y Z ∪ P4 W X Y Z) =
      Ψ.ΦN (blockRes 2 c (blocks4 W X Y Z)).t12
        ((blockRes 2 c (blocks4 W X Y Z)).t23 + (blockRes 2 c (blocks4 W X Y Z)).t24)
        (nr12 hc _) (nr2324 hc _) :=
    Ψ.ΦN_congr rfl
      (by
        show c • tB ℂ 2 (P2 W X Y Z) (P3 W X Y Z ∪ P4 W X Y Z) =
          c • tB ℂ 2 (P2 W X Y Z) (P3 W X Y Z) + c • tB ℂ 2 (P2 W X Y Z) (P4 W X Y Z)
        rw [tB_union_right (show Disjoint (P3 W X Y Z) (P4 W X Y Z) from (blocks4 W X Y Z).d34),
          smul_add]) _ _ _ _
  have q3 : ΦB Ψ hc (P1 W X Y Z ∪ P2 W X Y Z) (P3 W X Y Z) (P4 W X Y Z) =
      Ψ.ΦN ((blockRes 2 c (blocks4 W X Y Z)).t13 + (blockRes 2 c (blocks4 W X Y Z)).t23)
        (blockRes 2 c (blocks4 W X Y Z)).t34 (nr1323 hc _) (nr34 hc _) :=
    Ψ.ΦN_congr
      (by
        show c • tB ℂ 2 (P1 W X Y Z ∪ P2 W X Y Z) (P3 W X Y Z) =
          c • tB ℂ 2 (P1 W X Y Z) (P3 W X Y Z) + c • tB ℂ 2 (P2 W X Y Z) (P3 W X Y Z)
        rw [tB_union_left (show Disjoint (P1 W X Y Z) (P2 W X Y Z) from (blocks4 W X Y Z).d12),
          smul_add]) rfl _ _ _ _
  rw [q1, q2, q3]
  exact PB

/-- **The pentagon for `D_ℏ`** (matrix form, `ℏ` transcendental). -/
theorem pentagon_mat :
    kron (1 : EndL (Leaves W)) (αmat Ψ hc X Y Z) * (αmat Ψ hc W (tensor X Y) Z *
      kron (αmat Ψ hc W X Y) (1 : EndL (Leaves Z))) =
    αmat Ψ hc W X (tensor Y Z) * αmat Ψ hc (tensor W X) Y Z := by
  -- the three factors on the left
  have h1 : kron (αmat Ψ hc W X Y) (1 : EndL (Leaves Z)) =
      reidx (e1 W X Y Z) * ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z) (P3 W X Y Z) := by
    rw [αmat, kron_mul_one, kron_reidx_one, kron_ΦB_one, blk1, blk2, blk3]; rfl
  have h3 : kron (1 : EndL (Leaves W)) (αmat Ψ hc X Y Z) =
      reidx (Equiv.sumCongr (Equiv.refl _) (assocLegs X Y Z)) *
        ΦB Ψ hc ((blkX X Y Z).map Function.Embedding.inr) ((blkY X Y Z).map Function.Embedding.inr)
          ((blkZ X Y Z).map Function.Embedding.inr) := by
    rw [αmat, one_kron_mul, one_kron_reidx, one_kron_ΦB]
  have m2 : ΦB Ψ hc (blkX W (tensor X Y) Z) (blkY W (tensor X Y) Z) (blkZ W (tensor X Y) Z) *
      reidx (e1 W X Y Z) = reidx (e1 W X Y Z) *
        ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z ∪ P3 W X Y Z) (P4 W X Y Z) := by
    rw [ΦB_mul_reidx, ΦB_congr Ψ hc (blk2X W X Y Z) (blk2Y W X Y Z) (blk2Z W X Y Z)]
  have m3 : ΦB Ψ hc ((blkX X Y Z).map Function.Embedding.inr) ((blkY X Y Z).map Function.Embedding.inr)
      ((blkZ X Y Z).map Function.Embedding.inr) * reidx (e12 W X Y Z) =
      reidx (e12 W X Y Z) * ΦB Ψ hc (P2 W X Y Z) (P3 W X Y Z) (P4 W X Y Z) := by
    rw [ΦB_mul_reidx, ΦB_congr Ψ hc (blk3X W X Y Z) (blk3Y W X Y Z) (blk3Z W X Y Z)]
  have m5 : ΦB Ψ hc (blkX W X (tensor Y Z)) (blkY W X (tensor Y Z)) (blkZ W X (tensor Y Z)) *
      reidx (assocLegs (tensor W X) Y Z) = reidx (assocLegs (tensor W X) Y Z) *
        ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z) (P3 W X Y Z ∪ P4 W X Y Z) := by
    rw [ΦB_mul_reidx, ΦB_congr Ψ hc (blk5X W X Y Z) (blk5Y W X Y Z) (blk5Z W X Y Z)]
  have hL : kron (1 : EndL (Leaves W)) (αmat Ψ hc X Y Z) * (αmat Ψ hc W (tensor X Y) Z *
      kron (αmat Ψ hc W X Y) (1 : EndL (Leaves Z))) =
      reidx ((e12 W X Y Z).trans (Equiv.sumCongr (Equiv.refl _) (assocLegs X Y Z))) *
        (ΦB Ψ hc (P2 W X Y Z) (P3 W X Y Z) (P4 W X Y Z) *
          ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z ∪ P3 W X Y Z) (P4 W X Y Z) *
          ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z) (P3 W X Y Z)) := by
    rw [h3, h1, αmat]
    rw [Matrix.mul_assoc (reidx (assocLegs W (X.tensor Y) Z)),
      ← Matrix.mul_assoc (ΦB Ψ hc (blkX W (X.tensor Y) Z) (blkY W (X.tensor Y) Z) (blkZ W (X.tensor Y) Z))
        (reidx (e1 W X Y Z)), m2]
    rw [← Matrix.mul_assoc (reidx (assocLegs W (X.tensor Y) Z)),
      ← Matrix.mul_assoc (reidx (assocLegs W (X.tensor Y) Z)), reidx_mul]
    rw [show (e1 W X Y Z).trans (assocLegs W (X.tensor Y) Z) = e12 W X Y Z from rfl]
    rw [Matrix.mul_assoc (reidx ((Equiv.refl W.Leaves).sumCongr (assocLegs X Y Z))),
      Matrix.mul_assoc (reidx (e12 W X Y Z)),
      ← Matrix.mul_assoc (ΦB Ψ hc (map Function.Embedding.inr (blkX X Y Z))
        (map Function.Embedding.inr (blkY X Y Z)) (map Function.Embedding.inr (blkZ X Y Z)))
        (reidx (e12 W X Y Z)), m3, Matrix.mul_assoc (reidx (e12 W X Y Z)),
      ← Matrix.mul_assoc (reidx ((Equiv.refl W.Leaves).sumCongr (assocLegs X Y Z))), reidx_mul,
      Matrix.mul_assoc (ΦB Ψ hc (P2 W X Y Z) (P3 W X Y Z) (P4 W X Y Z))]
  have hR : αmat Ψ hc W X (tensor Y Z) * αmat Ψ hc (tensor W X) Y Z =
      reidx ((assocLegs (tensor W X) Y Z).trans (assocLegs W X (tensor Y Z))) *
        (ΦB Ψ hc (P1 W X Y Z) (P2 W X Y Z) (P3 W X Y Z ∪ P4 W X Y Z) *
          ΦB Ψ hc (P1 W X Y Z ∪ P2 W X Y Z) (P3 W X Y Z) (P4 W X Y Z)) := by
    rw [αmat, αmat, ΦB_congr Ψ hc (blk4X W X Y Z) (blk4Y W X Y Z) (blk4Z W X Y Z)]
    rw [Matrix.mul_assoc (reidx (assocLegs W X (Y.tensor Z))),
      ← Matrix.mul_assoc (ΦB Ψ hc (blkX W X (Y.tensor Z)) (blkY W X (Y.tensor Z)) (blkZ W X (Y.tensor Z)))
        (reidx (assocLegs (W.tensor X) Y Z)), m5, Matrix.mul_assoc (reidx (assocLegs (W.tensor X) Y Z)),
      ← Matrix.mul_assoc (reidx (assocLegs W X (Y.tensor Z))), reidx_mul]
  rw [hL, hR, legs_pentagon, pentagon_ΦB]

end Pent

end QOU.KZ.Drinfeld
