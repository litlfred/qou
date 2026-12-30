import MathlibExt.ChainKunneth
import MathlibExt.ResolutionComparison
import Mathlib.AlgebraicTopology.DoldKan.Equivalence
import Mathlib.AlgebraicTopology.DoldKan.HomotopyEquivalence

set_option backward.isDefEq.respectTransparency false

/-!
# Simplicial modules and their homology

Let `k` be a commutative ring. The homology of a simplicial `k`-module is that of its alternating face map
complex.

* `SimplicialModule.exists_homology`: every family of modules is the homology of a simplicial module.
* `SimplicialModule.exists_homologyMap_eq`: if the normalized complexes are split, then every family of linear maps
  between the homology modules of two simplicial modules comes from a map of simplicial modules.

Both follow from the Dold–Kan equivalence and the statement for chain complexes. For the second one, a
complex over a semisimple ring retracts onto its homology.
-/

set_option autoImplicit false

open CategoryTheory AlgebraicTopology ChainComplex

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k]

/-- Every family of linear maps on homology comes from a chain map, if the complexes are split. -/
theorem exists_hm_eq {A B : ChainComplex (ModuleCat.{u} k) ℕ} [IsSplit A] [IsSplit B]
    (φ : ∀ n, A.homology n →ₗ[k] B.homology n) : ∃ f : A ⟶ B, ∀ n, hm f n = φ n := by
  let g : hcx A ⟶ hcx B :=
    { f := fun n => ModuleCat.ofHom (φ n)
      comm' := by
        rintro _ j rfl
        rw [hcx_d, hcx_d]; simp }
  refine ⟨prjHom A ≫ g ≫ inclHom B, fun n => LinearMap.ext fun x => ?_⟩
  obtain ⟨z, rfl⟩ := cls_surjective A n x
  refine (homologyMap_cls _ _).trans ?_
  have h : prj A n z = cls A n z := congrArg (cls A n) (retZ_of_mem A z)
  rw [← cls_sect B n (φ n (cls A n z)), ← h]
  rfl

end ChainTensor

namespace SimplicialModule

variable {k : Type u} [CommRing k]

/-- The homology of the normalized complex is that of the alternating face map complex. -/
theorem hm_inclusion_bijective (K : SimplicialObject (ModuleCat.{u} k)) (n : ℕ) :
    Function.Bijective (hm (inclusionOfMooreComplexMap K) n) := by
  have : IsIso (HomologicalComplex.homologyMap (inclusionOfMooreComplexMap K) n) :=
    (DoldKan.homotopyEquivNormalizedMooreComplexAlternatingFaceMapComplex (Y := K)).toHomologyIso n
      |>.isIso_hom
  exact ConcreteCategory.bijective_of_isIso
    (HomologicalComplex.homologyMap (inclusionOfMooreComplexMap K) n)

/-- **Every family of linear maps on homology comes from a map of simplicial modules**, if the
normalized complexes are split, for example over a semisimple ring. -/
theorem exists_homologyMap_eq {K E : SimplicialObject (ModuleCat.{u} k)}
    [ChainTensor.IsSplit ((normalizedMooreComplex _).obj K)]
    [ChainTensor.IsSplit ((normalizedMooreComplex _).obj E)]
    (φ : ∀ n, ((alternatingFaceMapComplex _).obj K).homology n →ₗ[k]
      ((alternatingFaceMapComplex _).obj E).homology n) :
    ∃ f : K ⟶ E, ∀ n, hm ((alternatingFaceMapComplex _).map f) n = φ n := by
  let e (K : SimplicialObject (ModuleCat.{u} k)) (n : ℕ) :=
    LinearEquiv.ofBijective _ (hm_inclusion_bijective K n)
  obtain ⟨g, hg⟩ := ChainTensor.exists_hm_eq fun n =>
    (e E n).symm.toLinearMap ∘ₗ φ n ∘ₗ (e K n).toLinearMap
  let f : K ⟶ E := (Abelian.DoldKan.equivalence (A := ModuleCat.{u} k)).functor.preimage g
  have hf : (normalizedMooreComplex _).map f = g :=
    (Abelian.DoldKan.equivalence (A := ModuleCat.{u} k)).functor.map_preimage g
  refine ⟨f, fun n => LinearMap.ext fun x => ?_⟩
  obtain ⟨x, rfl⟩ := (hm_inclusion_bijective K n).2 x
  have h := (inclusionOfMooreComplex (ModuleCat.{u} k)).naturality f
  rw [← hm_comp]
  refine (congrArg (fun F => hm F n x) h.symm).trans ((hm_comp _ _ _ _).trans ?_)
  rw [hf, hg]
  exact (e E n).apply_symm_apply _

/-- **Every family of modules is the homology of a simplicial module.** -/
theorem exists_homology (V : ℕ → Type u) [∀ n, AddCommGroup (V n)] [∀ n, Module k (V n)] :
    ∃ G : SimplicialObject (ModuleCat.{u} k), ∀ n,
      Nonempty (((alternatingFaceMapComplex _).obj G).homology n ≃ₗ[k] V n) := by
  let C : ChainComplex (ModuleCat.{u} k) ℕ :=
    ChainComplex.of (fun n => ModuleCat.of k (V n)) (fun _ => 0) fun _ => Limits.zero_comp
  have hC (n : ℕ) : C.d (n + 1) n = 0 := by
    first | (simp only [C, ChainComplex.of_d]) | (dsimp only [C]; rw [ChainComplex.of_d]) | simp [C]
  let D := Abelian.DoldKan.equivalence (A := ModuleCat.{u} k)
  refine ⟨D.inverse.obj C, fun n => ⟨?_⟩⟩
  let e₁ := LinearEquiv.ofBijective _ (hm_inclusion_bijective (D.inverse.obj C) n)
  let e₂ := ((HomologicalComplex.homologyFunctor _ _ n).mapIso (D.counitIso.app C)).toLinearEquiv
  exact e₁.symm.trans (e₂.trans (ChainTensor.clsZero hC n).symm)

end SimplicialModule
