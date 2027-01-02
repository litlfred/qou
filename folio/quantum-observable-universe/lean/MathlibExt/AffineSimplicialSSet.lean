import MathlibExt.MayerVietorisChains
import Mathlib.AlgebraicTopology.AlternatingFaceMapComplex
import Mathlib.Algebra.Category.ModuleCat.Adjunctions
import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.CategoryTheory.Adjunction.Unique

/-!
# Affine simplicial sets are simplicial sets

An affine simplicial set `A` (`MathlibExt.SingularSubdivision.AffineSimplicial`) restricts along
the maps of the simplex category, read as the linear simplices on vertices
(`MathlibExt.LinearSimplices.toTopMap_eq_lin`), to a simplicial set `A.toSSet`
(`toSSet`). Its chain complex `fullCpx k A` is the alternating face map complex of the free
simplicial `k`-module on `A.toSSet` (`fullCpxIso`), so Mathlib's simplicial homotopy theory
applies to it.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AffineSimplicialSSet

open CategoryTheory CategoryTheory.Limits Simplicial SimplexCategory MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.MayerVietorisChains

universe u

/-- The vertices of the linear simplex of a map of the simplex category. -/
def vtx {m p : SimplexCategory} (φ : m ⟶ p) : Fin (m.len + 1) → Δ p.len :=
  fun l => vert p.len (φ.toOrderHom l)

variable (A : AffineSimplicial.{u})

/-- The simplicial set of an affine simplicial set. -/
def toSSet : SSet.{u} where
  obj n := A.S n.unop.len
  map f := TypeCat.ofHom fun σ => A.act (vtx f.unop) σ
  map_id n := by
    refine ConcreteCategory.hom_ext _ _ fun σ => ?_
    exact A.act_vert σ
  map_comp f g := by
    refine ConcreteCategory.hom_ext _ _ fun σ => ?_
    show A.act (vtx (g.unop ≫ f.unop)) σ = A.act (vtx g.unop) (A.act (vtx f.unop) σ)
    rw [A.act_act]
    congr 1
    funext l
    show vert _ _ = lin (vtx f.unop) (vert _ _)
    rw [lin_vert_apply]
    rfl

theorem toSSet_δ (n : ℕ) (i : Fin (n + 2)) (σ : A.S (n + 1)) :
    (toSSet A).δ i σ = A.act (fv n i) σ := rfl

variable (k : Type u) [CommRing k]

/-- The free simplicial `k`-module on `A.toSSet`. -/
abbrev freeSimplicial : SimplicialObject (ModuleCat.{u} k) :=
  ((SimplicialObject.whiskering _ _).obj (ModuleCat.free k)).obj (toSSet A)

/-- **The chains of an affine simplicial set are its alternating face map complex.** -/
def fullCpxIso :
    fullCpx k A ≅ (AlgebraicTopology.alternatingFaceMapComplex (ModuleCat.{u} k)).obj
      (freeSimplicial A k) :=
  HomologicalComplex.Hom.isoOfComponents (fun _ => Iso.refl _) (by
    rintro i j (rfl : j + 1 = i)
    refine (Category.id_comp _).trans (Eq.trans ?_ (Category.comp_id _).symm)
    rw [fullCpx_d, AlgebraicTopology.alternatingFaceMapComplex_obj_d]
    refine ModuleCat.hom_ext (Finsupp.lhom_ext' fun σ => LinearMap.ext_ring ?_)
    change (AlgebraicTopology.AlternatingFaceMapComplex.objD
      (freeSimplicial A k) j).hom (Finsupp.single σ 1) = sbd j (Finsupp.single σ 1)
    refine Eq.trans ?_ (sbd_single j σ).symm
    rw [AlgebraicTopology.AlternatingFaceMapComplex.objD, ModuleCat.hom_sum]
    refine (LinearMap.sum_apply _ _ _).trans ?_
    refine Finset.sum_congr rfl fun l _ => ?_
    change ((-1 : ℤ) ^ (l : ℕ)) • ((freeSimplicial A k).δ l).hom (Finsupp.single σ 1) = _
    rw [← Int.cast_smul_eq_zsmul k, Int.cast_pow, Int.cast_neg, Int.cast_one]
    congr 1
    exact ModuleCat.free_map_apply (R := k) _ _)


/-- A module is the morphisms from the ring into it. -/
def forgetIsoCoyoneda :
    forget (ModuleCat.{u} k) ≅ coyoneda.obj (Opposite.op (ModuleCat.of k k)) :=
  NatIso.ofComponents (fun M => Equiv.toIso
    { toFun := fun m => ModuleCat.ofHom (LinearMap.toSpanSingleton k M m)
      invFun := fun f => f.hom 1
      left_inv := fun m => by simp
      right_inv := fun f => by
        refine ModuleCat.hom_ext (LinearMap.ext_ring ?_)
        simp })
    (fun f => by
      refine ConcreteCategory.hom_ext _ _ fun m => ?_
      refine ModuleCat.hom_ext (LinearMap.ext_ring ?_)
      simp)

/-- **The free module functor is the coproduct of copies of the ring.** -/
def freeIsoSigmaConst : ModuleCat.free.{u} k ≅ sigmaConst.obj (ModuleCat.of k k) :=
  Adjunction.leftAdjointUniq (ModuleCat.adj k)
    ((sigmaConstAdj (ModuleCat.of k k)).ofNatIsoRight (forgetIsoCoyoneda k).symm)

/-- The chains of an affine simplicial set, as the alternating face map complex of the
coproduct-of-copies construction used by Mathlib's singular chain complex. -/
def fullCpxIsoSigma :
    fullCpx k A ≅ ((SSet.chainComplexFunctor (ModuleCat.{u} k)).obj
      (ModuleCat.of k k)).obj (toSSet A) :=
  fullCpxIso A k ≪≫ (AlgebraicTopology.alternatingFaceMapComplex _).mapIso
    (((SimplicialObject.whiskering _ _).mapIso (freeIsoSigmaConst k)).app (toSSet A))

end MathlibExt.AffineSimplicialSSet

end
