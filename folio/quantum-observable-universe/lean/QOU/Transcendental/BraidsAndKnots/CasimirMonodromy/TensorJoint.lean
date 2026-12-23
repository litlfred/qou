import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.JointMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMem
import BraidKnotOctonion.HeckeMatrixUnits
import BraidKnotOctonion.TensorWeightPair

/-!
# The monodromy of the strands and of the Casimir connection on tensor space

`V = ℂ^{k+1}` and `q = e^{2πih}` is not a root of unity. Let the Hecke algebra `H_{n+1}(q)` act on `V^{⊗(n+1)}` by `b`, and let `b` commute with an action `ρ` of
`U_q(𝔰𝔩_{k+1})`. Let `Θ` carry the KZ monodromy `σ_j` to `b(σ_j)`, and the weight spaces of `𝔤𝔩_{k+1}` to those of `ρ`.

**`tensor_joint`**: then one operator carries the KZ monodromy to `b` and the monodromy of the Casimir connection to Lusztig's operators of `ρ`.

*Proof.* The Hecke algebra also acts by `Θ⁻¹ b Θ`. There `σ_j` acts by the KZ monodromy, which commutes with `𝔤𝔩_{k+1}` because the residues are exchanges of
two factors. The Hecke algebra has matrix units (`heckeUnits`), so `joint_monodromy` applies. ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.

Archimedean step: T3 `tensor_joint`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open QOU.IwahoriHecke.TensorEmbedGL

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {k n : ℕ}

theorem tensor_joint {h : ℂ} (hh : ∀ r : ℕ, 0 < r → Complex.exp (2 * Real.pi * Complex.I * h) ^ r ≠ 1)
    (ρ : QWt (qU h) (cartanA k) (fun _ => 1) (Module.End ℂ (Tensor ℂ (k + 1) (n + 1)))) {N : ℕ} (hN : ∀ j, ρ.E j ^ N = 0)
    (b : Hecke ℂ (qC h) (qC h)⁻¹ n →ₐ[ℂ] Module.End ℂ (Tensor ℂ (k + 1) (n + 1))) (hbE : ∀ t i, Commute (b t) (ρ.E i)) (hbF : ∀ t i, Commute (b t) (ρ.F i))
    (hbP : ∀ t μ, Commute (b t) (ρ.P μ)) (Θ : Tensor ℂ (k + 1) (n + 1) ≃ₗ[ℂ] Tensor ℂ (k + 1) (n + 1))
    (hΘ : ∀ (j : Fin n) v, Θ (endOf ℂ (k + 1) (n + 1) (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) v) = b (Hecke.σ ℂ (qC h) (qC h)⁻¹ n j) (Θ v))
    (hw : ∀ μ v, v ∈ weightSpace (vecX ℂ k (n + 1)) μ ↔ ρ.P μ (Θ v) = Θ v) :
    ∃ U : Tensor ℂ (k + 1) (n + 1) ≃ₗ[ℂ] Tensor ℂ (k + 1) (n + 1),
      (∀ (j : Fin n) v, U (endOf ℂ (k + 1) (n + 1) (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) v) = b (Hecke.σ ℂ (qC h) (qC h)⁻¹ n j) (U v)) ∧
      ∀ (j : Fin k) v, U ((casimirRep (vecX_relations (A := ℂ) (r := k) (n := n + 1)) (h / 2) (σ j) : Module.End ℂ (Tensor ℂ (k + 1) (n + 1))) v) =
        ρ.lusztigT N j (U v) := by
  have hq : GenericParameter.NotRootOfUnity (qC h) := fun r hr e => hh r hr (by rw [← e, qC]; congr 2; ring)
  let E := endOf ℂ (k + 1) (n + 1)
  let a : Hecke ℂ (qC h) (qC h)⁻¹ n →ₐ[ℂ] Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) := ((Θ.symm.algConj ℂ).toAlgHom).comp b
  have hab : ∀ t v, Θ (a t v) = b t (Θ v) := fun t v => Θ.apply_symm_apply _
  have hσ : ∀ j v, a (Hecke.σ ℂ (qC h) (qC h)⁻¹ n j) v = E (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) v := fun j v => Θ.injective (by rw [hab, hΘ])
  have hKZ : ∀ (j : Fin n) (i i' : Fin (k + 1)), Commute (E (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ)) (vecX ℂ k (n + 1) i i') := fun j i i' => by
    let S : Subalgebra ℂ (MatN (k + 1) n) := (Subalgebra.centralizer ℂ {vecX ℂ k (n + 1) i i'}).comap E.toAlgHom
    have hperm : ∀ π, (permRepN π : MatN (k + 1) n) ∈ S := fun π => (Subalgebra.mem_centralizer_iff ℂ).2 fun g hg => by
      rw [Set.mem_singleton_iff.1 hg]
      exact ((congrArg (· * _) (endOf_perm π)).trans ((permE_commute_tot π i' i).eq.trans (congrArg (_ * ·) (endOf_perm π).symm))).symm
    exact ((Subalgebra.mem_centralizer_iff ℂ).1 (kzBraidRepOf_mem S (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule S))
      (fun _ _ => sub_mem (hperm _) (Subalgebra.algebraMap_mem _ _)) hperm (kzResidue_fourT _ 0) (General.permResid_equivariant _ 0) h (σ j)) _ rfl).symm
  have ha : ∀ t i i', Commute (a t) (vecX ℂ k (n + 1) i i') := fun t i i' => by
    have hle : Algebra.adjoin ℂ (Set.range (Hecke.σ ℂ (qC h) (qC h)⁻¹ n)) ≤ (Subalgebra.centralizer ℂ {vecX ℂ k (n + 1) i i'}).comap a := by
      refine Algebra.adjoin_le ?_
      rintro _ ⟨j, rfl⟩
      refine (Subalgebra.mem_centralizer_iff ℂ).2 fun g hg => ?_
      rw [Set.mem_singleton_iff.1 hg]
      have e : a (Hecke.σ ℂ (qC h) (qC h)⁻¹ n j) = E (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) := LinearMap.ext (hσ j)
      exact (congrArg (_ * ·) e).trans ((hKZ j i i').symm.eq.trans (congrArg (· * _) e.symm))
    have ht := hle (by rw [HeckeInclusion.adjoin_range_σ_eq_top]; exact Algebra.mem_top : t ∈ _)
    exact ((Subalgebra.mem_centralizer_iff ℂ).1 ht _ rfl).symm
  obtain ⟨U, hU1, hU2⟩ := joint_monodromy (vecX_relations (A := ℂ) (r := k) (n := n + 1)) hh ρ hN (AnyChar.heckeUnits (qC h) (qC_ne_zero h) hq n)
    (fun l => (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape l))).some) a b ha hbE hbF hbP Θ hab hw
  exact ⟨U, fun j v => by rw [← hσ, hU1], hU2⟩

end KZHolonomy
