import QOU.Transcendental.BraidsAndKnots.Drinfeld.Hexagon.HexagonRevMat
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
This file is split into a chain under `Twist/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import `QOU.Transcendental.BraidsAndKnots.Drinfeld.Twist.ΘmatTensor` for the whole file.

Archimedean step: T2 equivariant_θmat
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

theorem univ_tensor (X Y : Obj) : (univ : Finset (Leaves (tensor X Y))) = bL X Y ∪ bR X Y := by
  ext k; rcases k with k | k <;> simp [bL, bR]

end TwistMat

end QOU.KZ.Drinfeld
