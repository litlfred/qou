import MathlibExt.AffineSimplicialSSet
import MathlibExt.MayerVietorisEuler
import MathlibExt.SingularHomotopyInvariance
import QOU.Transcendental.MathlibExt.SingularAffine
import Mathlib.Topology.Homotopy.Equiv

/-!
# The singular chains of `MathlibExt.SingularAffine.singular` are Mathlib's

The simplicial set of the affine simplicial set `singular X` is Mathlib's singular simplicial
set `TopCat.toSSet` of `X` (`toSSetIso`): both have the continuous maps `Δⁿ → X` as
`n`-simplices, and a map of the simplex category acts by precomposition with its linear simplex
(`MathlibExt.LinearSimplices.toTopMap_eq_lin`). So the chain complex `fullCpx k (singular X)` used
for Mayer–Vietoris is Mathlib's singular chain complex with coefficients in `k` (`chainsIso`),
a homotopy equivalence of spaces is a homotopy equivalence of these chain complexes
(`chainHomotopyEquiv`, by `MathlibExt.SingularHomotopyInvariance`), and the Euler characteristic
of a space is a homotopy invariant (`singular_eulerChar_homotopy_invariant`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularChainsBridge

open CategoryTheory CategoryTheory.Limits Opposite AlgebraicTopology SimplexCategory
  MathlibExt.LinearSimplices
  MathlibExt.SingularSubdivision MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.AffineSimplicialSSet MathlibExt.SingularHomotopyInvariance

universe u

/-- The simplicial set of `singular X` is Mathlib's singular simplicial set of `X`. -/
def toSSetIso (X : Type u) [TopologicalSpace X] :
    toSSet (singular X) ≅ TopCat.toSSet.obj (TopCat.of X) :=
  NatIso.ofComponents (fun n => Equiv.toIso (TopCat.toSSetCoordEquiv (TopCat.of X) n).symm)
    (fun {a b} f => by
      refine ConcreteCategory.hom_ext _ _ fun (σ : C(Δ a.unop.len, X)) => ?_
      apply (TopCat.toSSetCoordEquiv (TopCat.of X) b).injective
      ext t
      refine Eq.trans ?_ (TopCat.toSSetCoordEquiv_map (X := TopCat.of X) f _ t).symm
      change (TopCat.toSSetCoordEquiv (TopCat.of X) b)
        ((TopCat.toSSetCoordEquiv (TopCat.of X) b).symm _) t =
        (TopCat.toSSetCoordEquiv (TopCat.of X) a)
          ((TopCat.toSSetCoordEquiv (TopCat.of X) a).symm σ) _
      refine (DFunLike.congr_fun (Equiv.apply_symm_apply _ _) t).trans
        (Eq.trans ?_ (DFunLike.congr_fun (Equiv.apply_symm_apply _ σ) _).symm)
      show σ (lin (vtx f.unop) t) = σ (toTopMap f.unop t)
      exact congrArg σ (toTopMap_eq_lin (m := (unop b).len) (p := (unop a).len) f.unop t).symm)

variable (k : Type u) [CommRing k]

/-- Mathlib's singular chain complex of `X` with coefficients in `k`. -/
abbrev mathlibChains (X : Type u) [TopologicalSpace X] : ChainComplex (ModuleCat.{u} k) ℕ :=
  ((singularChainComplexFunctor (ModuleCat.{u} k)).obj (ModuleCat.of k k)).obj (TopCat.of X)

/-- **The chains of `singular X` are Mathlib's singular chains.** -/
def chainsIso (X : Type u) [TopologicalSpace X] :
    fullCpx k (singular X) ≅ mathlibChains k X :=
  fullCpxIsoSigma (singular X) k ≪≫
    ((SSet.chainComplexFunctor (ModuleCat.{u} k)).obj (ModuleCat.of k k)).mapIso
      (toSSetIso X)

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homotopy equivalence of spaces gives one of Mathlib's singular chain complexes. -/
def mathlibHomotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    HomotopyEquiv (mathlibChains k X) (mathlibChains k Y) where
  hom := ((singularChainComplexFunctor _).obj _).map (TopCat.ofHom e.toFun)
  inv := ((singularChainComplexFunctor _).obj _).map (TopCat.ofHom e.invFun)
  homotopyHomInvId :=
    (Homotopy.ofEq (by rw [← Functor.map_comp]; rfl)).trans
      (((singularChainComplex_homotopy (ModuleCat.{u} k) (ModuleCat.of k k)
        (f₀ := TopCat.ofHom (e.invFun.comp e.toFun)) (f₁ := 𝟙 (TopCat.of X))
        e.left_inv.some)).trans (Homotopy.ofEq (CategoryTheory.Functor.map_id _ _)))
  homotopyInvHomId :=
    (Homotopy.ofEq (by rw [← Functor.map_comp]; rfl)).trans
      (((singularChainComplex_homotopy (ModuleCat.{u} k) (ModuleCat.of k k)
        (f₀ := TopCat.ofHom (e.toFun.comp e.invFun)) (f₁ := 𝟙 (TopCat.of Y))
        e.right_inv.some)).trans (Homotopy.ofEq (CategoryTheory.Functor.map_id _ _)))

/-- A homotopy equivalence of spaces gives one of the chain complexes of `singular`. -/
def chainHomotopyEquiv (e : ContinuousMap.HomotopyEquiv X Y) :
    HomotopyEquiv (fullCpx k (singular X)) (fullCpx k (singular Y)) :=
  (HomotopyEquiv.ofIso (chainsIso k X)).trans
    ((mathlibHomotopyEquiv k e).trans (HomotopyEquiv.ofIso (chainsIso k Y).symm))

/-- **The Euler characteristic of a space is a homotopy invariant.** -/
theorem singular_eulerChar_homotopy_invariant (e : ContinuousMap.HomotopyEquiv X Y) (N : ℕ) :
    EulerCharExactSequence.eulerChar (fullCpx k (singular X)) N =
      EulerCharExactSequence.eulerChar (fullCpx k (singular Y)) N :=
  MayerVietorisEuler.eulerChar_eq_of_homotopyEquiv (chainHomotopyEquiv k e) N

end MathlibExt.SingularChainsBridge

end
