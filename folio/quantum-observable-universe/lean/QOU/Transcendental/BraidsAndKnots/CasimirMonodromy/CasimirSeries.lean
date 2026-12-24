import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteLifts
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CommuteFormal
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorFormalDet
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirQuantumWeyl
import BraidKnotOctonion.StrandResidues
import BraidKnotOctonion.TensorWeightPair
import HeckeTemperleyLieb.BraidGenerators
import MathlibExt.ExpandHom

/-!
# The formal monodromy of the colours commutes with that of the strands

`casimirSeries` is the action of `B_{m+1}` on `V⟦h⟧` by the formal monodromy of the Casimir connection of a module `V = ℂ^ι` of `𝔤𝔩_{m+1}`.

* **`strand_commute_casimir`**: on `(ℂ^{k+1})^{⊗(n+1)}⟦h⟧` it commutes with the formal monodromy of the strands.

*Proof.* The coefficients of the first commute with the permutations of the factors, because they come from the diagonal action of `𝔤𝔩_{k+1}`. The residues of the second are
permutations of the factors. So all coefficients of the two series commute, for the generators and hence for all braids. ∎

Archimedean step: T3 `strand_commute_casimir`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.MatrixFock
open GenericSolution PowerSeries

/-- The action of `B_{m+1}` on `V⟦h⟧` by the formal monodromy of the Casimir connection. -/
noncomputable def casimirSeries {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ℕ} {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)} (hx : GLRelations x) :
    BraidGroup m →* (Module.End ℂ⟦X⟧ (ι → ℂ⟦X⟧))ˣ :=
  (Units.map expandHom).comp (casimirFormal hx)

theorem strand_commute_casimir (k n : ℕ) (j : Fin n) (g : BraidGroup k) :
    Commute (expand (jointCoeff k n (Sum.inl j))) (casimirSeries (vecX_relations (A := ℂ) (r := k) (n := n + 1)) g).val := by
  refine commute_of_generators _ (fun i => ?_) g
  have h : ∀ a b, Commute (scaledCoeff (strandResidues ℂ (k + 1) n) 2 j a) (casimirCoeff (vecX_relations (A := ℂ) (r := k) (n := n + 1)) i b) := fun a b => by
    have hp : ∀ π, Commute (casimirCoeff (vecX_relations (A := ℂ) (r := k) (n := n + 1)) i b) (permHom ℂ (k + 1) (n + 1) π) := fun π =>
      (coeff_of_commute _ (commute_gens fun a b => by rw [permHom_apply]; exact permE_commute_tot π b a) i b).symm
    exact ((BraidedResidues.commute_coeff (strandResidues ℂ (k + 1) n) j (hp _) (fun a b _ => (hp _).sub_right (Algebra.commute_algebraMap_right _ _)) a).smul_right _).symm
  exact expand_commute h

end KZHolonomy
