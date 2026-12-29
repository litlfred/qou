import MathlibExt.MayerVietorisEuler

/-!
# Chains of a sub-object

A map of affine simplicial sets `f : A → Y` (`Hom`) that is injective in each degree, onto the
simplices of a sieve `V` of `Y`, identifies the chain complex of `A` with the subcomplex of the
chains of `Y` on `V` (`fullCpxIsoOnSet`), so the two have the same Euler characteristic
(`eulerChar_eq_onSet`). For singular simplices, `A` is a subspace and `V` the simplices that
lie in it.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AffineSimplicialEmbedding

open CategoryTheory Finsupp MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.EulerCharExactSequence

universe u

/-- A map of affine simplicial sets. -/
structure Hom (A Y : AffineSimplicial.{u}) where
  f : ∀ {n : ℕ}, A.S n → Y.S n
  f_act : ∀ {m p : ℕ} (w : Fin (m + 1) → MathlibExt.LinearSimplices.Δ p) (σ : A.S p),
    f (A.act w σ) = Y.act w (f σ)

variable {A Y : AffineSimplicial.{u}} (h : Hom A Y) (V : Sieve Y)
  (hinj : ∀ n, Function.Injective (h.f (n := n)))
  (hV : ∀ {n} (σ : Y.S n), V.P σ ↔ σ ∈ Set.range (h.f (n := n)))

variable (k : Type u) [CommRing k]

include hinj hV

/-- The chain map of `h`, onto the chains on `V`. -/
def chainEquiv (n : ℕ) : SC A k n ≃ₗ[k] Csm V k n :=
  LinearEquiv.ofBijective
    ((lmapDomain k k (h.f (n := n))).codRestrict (Csm V k n) fun y => by
      have hpre : h.f (n := n) ⁻¹' {σ | V.P σ} = Set.univ :=
        Set.eq_univ_of_forall fun τ => (hV _).2 ⟨τ, rfl⟩
      exact supported_comap_lmapDomain k k _ _ (by rw [hpre, supported_univ]; trivial))
    ⟨fun y z hyz => mapDomain_injective (hinj n) (congrArg Subtype.val hyz), fun y => by
      have hy : ↑(y : SC Y k n).support ⊆ Set.range (h.f (n := n)) := fun σ hσ =>
        (hV σ).1 ((mem_supported k _).1 y.2 hσ)
      refine ⟨comapDomain _ (y : SC Y k n) (hinj n).injOn, Subtype.ext ?_⟩
      exact mapDomain_comapDomain _ (hinj n) _ hy⟩

theorem chainEquiv_single (n : ℕ) (σ : A.S n) :
    (chainEquiv h V hinj hV k n (single σ 1) : SC Y k n) = single (h.f σ) 1 :=
  (mapDomain_single : mapDomain (h.f (n := n)) (single σ (1 : k)) = _)

/-- **The chains of `A` are the chains of `Y` on `V`.** -/
def fullCpxIsoOnSet : fullCpx k A ≅ (onSetCpx k V).cpx :=
  HomologicalComplex.Hom.isoOfComponents
    (fun n => (chainEquiv h V hinj hV k n).toModuleIso) (by
      rintro i j (rfl : j + 1 = i)
      rw [fullCpx_d]
      refine ModuleCat.hom_ext (Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_)
      refine Subtype.ext ?_
      simp only [ModuleCat.hom_comp, ModuleCat.hom_ofHom, LinearMap.comp_apply, lsingle_apply,
        SubCpx.cpx, ChainComplex.of_d]
      change sbd j (chainEquiv h V hinj hV k (j + 1) (single σ 1) : SC Y k (j + 1)) =
        (chainEquiv h V hinj hV k j (sbd j (single σ 1)) : SC Y k j)
      rw [chainEquiv_single,
        sbd_single, sbd_single, map_sum, Submodule.coe_sum]
      refine Finset.sum_congr rfl fun l _ => ?_
      rw [map_smul, Submodule.coe_smul, chainEquiv_single, h.f_act])

/-- The Euler characteristic of `A` is that of the chains of `Y` on `V`. -/
theorem eulerChar_eq_onSet (N : ℕ) :
    eulerChar (fullCpx k A) N = eulerChar (onSetCpx k V).cpx N :=
  MayerVietorisEuler.eulerChar_eq_of_homotopyEquiv
    (HomotopyEquiv.ofIso (fullCpxIsoOnSet h V hinj hV k)) N

end MathlibExt.AffineSimplicialEmbedding

end
