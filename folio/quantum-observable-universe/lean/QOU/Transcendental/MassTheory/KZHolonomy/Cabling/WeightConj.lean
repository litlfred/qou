import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsOnContent
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsIsKZJimbo
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzBraidRepOfMem

/-!
# An intertwiner that preserves weights

`kz_conj_jimboN_complex_σ` gives an invertible `V` that carries the KZ monodromy on `(ℂ^d)^{⊗(k+1)}` to Jimbo's
representation. Here `V` is chosen to commute with the weights: a word has the content `i ↦ #{x : a(x) = i}`, and `V`
preserves the span of the words of each content (`exists_weight_isKZJimbo`). Hence conjugation by `V` carries an
idempotent to one with an image of the same weight multiplicities.

*Proof.* Both representations preserve the content, and at `κ = 0` they agree. So `conj_of_isPreconnected_hecke`
applies to the span of the words of each content separately. ∎

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `exists_weight_isKZJimbo`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.JMProjector
open Complex Set

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m : ℕ}

/-- **An intertwiner of the KZ monodromy and Jimbo's representation that preserves weights.** -/
theorem exists_weight_isKZJimbo {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (c : ℂ) (d m : ℕ) :
    ∃ V : (MatN d m)ˣ, IsKZJimbo c κ V ∧ (V : MatN d m) ∈ contentAlg ℂ d m := by
  have hk : ∀ (x : ℂ) (β : BraidGroup m), ((kzBraidRep permRepN x c β : (MatN d m)ˣ) : MatN d m) ∈ contentAlg ℂ d m :=
    fun x => kzBraidRepOf_mem (contentAlg ℂ d m)
      (Submodule.closed_of_finiteDimensional (Subalgebra.toSubmodule (contentAlg ℂ d m)))
      (fun _ _ => sub_mem (perm_mem_contentAlg _) (Subalgebra.algebraMap_mem _ _)) perm_mem_contentAlg
      (kzResidue_fourT _ c) (General.permResid_equivariant _ c) x
  choose U hU using fun μ => exists_onContent hκ c d m μ hk
  let W : (Module.End ℂ (Tensor ℂ d (m + 1)))ˣ :=
    ⟨glue fun μ => U μ, glue fun μ => ((U μ)⁻¹ : (Module.End ℂ (WSpace ℂ d m μ))ˣ),
      LinearMap.ext fun φ => ext_wres fun μ => by
        rw [Module.End.mul_apply, wres_glue, wres_glue, ← Module.End.mul_apply, Units.mul_inv]; rfl,
      LinearMap.ext fun φ => ext_wres fun μ => by
        rw [Module.End.mul_apply, wres_glue, wres_glue, ← Module.End.mul_apply, Units.inv_mul]; rfl⟩
  let E := endOf ℂ d (m + 1)
  let V : (MatN d m)ˣ := Units.map E.symm.toAlgHom.toMonoidHom W
  have hV : E (V : MatN d m) = glue fun μ => U μ := E.apply_symm_apply _
  refine ⟨V, isKZJimbo_iff.2 fun j => E.injective (LinearMap.ext fun φ => ext_wres fun μ => ?_), fun a b hab => ?_⟩
  · rw [map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, hV, wres_glue]
    rw [map_smul, LinearMap.smul_apply, map_smul]
    have h1 : onContent μ ⟨_, hk κ (σ j)⟩ (wres μ φ) =
        wres μ (endOf ℂ d (m + 1) ((kzBraidRep permRepN κ c (σ j) : (MatN d m)ˣ) : MatN d m) φ) := onContent_wres μ _ φ
    rw [← h1]
    refine Eq.trans ?_ (onContent_wres μ ⟨_, strandBraid_mem_contentAlg (qC κ) (qC κ)⁻¹ j⟩ _)
    rw [wres_glue]
    exact LinearMap.congr_fun (hU μ j) _
  · rw [SiteEmbedding.coeff_eq (V : MatN d m)]
    change E (V : MatN d m) _ a = 0
    rw [hV]
    change (U (content a) : Module.End ℂ (WSpace ℂ d m (content a))) (wres (content a) (Pi.single b 1)) ⟨a, rfl⟩ = 0
    have : wres (content a) (Pi.single b (1 : ℂ) : Tensor ℂ d (m + 1)) = 0 := funext fun c =>
      Pi.single_eq_of_ne (fun e => hab (by rw [← e]; exact c.2.symm)) _
    rw [this, map_zero]; rfl

end KZHolonomy.Cabling
