import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CoeffIntertwine
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.Semisimple
import QOU.BraidsAndKnots.BraidedResiduesCommute

/-!
# What commutes with the Tits lifts and the residues commutes with the monodromy

`coeff_of_commute`: an operator that commutes with the Tits lifts `S_j` and the residues for the points `j`, `j+1` commutes with every coefficient of the formal
Casimir monodromy.

Archimedean step: T3 `coeff_of_commute`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem coeff_of_commute (hx : GLRelations x) {c : Module.End ℂ V} (h : ∀ i, Commute c (liftsAndResidues x i)) (j : Fin m) (n : ℕ) :
    Commute c (casimirCoeff hx j n) :=
  casimirCoeff_intertwine hx hx (L := c) j (h (Sum.inl j))
    (fun a b hab => (casimirBraided hx).commute_Ω (fun j => h (Sum.inl j)) (fun j => h (Sum.inr j)) a b hab) n

end KZHolonomy
