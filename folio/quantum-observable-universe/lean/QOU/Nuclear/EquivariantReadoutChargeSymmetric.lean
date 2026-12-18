import QOU.Nuclear.EdgeIsospinChannelSymmetry
import QOU.Nuclear.MirrorPlacementSymmetry

/-!
# Equivariant strong readouts are charge symmetric

Bridge between `QOU.Nuclear.EdgeIsospinChannelSymmetry` (a weight-space trace of a
`U_q(sl₂)`-equivariant operator depends on `m₂ = 2T_z` only through `|m₂|`) and the premise
`QOU.Nuclear.MirrorPlacement.StrongChargeSymmetric` (`T z n = T n z`).

A nucleus with `z` protons and `n` neutrons sits at `m₂ = n − z`. Any strong readout that is a
function of the mass number and of weight-space traces at that weight satisfies the premise.
So the premise holds for every readout of this form; what stays named is the block form
(Schur's lemma for the Jimbo representation, checked numerically in the edge-isospin probe),
and that the production placement evaluator is not of this form.

No measured value enters. Generic commutative ring.

-- Ref: [leitner2026] docs/audits/2026-12-03-edge-isospin-channels.md
-/

namespace QOU.Nuclear.EquivariantReadout

open QOU.Nuclear.EdgeIsospinChannelSymmetry QOU.Nuclear.MirrorPlacement

variable {R α : Type*} [CommRing R]

/-- A strong readout built from weight-space traces: mass number `z + n` and the numerator and
denominator traces at weight `m₂ = n − z`, combined by any `g`. -/
def equivariantReadout (g : ℕ → R → R → α) (tN tD : ℕ → R) (s : Finset ℕ) (z n : ℕ) : α :=
  g (z + n) (weightSpaceTrace tN s ((n : ℤ) - z)) (weightSpaceTrace tD s ((n : ℤ) - z))

/-- Every equivariant readout is charge symmetric. -/
instance equivariantReadout_strongChargeSymmetric (g : ℕ → R → R → α) (tN tD : ℕ → R)
    (s : Finset ℕ) : StrongChargeSymmetric (equivariantReadout g tN tD s) where
  symm z n := by
    unfold equivariantReadout
    have h : ((z : ℤ) - n) = -((n : ℤ) - z) := by ring
    rw [Nat.add_comm z n, h, weightSpaceTrace_mirror, weightSpaceTrace_mirror]

/-- Hence an equivariant readout that agrees with a placement evaluator `S` on the neutron-rich
side is the mirror rule `mirrorSym S` everywhere. -/
theorem equivariantReadout_eq_mirrorSym (g : ℕ → R → R → α) (tN tD : ℕ → R) (s : Finset ℕ)
    (S : ℕ → ℕ → α) (hagree : ∀ z n, z ≤ n → equivariantReadout g tN tD s z n = S z n)
    (z n : ℕ) : equivariantReadout g tN tD s z n = mirrorSym S z n :=
  eq_mirrorSym_of_symm_of_agree _ S hagree z n

end QOU.Nuclear.EquivariantReadout
