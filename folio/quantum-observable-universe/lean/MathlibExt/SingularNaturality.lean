import MathlibExt.ChainNaturality
import QOU.Transcendental.MathlibExt.SingularChainsBridge
import QOU.Transcendental.MathlibExt.SingularSubspace

/-!
# Naturality of singular chains in the space

A continuous map `f` gives a chain map of singular chains (`sing`), and the identification with
Mathlib's singular chain complex is natural in `f` (`chainsIso_natural`). Hence a homotopy
equivalence induces a quasi-isomorphism (`quasiIso_sing`), and a map of pairs that is a homotopy
equivalence on both the spaces and the subspaces induces a quasi-isomorphism of relative chains
(`quasiIso_relHom`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularNaturality

open CategoryTheory CategoryTheory.Limits AlgebraicTopology MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.AffineSimplicialEmbedding MathlibExt.AffineSimplicialSSet MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.SingularSubspace MathlibExt.ChainNaturality

universe u

variable (k : Type u) [CommRing k] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The chain map of a continuous map. -/
abbrev sing (f : C(X, Y)) : CMap k (singular X) (singular Y) := cmapOf (compHom f)

theorem toSSetIso_natural (f : C(X, Y)) :
    sMap (compHom f) ≫ (toSSetIso Y).hom = (toSSetIso X).hom ≫ TopCat.toSSet.map (TopCat.ofHom f) :=
  by
  ext n σ
  apply (TopCat.toSSetObjEquiv (TopCat.of Y) n).injective
  rfl

/-- **The bridge to Mathlib's singular chains is natural in the space.** -/
theorem chainsIso_natural (f : C(X, Y)) :
    (sing k f).toHom ≫ (chainsIso k Y).hom =
      (chainsIso k X).hom ≫ ((singularChainComplexFunctor _).obj (ModuleCat.of k k)).map
        (TopCat.ofHom f) := by
  let C := (SSet.chainComplexFunctor (ModuleCat.{u} k)).obj (ModuleCat.of k k)
  change (sing k f).toHom ≫ (fullCpxIsoSigma (singular Y) k).hom ≫ C.map (toSSetIso Y).hom =
    ((fullCpxIsoSigma (singular X) k).hom ≫ C.map (toSSetIso X).hom) ≫
      C.map (TopCat.toSSet.map (TopCat.ofHom f))
  rw [← Category.assoc, fullCpxIsoSigma_natural, Category.assoc, ← Functor.map_comp,
    toSSetIso_natural, Functor.map_comp, Category.assoc]

/-- **A homotopy equivalence induces a quasi-isomorphism of singular chains**, with any
coefficients. -/
theorem quasiIso_sing (e : ContinuousMap.HomotopyEquiv X Y) : QuasiIso (sing k e.toFun).toHom := by
  have h : (sing k e.toFun).toHom =
      (chainsIso k X).hom ≫ (mathlibHomotopyEquiv k e).hom ≫ (chainsIso k Y).inv := by
    rw [← Category.assoc, Iso.eq_comp_inv]
    exact chainsIso_natural k e.toFun
  rw [h]
  infer_instance

section pairs

open Set

/-- The singular simplices with image in `A`. -/
abbrev inS (A : Set X) : Sieve (singular X) := inSets fun _ : Unit => A

theorem carries_inS (f : C(X, Y)) {A : Set X} {B : Set Y} (hAB : MapsTo f A B) :
    Carries (sing k f) (onSetCpx k (inS A)) (onSetCpx k (inS B)) := fun n y hy => by
  refine Finsupp.supported_comap_lmapDomain k k _ _ (Finsupp.supported_mono ?_ hy)
  rintro σ ⟨_, hσ⟩
  exact ⟨(), by rintro _ ⟨t, rfl⟩; exact hAB (hσ ⟨t, rfl⟩)⟩

theorem carries_top (f : C(X, Y)) : Carries (sing k f) (topCpx k (singular X)) (topCpx k _) :=
  fun _ _ _ => Submodule.mem_top

variable (A : Set X) (B : Set Y)

/-- The chains of the subspace `A` are the chains of `X` with image in `A`. -/
def subIso : fullCpx k (singular A) ≅ (onSetCpx k (inS A)).cpx :=
  subspaceIso k (ι := ⟨Subtype.val, continuous_subtype_val⟩) Topology.IsEmbedding.subtypeVal
    (inS A) fun σ => by
      change (∃ _ : Unit, range σ ⊆ A) ↔ _
      rw [show range (⟨Subtype.val, continuous_subtype_val⟩ : C(A, X)) = A from Subtype.range_coe]
      exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨(), h⟩⟩

variable {A B}

theorem subIso_natural (f : C(X, Y)) (hAB : MapsTo f A B) (g : C(A, B))
    (hg : ∀ x, (g x : Y) = f x) :
    (subIso k A).hom ≫ subHom (sing k f) (carries_inS k f hAB) =
      (sing k g).toHom ≫ (subIso k B).hom := by
  ext n : 1
  refine ModuleCat.hom_ext (Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_)
  simp [subIso, subspaceIso, fullCpxIsoOnSet, subHom, subG, CMap.toHom, cmapOf, chainEquiv]
  refine Subtype.ext ?_
  change Finsupp.mapDomain (compHom f).f (Finsupp.mapDomain
      (compHom (⟨Subtype.val, continuous_subtype_val⟩ : C(A, X))).f (Finsupp.single σ (1 : k))) =
    Finsupp.mapDomain (compHom (⟨Subtype.val, continuous_subtype_val⟩ : C(B, Y))).f
      (Finsupp.mapDomain (compHom g).f (Finsupp.single σ (1 : k)))
  simp only [Finsupp.mapDomain_single]
  congr 1
  change (f.comp ((⟨Subtype.val, continuous_subtype_val⟩ : C(A, X)).comp σ)) =
    (⟨Subtype.val, continuous_subtype_val⟩ : C(B, Y)).comp (g.comp σ)
  refine ContinuousMap.ext fun t => ?_
  exact (hg _).symm

theorem subHom_top (f : C(X, Y)) :
    subHom (sing k f) (carries_top k f) =
      (topIso k (singular X)).hom ≫ (sing k f).toHom ≫ (topIso k (singular Y)).inv := by
  rw [← Category.assoc, Iso.eq_comp_inv]
  ext n : 1
  exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)

/-- **Homotopy invariance of relative singular chains.** A map of pairs `f : (X, A) → (Y, B)` that is
a homotopy equivalence `X ≃ Y` and restricts to a homotopy equivalence `A ≃ B` induces a
quasi-isomorphism `C(X) / C(A) → C(Y) / C(B)`. -/
theorem quasiIso_relHom (e : ContinuousMap.HomotopyEquiv X Y) (eA : ContinuousMap.HomotopyEquiv A B)
    (hAB : MapsTo e.toFun A B) (hg : ∀ x, (eA.toFun x : Y) = e.toFun x) :
    QuasiIso (relHom (sing k e.toFun) (carries_inS k e.toFun hAB) (carries_top k e.toFun)) := by
  refine relHom_quasiIso _ (onSet_le_top _) (onSet_le_top _) _ _ ?_ ?_
  · have h : subHom (sing k e.toFun) (carries_inS k e.toFun hAB) =
        (subIso k A).inv ≫ (sing k eA.toFun).toHom ≫ (subIso k B).hom := by
      rw [Iso.eq_inv_comp, subIso_natural k e.toFun hAB eA.toFun hg]
    rw [h]
    haveI := quasiIso_sing k eA
    infer_instance
  · rw [subHom_top]
    haveI := quasiIso_sing k e
    infer_instance

end pairs

end MathlibExt.SingularNaturality

end
