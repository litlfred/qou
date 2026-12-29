import MathlibExt.AffineSimplicialEmbedding
import MathlibExt.AffineSimplicialSSet
import MathlibExt.AffineRelativeChains

/-!
# Chain maps between affine simplicial sets

A degreewise family of linear maps of chains commuting with the boundary (`CMap`) is a map of
chain complexes (`CMap.toHom`); a map of affine simplicial sets gives one by pushing simplices
forward (`cmapOf`). A `CMap` carrying subcomplexes `P → P'`, `Q → Q'` induces maps of
subcomplexes (`subHom`), of relative complexes (`relHom`) and of pair sequences (`relSCHom`), and
the five lemma gives the relative quasi-isomorphism (`relHom_quasiIso`). The bridge to Mathlib's
singular chains, `fullCpxIsoSigma`, is natural in maps of affine simplicial sets
(`fullCpxIsoSigma_natural`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ChainNaturality

open CategoryTheory CategoryTheory.Limits Finsupp MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.RelativeChains MathlibExt.AffineSimplicialEmbedding
  MathlibExt.AffineSimplicialSSet

universe u

variable {k : Type u} [CommRing k] {A Y Z : AffineSimplicial.{u}}

/-- Degreewise linear maps of chains commuting with the boundary. -/
structure CMap (k : Type u) [CommRing k] (A Y : AffineSimplicial.{u}) where
  g : ∀ n : ℕ, SC A k n →ₗ[k] SC Y k n
  comm : ∀ n (y : SC A k (n + 1)), sbd n (g (n + 1) y) = g n (sbd n y)

/-- The chain map of a map of affine simplicial sets: push simplices forward. -/
def cmapOf (h : Hom A Y) : CMap k A Y where
  g n := lmapDomain k k (h.f (n := n))
  comm n y := by
    have : (sbd n).comp (lmapDomain k k (h.f (n := n + 1))) =
        (lmapDomain k k (h.f (n := n))).comp (sbd (A := A) (k := k) n) := by
      refine Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, lsingle_apply, lmapDomain_apply, mapDomain_single,
        sbd_single, map_sum, map_smul, h.f_act]
    exact LinearMap.congr_fun this y

/-- A `CMap` as a map of chain complexes. -/
def CMap.toHom (φ : CMap k A Y) : fullCpx k A ⟶ fullCpx k Y :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (φ.g n))
    (fun n => by
      rw [fullCpx_d, fullCpx_d]
      exact ModuleCat.hom_ext (LinearMap.ext fun y => φ.comm n y))

section rel

variable (φ : CMap k A Y) {P Q : SubCpx k A} {P' Q' : SubCpx k Y}

/-- `φ` carries `P` into `P'`. -/
def Carries (P : SubCpx k A) (P' : SubCpx k Y) : Prop := ∀ n, P.N n ≤ (P'.N n).comap (φ.g n)

/-- The restriction of `φ` to subcomplexes. -/
def subG (h : Carries φ Q Q') (n : ℕ) : Q.N n →ₗ[k] Q'.N n := (φ.g n).restrict (h n)

/-- The map of subcomplexes. -/
def subHom (h : Carries φ Q Q') : Q.cpx ⟶ Q'.cpx :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (subG φ h n))
    (fun n => by
      rw [SubCpx.cpx_d, SubCpx.cpx_d]
      exact ModuleCat.hom_ext (LinearMap.ext fun y => Subtype.ext (φ.comm n y.1)))

theorem relN_comap_subG (hP : Carries φ P P') (hQ : Carries φ Q Q') (n : ℕ) :
    relN P Q n ≤ (relN P' Q' n).comap (subG φ hQ n) := fun _ hx => hP n hx

/-- The map of relative complexes. -/
def relHom (hP : Carries φ P P') (hQ : Carries φ Q Q') : relCpx P Q ⟶ relCpx P' Q' :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (Submodule.mapQ _ _ (subG φ hQ n) (relN_comap_subG φ hP hQ n)))
    (fun n => by
      rw [relCpx_d, relCpx_d]
      refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
      induction y using Submodule.Quotient.induction_on with
      | H x =>
        have hx : subG φ hQ n (restr Q n x) = restr Q' n (subG φ hQ (n + 1) x) :=
          Subtype.ext (φ.comm n x.1).symm
        exact (congrArg (Submodule.Quotient.mk (p := relN P' Q' n)) hx).symm)

/-- The map of pair sequences. -/
def relSCHom (hPQ : Le P Q) (hPQ' : Le P' Q') (hP : Carries φ P P') (hQ : Carries φ Q Q') :
    relSC hPQ ⟶ relSC hPQ' where
  τ₁ := subHom φ hP
  τ₂ := subHom φ hQ
  τ₃ := relHom φ hP hQ
  comm₁₂ := by
    ext n : 1
    exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)
  comm₂₃ := by
    ext n : 1
    exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)

/-- **Relative five lemma.** If `φ` is a quasi-isomorphism on `P → P'` and on `Q → Q'`, it is one
on `Q / P → Q' / P'`. -/
theorem relHom_quasiIso (hPQ : Le P Q) (hPQ' : Le P' Q') (hP : Carries φ P P')
    (hQ : Carries φ Q Q') (h₁ : QuasiIso (subHom φ hP)) (h₂ : QuasiIso (subHom φ hQ)) :
    QuasiIso (relHom φ hP hQ) :=
  HomologicalComplex.HomologySequence.quasiIso_τ₃ (relSCHom φ hPQ hPQ' hP hQ)
    (relSC_shortExact _) (relSC_shortExact _) h₁ h₂

end rel

section sset

/-- The map of simplicial sets of a map of affine simplicial sets. -/
def sMap (h : Hom A Y) : toSSet A ⟶ toSSet Y where
  app _ := TypeCat.ofHom fun σ => h.f σ
  naturality _ _ _ := ConcreteCategory.hom_ext _ _ fun σ => h.f_act _ σ

variable (k) in
/-- Mathlib's singular chain functor on simplicial sets, with coefficients in `k`. -/
abbrev sChains : SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ :=
  (SSet.chainComplexFunctor (ModuleCat.{u} k)).obj (ModuleCat.of k k)

theorem fullCpxIso_natural (h : Hom A Y) :
    (cmapOf (k := k) h).toHom ≫ (fullCpxIso Y k).hom = (fullCpxIso A k).hom ≫
      (AlgebraicTopology.alternatingFaceMapComplex _).map
        (((SimplicialObject.whiskering _ _).obj (ModuleCat.free k)).map (sMap h)) := by
  ext n : 1
  refine ModuleCat.hom_ext (Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_)
  exact (mapDomain_single (f := h.f (n := n)) (a := σ) (b := (1 : k))).trans
    (ModuleCat.free_map_apply (R := k) ((sMap h).app (Opposite.op (SimplexCategory.mk n))) σ).symm

/-- **The bridge to Mathlib's singular chains is natural.** -/
theorem fullCpxIsoSigma_natural (h : Hom A Y) :
    (cmapOf (k := k) h).toHom ≫ (fullCpxIsoSigma Y k).hom =
      (fullCpxIsoSigma A k).hom ≫ (sChains k).map (sMap h) := by
  simp only [fullCpxIsoSigma, Iso.trans_hom, Functor.mapIso_hom, Iso.app_hom]
  rw [← Category.assoc, fullCpxIso_natural, Category.assoc, ← Functor.map_comp]
  simp only [Category.assoc]
  refine congrArg ((fullCpxIso A k).hom ≫ ·) ?_
  change _ = (AlgebraicTopology.alternatingFaceMapComplex _).map _ ≫
    (AlgebraicTopology.alternatingFaceMapComplex _).map
      (((SimplicialObject.whiskering _ _).obj (sigmaConst.obj (ModuleCat.of k k))).map (sMap h))
  rw [← Functor.map_comp]
  congr 1
  exact (((SimplicialObject.whiskering _ _).mapIso (freeIsoSigmaConst k)).hom.naturality
    (sMap h))

end sset

end MathlibExt.ChainNaturality
