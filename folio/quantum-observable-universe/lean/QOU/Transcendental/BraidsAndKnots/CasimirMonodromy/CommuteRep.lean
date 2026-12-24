import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteHalfTurn
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RepZero

/-!
# What commutes with the residues and the lifts commutes with the monodromy

So the monodromy preserves every grading that the residues and the lifts preserve.

Archimedean step: T3 `BraidedResidues.commute_monodromyRep` (from `commute_halfTurn`).
-/

set_option autoImplicit false

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  (D : BraidedResidues m A) (κ : ℂ)

theorem commute_monodromyRep {c : A} (hc : ∀ a b, Commute c (D.Ω a b))
    (hS : ∀ j, Commute c (D.S j : A)) (b : BraidGroup m) :
    Commute c (D.monodromyRep κ b : A) :=
  (D.cocycle κ).commute_rep hS (D.commute_halfTurn κ hc) b

end KZHolonomy.BraidedResidues
