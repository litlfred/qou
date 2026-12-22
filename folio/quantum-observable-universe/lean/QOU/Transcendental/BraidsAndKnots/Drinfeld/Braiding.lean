import QOU.Transcendental.BraidsAndKnots.Drinfeld.Monoidal
import QOU.BraidsAndKnots.Drinfeld.LegCombinatorics

/-!
# The braiding of `D_ℏ`: definition, inverse, equivariance, naturality

Stage S3 of bean `qou-zoyv`. `β_{X,Y} = reidx(swap) · exp(iπℏ t^{sl}_{X,Y})`, using the `sl₂`
block Casimir. The `𝔤𝔩₂` residue would differ by the scalar `½|X||Y|`, which depends on the
objects and would break naturality for maps between tensor powers of different lengths.

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S3)
This file is split into a chain under `Braiding/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import `QOU.Transcendental.BraidsAndKnots.Drinfeld.Braiding.ΒmatNatural` for the whole file.

Archimedean step: T2 expi_add
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory MonoidalCategory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues
  QOU.KZ.KZPentagon Obj

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- `exp(iπ M)`. -/
def expi {L : Type*} [Fintype L] [DecidableEq L] (M : EndL L) : EndL L :=
  NormedSpace.exp ℂ (((Real.pi : ℂ) * Complex.I) • M)

theorem expi_add {L : Type*} [Fintype L] [DecidableEq L] {M N : EndL L} (h : Commute M N) :
    expi (M + N) = expi M * expi N := by
  unfold expi; rw [smul_add]
  exact NormedSpace.exp_add_of_commute ((h.smul_left _).smul_right _)

variable (c : ℂ)

/-- The braiding matrix. -/
def βmat (X Y : Obj) : Matrix (Idx (tensor Y X)) (Idx (tensor X Y)) ℂ :=
  reidx (swapLegs X Y) * expi (c • tsl (bL X Y) (bR X Y))

/-- The inverse braiding matrix. -/
def βinv (X Y : Obj) : Matrix (Idx (tensor X Y)) (Idx (tensor Y X)) ℂ :=
  expi (-(c • tsl (bL X Y) (bR X Y))) * reidx (swapLegs X Y).symm

end QOU.KZ.Drinfeld
