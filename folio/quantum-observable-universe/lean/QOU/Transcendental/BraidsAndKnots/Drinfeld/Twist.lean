import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Braided
import MathlibExt.Ribbon
import QOU.BraidsAndKnots.Drinfeld.TwistAlgebra

/-!
# The twist of `D_ℏ`: `θ_X = exp(iπℏ Ω_X)`, `Ω_X` the `sl₂` Casimir

Stage S5 of bean `qou-zoyv`. `Ω_X = tsl(X, X)` is the Casimir of the diagonal `sl₂`-action on
`V^{⊗X}`. It commutes with every equivariant map (naturality), and
`Ω_{X ⊗ Y} = Ω_X + Ω_Y + 2 t^{sl}_{X,Y}` with commuting summands, while
`β_{Y,X} β_{X,Y} = exp(2πiℏ t^{sl}_{X,Y})`; together these are the balancing axiom.
The leaf, block and Casimir algebra lives in `QOU.BraidsAndKnots.Drinfeld.TwistAlgebra`.

Archimedean step: T2 θmat_tensor (the twist exponential, via the KZ holonomy behind `βmat`).

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S5)
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

section TwistMat

variable (c : ℂ)

/-- The twist matrix `θ_X = exp(iπℏ Ω_X)`. -/
def θmat (X : Obj) : EndL (Leaves X) := expi (c • tsl (univ : Finset (Leaves X)) univ)

/-- Its inverse. -/
def θinv (X : Obj) : EndL (Leaves X) :=
  expi (L := Leaves X) (-(c • tsl (univ : Finset (Leaves X)) univ))

theorem equivariant_θmat (X : Obj) : Equivariant (θmat c X) := by
  intro a ha
  rw [ρ_eq_diag, θmat]
  exact (commute_expi ((tsl_univ_comm_diag a ha).symm.smul_right c)).eq

theorem equivariant_θinv (X : Obj) : Equivariant (θinv c X) := by
  intro a ha
  rw [ρ_eq_diag, θinv]
  exact (commute_expi ((tsl_univ_comm_diag (L := Leaves X) a ha).symm.smul_right c).neg_right).eq

theorem θmat_natural {X Y : Obj} (f : X ⟶ Y) : f.1 * θmat c X = θmat c Y * f.1 := by
  have ht : f.1 * tsl (univ : Finset (Leaves X)) univ = tsl (univ : Finset (Leaves Y)) univ * f.1 :=
    intertwine_tsl _ (fun a ha => by rw [blk_univ, blk_univ, ← ρ_eq_diag, ← ρ_eq_diag, f.2 a ha])
      (fun a ha => by rw [blk_univ, blk_univ, ← ρ_eq_diag, ← ρ_eq_diag, f.2 a ha])
  unfold θmat expi
  apply KZIntertwine.exp_intertwine
  rw [Matrix.mul_smul, Matrix.mul_smul, ht, Matrix.smul_mul, Matrix.smul_mul]

theorem θmat_unit : θmat c unit = 1 := by
  have : (univ : Finset (Leaves unit)) = ∅ := Finset.univ_eq_empty
  have h0 : tsl (∅ : Finset (Leaves unit)) ∅ = 0 := by simp [tsl, blk]
  rw [θmat, this, h0, smul_zero]
  simp [expi]

theorem univ_tensor (X Y : Obj) : (univ : Finset (Leaves (tensor X Y))) = bL X Y ∪ bR X Y := by
  ext k; rcases k with k | k <;> simp [bL, bR]

theorem βmat_βmat (X Y : Obj) :
    βmat c Y X * βmat c X Y = expi (c • tsl (bL X Y) (bR X Y)) * expi (c • tsl (bL X Y) (bR X Y)) := by
  have hL : (bL Y X).map (swapLegs X Y).symm.toEmbedding = bR X Y := by
    ext k; rcases k with k | k <;> simp [bL, bR, swapLegs]
  have hR : (bR Y X).map (swapLegs X Y).symm.toEmbedding = bL X Y := by
    ext k; rcases k with k | k <;> simp [bL, bR, swapLegs]
  rw [βmat, βmat, Matrix.mul_assoc, ← Matrix.mul_assoc (expi _) (reidx _), expi_tsl_mul_reidx, hL,
    hR, tsl_comm (disj_bLR X Y).symm, ← Matrix.mul_assoc, ← Matrix.mul_assoc, reidx_mul,
    show swapLegs Y X = (swapLegs X Y).symm from (Equiv.sumComm_symm _ _).symm,
    Equiv.self_trans_symm, reidx_refl, Matrix.one_mul]

theorem expi_three {L : Type*} [Fintype L] [DecidableEq L] (A B C : EndL L) (cAB : Commute A B)
    (cAC : Commute A C) (cBC : Commute B C) :
    expi (A + B + (C + C)) = expi A * expi B * (expi C * expi C) := by
  rw [expi_add ((cAC.add_right cAC).add_left (cBC.add_right cBC)), expi_add cAB,
    expi_add (Commute.refl C)]

theorem θmat_tensor (X Y : Obj) :
    θmat c (tensor X Y) = kron (θmat c X) (θmat c Y) * βmat c Y X * βmat c X Y := by
  have d := disj_bLR X Y
  have hk : kron (θmat c X) (θmat c Y) =
      expi (c • tsl (bL X Y) (bL X Y)) * expi (c • tsl (bR X Y) (bR X Y)) := by
    rw [← Matrix.mul_one (θmat c X), ← Matrix.one_mul (θmat c Y), ← kron_mul, θmat, θmat,
      kron_expi_one, one_kron_expi, kron_smul_left, kron_smul_right, kron_tsl_one, one_kron_tsl]
    rfl
  rw [Matrix.mul_assoc, βmat_βmat, hk, θmat, univ_tensor, tsl_union_self d, smul_add, smul_add, smul_add]
  exact expi_three _ _ _ ((tsl_self_comm_self d).smul_left c |>.smul_right c)
    ((tsl_self_comm_tsl d).smul_left c |>.smul_right c)
    ((tsl_self_comm_tsl' d).smul_left c |>.smul_right c)

end TwistMat

end QOU.KZ.Drinfeld
