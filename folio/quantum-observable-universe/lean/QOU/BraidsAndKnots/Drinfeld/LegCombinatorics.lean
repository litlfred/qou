import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra
import QOU.BraidsAndKnots.Drinfeld.Category

/-!
# Leg combinatorics of `D_ℏ`: blocks of a tensor word, braiding and hexagon legs

The leaf-set bookkeeping behind the braiding and the hexagons of `D_ℏ` (bean `qou-zoyv`, stages
S3 and S4): the left and right blocks `bL`, `bR` of `X ⊗ Y`, the braiding legs `swapLegs`, the
re-indexings `eTop`, `eA`, `fRev`, `gRev` with the block identities `fwd*`, `rv*`, and how
`reidx` and `kron` transport single-leaf blocks and the leg Casimir `tsl`. Pure finite
combinatorics and matrix algebra; no limit is taken. Moved out of
`QOU/Transcendental/BraidsAndKnots/Drinfeld/{Braiding,Hexagon}.lean` with names kept.
Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stages S3, S4)
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj

section Kron

theorem kron_mul_one {L L' L'' M : Type*} [Fintype L'] [DecidableEq L'] [Fintype M] [DecidableEq M]
    (A : Matrix (L → Fin 2) (L' → Fin 2) ℂ) (B : Matrix (L' → Fin 2) (L'' → Fin 2) ℂ) :
    kron (A * B) (1 : EndL M) = kron A (1 : EndL M) * kron B (1 : EndL M) := by
  rw [kron_mul, Matrix.one_mul]

theorem one_kron_mul {L L' L'' M : Type*} [Fintype L'] [DecidableEq L'] [Fintype M] [DecidableEq M]
    (A : Matrix (L → Fin 2) (L' → Fin 2) ℂ) (B : Matrix (L' → Fin 2) (L'' → Fin 2) ℂ) :
    kron (1 : EndL M) (A * B) = kron (1 : EndL M) A * kron (1 : EndL M) B := by
  rw [kron_mul, Matrix.one_mul]

end Kron

section Blocks

/-- The blocks of `X ⊗ Y`. -/
def bL (X Y : Obj) : Finset (Leaves (tensor X Y)) := univ.map Function.Embedding.inl

def bR (X Y : Obj) : Finset (Leaves (tensor X Y)) := univ.map Function.Embedding.inr

theorem disj_bLR (X Y : Obj) : Disjoint (bL X Y) (bR X Y) := by
  rw [Finset.disjoint_left]; intro k; rcases k with k | k <;> simp [bL, bR]

/-- The braiding legs `X ⊗ Y ≃ Y ⊗ X`. -/
def swapLegs (X Y : Obj) : Leaves (tensor X Y) ≃ Leaves (tensor Y X) := Equiv.sumComm _ _

theorem commute_diag_tsl {L : Type*} [Fintype L] [DecidableEq L] {S T : Finset L}
    (h : Disjoint S T) (a : Matrix (Fin 2) (Fin 2) ℂ) : Commute (diag L a) (tsl S T) := by
  have e : tsl S T = tB ℂ 2 S T - ((1 / 2 : ℂ) * (S.card * T.card : ℕ)) • 1 := by
    rw [tB_eq_tsl h]; abel
  rw [e]
  exact ((commute_tB_diag S T a).symm).sub_right ((Commute.one_right _).smul_right _)

theorem blk_bL (X Y : Obj) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    blk (bL X Y) a = kron (ρ X a) (1 : EndL (Leaves Y)) := by
  rw [bL, blk_inl, blk_univ, ρ_eq_diag]

theorem blk_bR (X Y : Obj) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    blk (bR X Y) a = kron (1 : EndL (Leaves X)) (ρ Y a) := by
  rw [bR, blk_inr, blk_univ, ρ_eq_diag]

theorem reidx_swap_kron {X₁ X₂ Y₁ Y₂ : Obj} (f : X₁ ⟶ Y₁) (g : X₂ ⟶ Y₂) :
    reidx (swapLegs Y₁ Y₂) * kron f.1 g.1 = kron g.1 f.1 * reidx (swapLegs X₁ X₂) := by
  ext y x
  rw [reidx_mul_apply, mul_reidx_apply]
  simp only [kron_apply, mul_comm]
  rfl

end Blocks

section Transport

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']

theorem reidx_blk (e : L ≃ L') (S : Finset L) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    reidx e * blk S a = blk (S.map e.toEmbedding) a * reidx e := by
  simp only [blk, Matrix.mul_sum, Matrix.sum_mul, reidx_leafOp, Finset.sum_map]
  rfl

theorem reidx_tsl (e : L ≃ L') (S T : Finset L) :
    reidx e * tsl S T = tsl (S.map e.toEmbedding) (T.map e.toEmbedding) * reidx e :=
  intertwine_tsl _ (fun a _ => reidx_blk e S a) (fun a _ => reidx_blk e T a)

theorem kron_tsl_one (S T : Finset L) :
    kron (tsl S T) (1 : EndL L') =
      tsl (S.map Function.Embedding.inl) (T.map Function.Embedding.inl) := by
  simp only [tsl, blk_inl, kron_add_left, kron_smul_left, kron_mul_one]

theorem one_kron_tsl (S T : Finset L') :
    kron (1 : EndL L) (tsl S T) =
      tsl (S.map Function.Embedding.inr) (T.map Function.Embedding.inr) := by
  simp only [tsl, blk_inr, kron_add_right, kron_smul_right, one_kron_mul]

end Transport

section Forward

variable (X Y Z : Obj)

/-- The leg bijection `(X ⊗ Y) ⊗ Z ≃ (Y ⊗ Z) ⊗ X` along the top of the hexagon. -/
def eTop : Leaves (tensor (tensor X Y) Z) ≃ Leaves (tensor (tensor Y Z) X) :=
  (assocLegs X Y Z).trans (swapLegs X (tensor Y Z))

/-- The leg bijection `(X ⊗ Y) ⊗ Z ≃ (Y ⊗ X) ⊗ Z`. -/
def eA : Leaves (tensor (tensor X Y) Z) ≃ Leaves (tensor (tensor Y X) Z) :=
  Equiv.sumCongr (swapLegs X Y) (Equiv.refl _)

theorem fwd1 : (bL X (tensor Y Z)).map (assocLegs X Y Z).symm.toEmbedding = blkX X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [bL, blkX, assocLegs]

theorem fwd2 : (bR X (tensor Y Z)).map (assocLegs X Y Z).symm.toEmbedding =
    blkY X Y Z ∪ blkZ X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [bR, blkY, blkZ, assocLegs]

theorem fwd3X : (blkX Y Z X).map (eTop X Y Z).symm.toEmbedding = blkY X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [blkX, blkY, eTop, assocLegs, swapLegs]

theorem fwd3Y : (blkY Y Z X).map (eTop X Y Z).symm.toEmbedding = blkZ X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [blkY, blkZ, eTop, assocLegs, swapLegs]

theorem fwd3Z : (blkZ Y Z X).map (eTop X Y Z).symm.toEmbedding = blkX X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [blkZ, blkX, eTop, assocLegs, swapLegs]

theorem fwd4L : ((bL X Y).map (Function.Embedding.inl :
    Leaves (tensor X Y) ↪ Leaves (tensor X Y) ⊕ Leaves Z)) = blkX X Y Z := by
  rw [bL, Finset.map_map]; rfl

theorem fwd4R : ((bR X Y).map (Function.Embedding.inl :
    Leaves (tensor X Y) ↪ Leaves (tensor X Y) ⊕ Leaves Z)) = blkY X Y Z := by
  rw [bR, Finset.map_map]; rfl

theorem fwd5X : (blkX Y X Z).map (eA X Y Z).symm.toEmbedding = blkY X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [blkX, blkY, eA, swapLegs]

theorem fwd5Y : (blkY Y X Z).map (eA X Y Z).symm.toEmbedding = blkX X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [blkX, blkY, eA, swapLegs]

theorem fwd5Z : (blkZ Y X Z).map (eA X Y Z).symm.toEmbedding = blkZ X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [blkZ, eA, swapLegs]

theorem fwd6L : ((bL X Z).map (Function.Embedding.inr :
    Leaves (tensor X Z) ↪ Leaves Y ⊕ Leaves (tensor X Z))).map
      ((eA X Y Z).trans (assocLegs Y X Z)).symm.toEmbedding = blkX X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [bL, blkX, eA, swapLegs, assocLegs]

theorem fwd6R : ((bR X Z).map (Function.Embedding.inr :
    Leaves (tensor X Z) ↪ Leaves Y ⊕ Leaves (tensor X Z))).map
      ((eA X Y Z).trans (assocLegs Y X Z)).symm.toEmbedding = blkZ X Y Z := by
  ext k; rcases k with (k | k) | k <;> simp [bR, blkZ, eA, swapLegs, assocLegs]

theorem legs_hexagon_fwd : (eTop X Y Z).trans (assocLegs Y Z X) =
    ((eA X Y Z).trans (assocLegs Y X Z)).trans
      (Equiv.sumCongr (Equiv.refl _) (swapLegs X Z)) := by
  ext k; rcases k with (k | k) | k <;> rfl

theorem disj_blkXZ : Disjoint (blkX X Y Z) (blkZ X Y Z) := by
  rw [Finset.disjoint_left]; intro k; rcases k with (k | k) | k <;> simp [blkX, blkZ]

end Forward

section Reverse

variable (X Y Z : Obj)

/-- The leg blocks of `X ⊗ (Y ⊗ Z)`. -/
def R1 : Finset (Leaves (tensor X (tensor Y Z))) := bL X (tensor Y Z)

def R2 : Finset (Leaves (tensor X (tensor Y Z))) :=
  (bL Y Z).map (Function.Embedding.inr : Leaves (tensor Y Z) ↪ Leaves X ⊕ Leaves (tensor Y Z))

def R3 : Finset (Leaves (tensor X (tensor Y Z))) :=
  (bR Y Z).map (Function.Embedding.inr : Leaves (tensor Y Z) ↪ Leaves X ⊕ Leaves (tensor Y Z))

theorem dR12 : Disjoint (R1 X Y Z) (R2 X Y Z) := by
  rw [Finset.disjoint_left]; intro k; rcases k with k | (k | k) <;> simp [R1, R2, bL]

theorem dR13 : Disjoint (R1 X Y Z) (R3 X Y Z) := by
  rw [Finset.disjoint_left]; intro k; rcases k with k | (k | k) <;> simp [R1, R3, bL, bR]

theorem dR23 : Disjoint (R2 X Y Z) (R3 X Y Z) := by
  rw [Finset.disjoint_left]; intro k; rcases k with k | (k | k) <;> simp [R2, R3, bL, bR]

/-- The leg bijection along the top of the reverse hexagon. -/
def fRev : Leaves (tensor X (tensor Y Z)) ≃ Leaves (tensor (tensor Z X) Y) :=
  (((assocLegs X Y Z).symm.trans (swapLegs (tensor X Y) Z))).trans (assocLegs Z X Y).symm

/-- `X ⊗ (Y ⊗ Z) ≃ X ⊗ (Z ⊗ Y) ≃ (X ⊗ Z) ⊗ Y`. -/
def gRev : Leaves (tensor X (tensor Y Z)) ≃ Leaves (tensor (tensor X Z) Y) :=
  (Equiv.sumCongr (Equiv.refl _) (swapLegs Y Z)).trans (assocLegs X Z Y).symm

theorem rv1X : (blkX X Y Z).map (assocLegs X Y Z).toEmbedding = R1 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkX, R1, bL, assocLegs]

theorem rv1Y : (blkY X Y Z).map (assocLegs X Y Z).toEmbedding = R2 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkY, R2, bL, assocLegs]

theorem rv1Z : (blkZ X Y Z).map (assocLegs X Y Z).toEmbedding = R3 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkZ, R3, bR, assocLegs]

theorem rv2L : (bL (tensor X Y) Z).map (assocLegs X Y Z).toEmbedding = R1 X Y Z ∪ R2 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [R1, R2, bL, assocLegs]

theorem rv2R : (bR (tensor X Y) Z).map (assocLegs X Y Z).toEmbedding = R3 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [R3, bR, assocLegs]

theorem rv3X : (blkX Z X Y).map (fRev X Y Z).symm.toEmbedding = R3 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkX, R3, bR, fRev, assocLegs, swapLegs]

theorem rv3Y : (blkY Z X Y).map (fRev X Y Z).symm.toEmbedding = R1 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkY, R1, bL, fRev, assocLegs, swapLegs]

theorem rv3Z : (blkZ Z X Y).map (fRev X Y Z).symm.toEmbedding = R2 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkZ, R2, bL, fRev, assocLegs, swapLegs]

theorem rv4X : (blkX X Z Y).map (gRev X Y Z).symm.toEmbedding = R1 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkX, R1, bL, gRev, assocLegs, swapLegs]

theorem rv4Y : (blkY X Z Y).map (gRev X Y Z).symm.toEmbedding = R3 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkY, R3, bR, gRev, assocLegs, swapLegs]

theorem rv4Z : (blkZ X Z Y).map (gRev X Y Z).symm.toEmbedding = R2 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [blkZ, R2, bL, gRev, assocLegs, swapLegs]

theorem rv5L : ((bL X Z).map (Function.Embedding.inl :
    Leaves (tensor X Z) ↪ Leaves (tensor X Z) ⊕ Leaves Y)).map
      (gRev X Y Z).symm.toEmbedding = R1 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [bL, R1, gRev, assocLegs, swapLegs]

theorem rv5R : ((bR X Z).map (Function.Embedding.inl :
    Leaves (tensor X Z) ↪ Leaves (tensor X Z) ⊕ Leaves Y)).map
      (gRev X Y Z).symm.toEmbedding = R3 X Y Z := by
  ext k; rcases k with k | (k | k) <;> simp [bR, R3, gRev, assocLegs, swapLegs]

theorem legs_hexagon_rev : fRev X Y Z =
    (gRev X Y Z).trans (Equiv.sumCongr (swapLegs X Z) (Equiv.refl _)) := by
  ext k; rcases k with k | (k | k) <;> rfl

end Reverse

end QOU.KZ.Drinfeld

end
