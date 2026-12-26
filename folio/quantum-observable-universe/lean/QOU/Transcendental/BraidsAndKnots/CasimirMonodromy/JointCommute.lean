import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteLifts
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorFormalDet
import HeckeTemperleyLieb.BraidGenerators

/-!
# What commutes with the generators commutes with both monodromies

* **`commute_jointCoeff`**: an operator that commutes with the exchanges of neighbouring factors, with the Tits lifts and with the residues of the Casimir connection commutes
  with every coefficient of the monodromy of the strands and of the monodromy of the Casimir connection.

*Proof.* The exchanges of neighbours generate the symmetric group, so the operator commutes with the residues of the KZ equation. The coefficients of a monodromy are limits of
polynomials in the residues, times the Tits lift (`BraidedResidues.commute_coeff`, `coeff_of_commute`). ∎

Archimedean step: T3 `commute_jointCoeff`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open GenericSolution PowerSeries

variable {k n : ℕ}

/-- The exchanges of neighbours, the Tits lifts and the residues. -/
noncomputable def jointGens (k n : ℕ) : Fin n ⊕ (Fin k ⊕ Fin k) → Module.End ℂ ((Fin (n + 1) → Fin (k + 1)) → ℂ) :=
  Sum.elim (fun j => permHom ℂ (k + 1) (n + 1) (adjSwap j)) (liftsAndResidues (vecX ℂ k (n + 1)))

theorem commute_jointCoeff {c : Module.End ℂ ((Fin (n + 1) → Fin (k + 1)) → ℂ)} (hc : ∀ i, Commute c (jointGens k n i)) (j : Fin n ⊕ Fin k) (l : ℕ) :
    Commute c (jointCoeff k n j l) := by
  rcases j with j | j
  · have hp : ∀ π, Commute c (permHom ℂ (k + 1) (n + 1) π) :=
      adjacent_induction (by rw [map_one]; exact Commute.one_right c) (fun π τ h1 h2 => by rw [map_mul]; exact h1.mul_right h2) fun j => hc (Sum.inl j)
    exact (BraidedResidues.commute_coeff (strandResidues ℂ (k + 1) n) j (hp _) (fun a b _ => (hp _).sub_right (Algebra.commute_algebraMap_right _ _)) l).smul_right _
  · exact (coeff_of_commute (vecX_relations (A := ℂ) (r := k) (n := n + 1)) (fun i => hc (Sum.inr i)) j l).smul_right _

end KZHolonomy
