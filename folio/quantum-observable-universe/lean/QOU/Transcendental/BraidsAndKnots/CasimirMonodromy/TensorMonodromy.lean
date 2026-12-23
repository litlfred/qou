import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.JointMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.WeightConj
import BraidKnotOctonion.HeckeMatrixUnits
import BraidKnotOctonion.TensorWeightPair

/-!
# One operator for the strands and for the quantum Weyl group

Let `V = ℂ^{k+1}` and `q = e^{2πih}` not a root of unity. Two braid groups act on `V^{⊗(n+1)}` by monodromy:

* `B_{n+1}`, by the KZ equation `dΦ = h Σ_{a ≠ b} P_{ab} dz_a / (z_a − z_b) Φ`, with `P_{ab}` the exchange of the factors `a` and `b`;
* `B_{k+1}`, by the Casimir connection of `𝔰𝔩_{k+1}` with the coupling `h`.

**`tensor_monodromy`**: one operator `U` on `V^{⊗(n+1)}` carries the first monodromy to Jimbo's braidings `Ř_{j,j+1}`, and the second to Lusztig's operators of
`U_q(𝔰𝔩_{k+1})`.

*Proof.* By `exists_weight_isKZJimbo` an operator `Θ` carries the KZ monodromy to Jimbo's braidings and keeps the content of the words. So the Hecke algebra
`H_{n+1}(q)` acts on `V^{⊗(n+1)}` through both, it commutes with `𝔤𝔩_{k+1}` in the first action and with `U_q(𝔰𝔩_{k+1})` in the second, and `Θ` keeps the weights.
The Hecke algebra has matrix units (`heckeUnits`), so `joint_monodromy` applies. ∎

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.
-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987).

Archimedean step: T3 `tensor_monodromy`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open QOU.IwahoriHecke.TensorEmbedGL

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {k n : ℕ}

theorem tensor_monodromy {h : ℂ} (hh : ∀ r : ℕ, 0 < r → Complex.exp (2 * Real.pi * Complex.I * h) ^ r ≠ 1) {N : ℕ}
    (hN : ∀ j, (tensUp (A := ℂ) k (qU h) (n + 1)).E j ^ N = 0) :
    ∃ U : Tensor ℂ (k + 1) (n + 1) ≃ₗ[ℂ] Tensor ℂ (k + 1) (n + 1),
      (∀ (j : Fin n) v, U (endOf ℂ (k + 1) (n + 1) (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) v) =
        braidEnd (qC h) (qC h)⁻¹ j (U v)) ∧
      ∀ (j : Fin k) v, U ((casimirRep (vecX_relations (A := ℂ) (r := k) (n := n + 1)) (h / 2) (σ j) : Module.End ℂ (Tensor ℂ (k + 1) (n + 1))) v) =
        (tensUp k (qU h) (n + 1)).lusztigT N j (U v) := by
  have hq : GenericParameter.NotRootOfUnity (qC h) := fun r hr e => hh r hr (by rw [← e, qC]; congr 2; ring)
  have hqi : ((qU h : ℂˣ) : ℂ) * (((qU h)⁻¹ : ℂˣ) : ℂ) = 1 := (qU h).mul_inv
  obtain ⟨V, hV, hVc⟩ := exists_weight_isKZJimbo hq 0 (k + 1) n
  let E := endOf ℂ (k + 1) (n + 1)
  let Θ : Tensor ℂ (k + 1) (n + 1) ≃ₗ[ℂ] Tensor ℂ (k + 1) (n + 1) := LinearMap.GeneralLinearGroup.generalLinearEquiv ℂ _ (Units.map E.toAlgHom.toMonoidHom V)
  have hΘ : ∀ v, Θ v = E V v := fun _ => rfl
  let b : Hecke ℂ (qC h) (qC h)⁻¹ n →ₐ[ℂ] Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) := rhoGL (qC h) (qC h)⁻¹ hqi n
  let a : Hecke ℂ (qC h) (qC h)⁻¹ n →ₐ[ℂ] Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) := ((Θ.symm.algConj ℂ).toAlgHom).comp b
  have hab : ∀ t v, Θ (a t v) = b t (Θ v) := fun t v => Θ.apply_symm_apply _
  have hσ : ∀ j v, a (Hecke.σ ℂ (qC h) (qC h)⁻¹ n j) v = E (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) v := fun j v => Θ.injective (by
    rw [hab, hΘ, hΘ, ← Module.End.mul_apply (E V), ← map_mul, hV j, shiftC, mul_zero, Complex.exp_zero, inv_one, one_smul, map_mul]
    exact congrArg (fun X : Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) => X (E V v)) (rhoGL_σ (qC h) (qC h)⁻¹ hqi n j))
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
  obtain ⟨U, hU1, hU2⟩ := joint_monodromy (vecX_relations (A := ℂ) (r := k) (n := n + 1)) hh (tensUp k (qU h) (n + 1)) hN
    (AnyChar.heckeUnits (qC h) (qC_ne_zero h) hq n) (fun l => (inferInstance : Nonempty (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape l))).some) a b ha
    (fun t i => rhoGL_commute_tensUp_E (qU h) hqi t i) (fun t i => rhoGL_commute_tensUp_F (qU h) hqi t i) (fun t μ => rhoGL_commute_tensUp_P (qU h) hqi t μ)
    Θ hab fun μ v => by
      rw [mem_weightSpace_vecX (qU h), ← Θ.injective.eq_iff, hΘ, hΘ, ← Module.End.mul_apply, (commute_tensUp_P (qU h) μ hVc).eq, Module.End.mul_apply]
  refine ⟨U, fun j v => ?_, hU2⟩
  rw [← hσ, hU1]
  exact congrArg (fun X : Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) => X (U v)) (rhoGL_σ (qC h) (qC h)⁻¹ hqi n j)

end KZHolonomy
