import MathlibExt.AffineSimplicialEmbedding
import QOU.Transcendental.MathlibExt.SingularAffine

/-!
# The singular chains of a subspace

For an embedding `ι : Z → X`, a singular simplex of `X` factors through `ι` exactly when its image
lies in the image of `ι` (`mem_range_comp_iff`). So the singular chain complex of `Z` is the
complex of singular chains of `X` on any sieve whose simplices are those with image in `ι(Z)`
(`subspaceIso`). This is the one topological input; the rest is
`MathlibExt.AffineSimplicialEmbedding`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularSubspace

open Set CategoryTheory MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.AffineSimplicialEmbedding

universe u

variable {Z X : Type u} [TopologicalSpace Z] [TopologicalSpace X]

/-- Composition with a continuous map, on singular simplices. -/
def compHom (ι : C(Z, X)) : Hom (singular Z) (singular X) where
  f σ := ι.comp σ
  f_act _ _ := rfl

/-- **A singular simplex factors through an embedding iff its image lies in the image.** -/
theorem mem_range_comp_iff {ι : C(Z, X)} (hι : Topology.IsEmbedding ι) {n : ℕ}
    (σ : C(Δ n, X)) : σ ∈ range (fun τ : C(Δ n, Z) => ι.comp τ) ↔ range σ ⊆ range ι := by
  constructor
  · rintro ⟨τ, rfl⟩ _ ⟨t, rfl⟩
    exact ⟨τ t, rfl⟩
  · intro h
    let e := Equiv.ofInjective ι hι.injective
    let τ : Δ n → Z := fun t => e.symm ⟨σ t, h ⟨t, rfl⟩⟩
    have hτ : ι ∘ τ = σ := funext fun t => congrArg Subtype.val (e.apply_symm_apply _)
    exact ⟨⟨τ, hι.continuous_iff.2 (hτ ▸ σ.continuous)⟩, ContinuousMap.ext (congrFun hτ)⟩

variable (k : Type u) [CommRing k]

/-- **The chains of a subspace are the chains of `X` lying in it.** -/
def subspaceIso {ι : C(Z, X)} (hι : Topology.IsEmbedding ι) (V : Sieve (singular X))
    (hV : ∀ {n} (σ : C(Δ n, X)), V.P σ ↔ range σ ⊆ range ι) :
    fullCpx k (singular Z) ≅ (onSetCpx k V).cpx :=
  fullCpxIsoOnSet (compHom ι) V
    (fun n _ _ h => ContinuousMap.ext fun t =>
      hι.injective (congrArg (fun σ : C(Δ n, X) => σ t) h))
    (fun σ => (hV σ).trans (mem_range_comp_iff hι σ).symm) k

end MathlibExt.SingularSubspace

end
