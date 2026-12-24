import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMem
import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import BraidKnotOctonion.TensorWeightPair

/-!
# The monodromy of the KZ equation commutes with what commutes with the exchanges

* **`kz_commute`**: an operator on `V^{⊗(n+1)}` that commutes with every permutation of the factors commutes with the monodromy of the KZ equation.

*Proof.* The residues and the permutations lie in the commutant of the operator. The commutant is a closed subalgebra, so it contains the monodromy. ∎

Archimedean step: T3 `kz_commute`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open QOU.IwahoriHecke.TensorEmbedGL

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {k n : ℕ}

theorem kz_commute (h : ℂ) {X : Module.End ℂ (Tensor ℂ (k + 1) (n + 1))} (hX : ∀ π, Commute (permE ℂ (k + 1) π) X) (j : Fin n) :
    Commute (endOf ℂ (k + 1) (n + 1) (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ)) X := by
  let S : Subalgebra ℂ (MatN (k + 1) n) := (Subalgebra.centralizer ℂ {X}).comap (endOf ℂ (k + 1) (n + 1)).toAlgHom
  have hperm : ∀ π, (permRepN π : MatN (k + 1) n) ∈ S := fun π => (Subalgebra.mem_centralizer_iff ℂ).2 fun g hg => by
    rw [Set.mem_singleton_iff.1 hg]
    exact ((congrArg (· * _) (endOf_perm π)).trans ((hX π).eq.trans (congrArg (_ * ·) (endOf_perm π).symm))).symm
  exact ((Subalgebra.mem_centralizer_iff ℂ).1 (kzBraidRepOf_mem S (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule S))
    (fun _ _ => sub_mem (hperm _) (Subalgebra.algebraMap_mem _ _)) hperm (kzResidue_fourT _ 0) (General.permResid_equivariant _ 0) h (σ j)) _ rfl).symm

end KZHolonomy
