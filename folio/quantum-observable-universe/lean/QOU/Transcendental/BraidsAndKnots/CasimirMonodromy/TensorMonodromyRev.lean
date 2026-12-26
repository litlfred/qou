import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorJoint
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.WeightConj
import BraidKnotOctonion.TensorColourReversal

/-!
# One operator for the strands and for the quantum Weyl group, with the opposite order of the colours

* **`tensor_monodromy_rev`**: the statement of `tensor_monodromy` for the braidings with the opposite order of the colours, and for the action `tensRev` of
  `U_q(𝔰𝔩_{k+1})` that commutes with them.

*Proof.* Let `Θ` carry the KZ monodromy to Jimbo's braidings and keep the content of the words, as in `tensor_monodromy`, and let `r` exchange the colours `u` and
`k − u`. The KZ monodromy commutes with `r` (`kz_commute`). So `r Θ r` carries it to the opposite braidings, and it also keeps the content. Then `tensor_joint`
applies. ∎

Archimedean step: T3 `tensor_monodromy_rev`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws
open QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.Mass.KohnoAssembly KZHolonomy.Cabling QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SymPowerModel
open QOU.IwahoriHecke.TensorEmbedGL

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {k n : ℕ}

theorem tensor_monodromy_rev {h : ℂ} (hh : ∀ r : ℕ, 0 < r → Complex.exp (2 * Real.pi * Complex.I * h) ^ r ≠ 1) {N : ℕ}
    (hN : ∀ j, (tensRev (A := ℂ) k (qU h) (n + 1)).E j ^ N = 0) :
    ∃ U : Tensor ℂ (k + 1) (n + 1) ≃ₗ[ℂ] Tensor ℂ (k + 1) (n + 1),
      (∀ (j : Fin n) v, U (endOf ℂ (k + 1) (n + 1) (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) v) =
        revL ℂ k (n + 1) (braidEnd (qC h) (qC h)⁻¹ j (revL ℂ k (n + 1) (U v)))) ∧
      ∀ (j : Fin k) v, U ((casimirRep (vecX_relations (A := ℂ) (r := k) (n := n + 1)) (h / 2) (σ j) : Module.End ℂ (Tensor ℂ (k + 1) (n + 1))) v) =
        (tensRev k (qU h) (n + 1)).lusztigT N j (U v) := by
  have hq : GenericParameter.NotRootOfUnity (qC h) := fun r hr e => hh r hr (by rw [← e, qC]; congr 2; ring)
  have hqi : ((qU h : ℂˣ) : ℂ) * (((qU h)⁻¹ : ℂˣ) : ℂ) = 1 := (qU h).mul_inv
  obtain ⟨V, hV, hVc⟩ := exists_weight_isKZJimbo hq 0 (k + 1) n
  let E := endOf ℂ (k + 1) (n + 1)
  let r := revL ℂ k (n + 1)
  have hr : ∀ v, r (r v) = v := r.symm_apply_apply
  let Θ : Tensor ℂ (k + 1) (n + 1) ≃ₗ[ℂ] Tensor ℂ (k + 1) (n + 1) := LinearMap.GeneralLinearGroup.generalLinearEquiv ℂ _ (Units.map E.toAlgHom.toMonoidHom V)
  have hΘ : ∀ v, Θ v = E V v := fun _ => rfl
  have hσ : ∀ j w, rhoRev (r := k) (qU h) hqi (Hecke.σ ℂ (qC h) (qC h)⁻¹ n j) w = r (braidEnd (qC h) (qC h)⁻¹ j (r w)) := fun j w =>
    congrArg (fun X : Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) => r (X (r w))) (rhoGL_σ (qC h) (qC h)⁻¹ hqi n j)
  have hP : ∀ μ v, (tensUp k (qU h) (n + 1)).P μ (r v) = r ((tensUp k (qU h) (n + 1)).P (-(μ ∘ Fin.revPerm.symm)) v) := fun μ v => by
    rw [← tensRev_P]
    change r ((tens k (qU h) (n + 1)).P (μ ∘ Fin.revPerm.symm) (r (r v))) = r ((tens k (qU h) (n + 1)).P (-(-(μ ∘ Fin.revPerm.symm))) v)
    rw [hr, neg_neg]
  have hPΘ : ∀ μ v, (tensUp k (qU h) (n + 1)).P μ (Θ v) = Θ ((tensUp k (qU h) (n + 1)).P μ v) := fun μ v =>
    (LinearMap.congr_fun (commute_tensUp_P (qU h) μ hVc).eq v).symm
  obtain ⟨U, hU1, hU2⟩ := tensor_joint hh (tensRev k (qU h) (n + 1)) hN (rhoRev (qU h) hqi) (rhoRev_commute_E (qU h) hqi)
    (rhoRev_commute_F (qU h) hqi) (rhoRev_commute_P (qU h) hqi) ((r.trans Θ).trans r) (fun j v => by
      have hc : r (E (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) v) = E (kzBraidRep permRepN h 0 (σ j) : (MatN (k + 1) n)ˣ) (r v) :=
        (LinearMap.congr_fun (kz_commute h (X := (r : Module.End ℂ (Tensor ℂ (k + 1) (n + 1)))) (fun π => (revL_permE π).symm) j).eq v).symm
      refine Eq.trans ?_ (hσ j (r (Θ (r v)))).symm
      change r (Θ (r (E _ v))) = _
      rw [hr, hc, hΘ, hΘ, ← Module.End.mul_apply (E V), ← map_mul, hV j, shiftC, mul_zero, Complex.exp_zero, inv_one, one_smul, map_mul]
      rfl)
    fun μ v => by
      have hν : -((-(μ ∘ Fin.revPerm.symm)) ∘ Fin.revPerm.symm) = μ := funext fun i => by simp
      simp only [LinearEquiv.trans_apply]
      rw [mem_weightSpace_vecX (qU h), tensRev_P, hP, hPΘ, r.injective.eq_iff, Θ.injective.eq_iff, hP, hν, r.injective.eq_iff]
  exact ⟨U, fun j v => (hU1 j v).trans (hσ j _), hU2⟩

end KZHolonomy
