import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TensorJoint
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.WeightConj

/-!
# One operator for the strands and for the quantum Weyl group

Let `V = ℂ^{k+1}` and `q = e^{2πih}` not a root of unity. Two braid groups act on `V^{⊗(n+1)}` by monodromy:

* `B_{n+1}`, by the KZ equation `dΦ = h Σ_{a ≠ b} P_{ab} dz_a / (z_a − z_b) Φ`, with `P_{ab}` the exchange of the factors `a` and `b`;
* `B_{k+1}`, by the Casimir connection of `𝔰𝔩_{k+1}` with the coupling `h`.

**`tensor_monodromy`**: one operator `U` on `V^{⊗(n+1)}` carries the first monodromy to Jimbo's braidings `Ř_{j,j+1}`, and the second to Lusztig's operators of
`U_q(𝔰𝔩_{k+1})`.

*Proof.* By `exists_weight_isKZJimbo` an operator `Θ` carries the KZ monodromy to Jimbo's braidings and keeps the content of the words. Jimbo's braidings commute
with `U_q(𝔰𝔩_{k+1})`. So `tensor_joint` applies. ∎

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Theorem 7.1.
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
  obtain ⟨U, hU1, hU2⟩ := tensor_joint hh (tensUp k (qU h) (n + 1)) hN (rhoGL (qC h) (qC h)⁻¹ hqi n) (rhoGL_commute_tensUp_E (qU h) hqi)
    (rhoGL_commute_tensUp_F (qU h) hqi) (rhoGL_commute_tensUp_P (qU h) hqi) Θ (fun j v => by
      rw [hΘ, hΘ, ← Module.End.mul_apply (E V), ← map_mul, hV j, shiftC, mul_zero, Complex.exp_zero, inv_one, one_smul, map_mul]
      exact (congrArg (fun X : Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) => X (E V v)) (rhoGL_σ (qC h) (qC h)⁻¹ hqi n j)).symm)
    fun μ v => by
      rw [mem_weightSpace_vecX (qU h), ← Θ.injective.eq_iff, hΘ, hΘ, ← Module.End.mul_apply, (commute_tensUp_P (qU h) μ hVc).eq, Module.End.mul_apply]
  exact ⟨U, fun j v => (hU1 j v).trans (congrArg (fun X : Module.End ℂ (Tensor ℂ (k + 1) (n + 1)) => X (U v)) (rhoGL_σ (qC h) (qC h)⁻¹ hqi n j)), hU2⟩

end KZHolonomy
