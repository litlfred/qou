import MathlibExt.SimplicialChains
import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.Topology.Homotopy.Equiv

/-!
# Singular chains and homotopy invariance

* `TopCat.chains k`: the complex of singular chains with coefficients in a ring `k`.
* `TopCat.homologyMap_eq_of_homotopic`: homotopic maps agree on singular homology.
* `TopCat.isIso_homologyMap_of_homotopic`: a homotopy equivalence is an isomorphism on it.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable (k : Type u) [Ring k]

/-- The complex of singular chains. -/
noncomputable def chains : TopCat.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ :=
  toSSet ⋙ SSet.chains k

variable {k} {X Y Z : TopCat.{u}}

/-- The point of the unit interval given by a simplex of `Δ[1]` and barycentric coordinates. -/
noncomputable def param {m : SimplexCategoryᵒᵖ} (a : (Δ[1] : SSet.{u}).obj m) :
    C(m.unop.toTopObj, unitInterval) :=
  ⟨fun p => SimplexCategory.toTopObjOneHomeo
    (SimplexCategory.toTopMap (SSet.stdSimplex.objEquiv a) p),
    SimplexCategory.toTopObjOneHomeo.continuous.comp (SimplexCategory.continuous_toTopMap _)⟩

theorem toTopMap_comp {a b c : SimplexCategory} (f : a ⟶ b) (g : b ⟶ c) (p : a.toTopObj) :
    SimplexCategory.toTopMap (f ≫ g) p =
      SimplexCategory.toTopMap g (SimplexCategory.toTopMap f p) :=
  ConcreteCategory.congr_hom (SimplexCategory.toTop₀.map_comp f g) p

theorem param_map {m m' : SimplexCategoryᵒᵖ} (θ : m ⟶ m') (a : (Δ[1] : SSet.{u}).obj m)
    (p : m'.unop.toTopObj) :
    param ((Δ[1] : SSet.{u}).map θ a) p = param a (SimplexCategory.toTopMap θ.unop p) :=
  congrArg SimplexCategory.toTopObjOneHomeo (toTopMap_comp θ.unop (SSet.stdSimplex.objEquiv a) p)

theorem param_const (e : Fin 2) (m : SimplexCategoryᵒᵖ) (p : m.unop.toTopObj) :
    param (SSet.stdSimplex.const 1 e m : (Δ[1] : SSet.{u}).obj m) p = if e = 0 then 1 else 0 := by
  classical
  refine Subtype.ext ?_
  change ((SimplexCategory.toTopMap _ p 0 : NNReal) : ℝ) = _
  rw [SimplexCategory.coe_toTopMap]
  have h : ∑ i, p i = 1 := p.2
  fin_cases e
  · refine (congrArg NNReal.toReal (Eq.trans ?_ h)).trans (by simp)
    exact Finset.sum_congr (Finset.filter_true_of_mem fun _ _ => rfl) fun _ _ => rfl
  · refine (congrArg NNReal.toReal (Eq.trans ?_ (Finset.sum_empty (f := fun i => p i)))).trans (by simp)
    exact Finset.sum_congr (Finset.filter_false_of_mem fun _ _ => (by decide : (1 : Fin 2) ≠ 0))
      fun _ _ => rfl

theorem toSSetObjEquiv_map {m m' : SimplexCategoryᵒᵖ} (θ : m ⟶ m') (s : (toSSet.obj X).obj m)
    (p : m'.unop.toTopObj) : toSSetObjEquiv X m' ((toSSet.obj X).map θ s) p =
      toSSetObjEquiv X m s (SimplexCategory.toTopMap θ.unop p) := rfl

theorem toSSetObjEquiv_app (f : X ⟶ Y) {m : SimplexCategoryᵒᵖ} (s : (toSSet.obj X).obj m) :
    toSSetObjEquiv Y m ((toSSet.map f).app m s) = f.hom.comp (toSSetObjEquiv X m s) := rfl

/-- A homotopy of continuous maps gives a homotopy of maps of singular simplicial sets. -/
noncomputable def singHomotopy {f g : C(X, Y)} (F : f.Homotopy g) :
    toSSet.obj X ⊗ Δ[1] ⟶ toSSet.obj Y where
  app m x := (toSSetObjEquiv Y m).symm
    (F.toContinuousMap.comp ((param x.2).prodMk (toSSetObjEquiv X m x.1)))
  naturality m m' θ := by
    funext x
    apply (toSSetObjEquiv Y m').injective
    refine ContinuousMap.ext fun p => ?_
    refine (congrArg (fun h => (h : C(_, Y)) p) ((toSSetObjEquiv Y m').apply_symm_apply _)).trans ?_
    refine Eq.trans ?_ (toSSetObjEquiv_map θ _ p).symm
    refine Eq.trans ?_ (congrArg (fun h => (h : C(_, Y)) (SimplexCategory.toTopMap θ.unop p))
      ((toSSetObjEquiv Y m).apply_symm_apply _)).symm
    exact congrArg (fun t => F (t, toSSetObjEquiv X m x.1 (SimplexCategory.toTopMap θ.unop p)))
      (param_map θ x.2 p)

theorem cylinderEnd_singHomotopy {f g : X ⟶ Y} (F : f.hom.Homotopy g.hom) :
    SSet.cylinderEnd _ 0 ≫ singHomotopy F = toSSet.map g ∧
      SSet.cylinderEnd _ 1 ≫ singHomotopy F = toSSet.map f := by
  constructor <;>
  · ext m x
    apply (toSSetObjEquiv Y m).injective
    refine ContinuousMap.ext fun p => ?_
    refine (congrArg (fun h => (h : C(_, Y)) p) ((toSSetObjEquiv Y m).apply_symm_apply _)).trans ?_
    refine (congrArg (fun t => F (t, toSSetObjEquiv X m x p)) (param_const _ m p)).trans ?_
    first
    | exact F.apply_one _
    | exact F.apply_zero _

/-- **Homotopy invariance of singular homology.** -/
theorem homologyMap_eq_of_homotopic {f g : X ⟶ Y} (h : f.hom.Homotopic g.hom) (n : ℕ) :
    HomologicalComplex.homologyMap ((chains k).map f) n =
      HomologicalComplex.homologyMap ((chains k).map g) n := by
  obtain ⟨F⟩ := h
  obtain ⟨a, b⟩ := cylinderEnd_singHomotopy F
  have := SSet.homologyMap_eq_of_homotopy (k := k) (singHomotopy F) n
  rw [a, b] at this
  exact this.symm

/-- A map with a homotopy inverse is an isomorphism on singular homology. -/
theorem isIso_homologyMap_of_homotopic (f : X ⟶ Y) (g : Y ⟶ X)
    (hfg : (f ≫ g).hom.Homotopic (𝟙 X : X ⟶ X).hom) (hgf : (g ≫ f).hom.Homotopic (𝟙 Y : Y ⟶ Y).hom)
    (n : ℕ) : IsIso (HomologicalComplex.homologyMap ((chains k).map f) n) := by
  refine ⟨HomologicalComplex.homologyMap ((chains k).map g) n, ?_, ?_⟩
  · rw [← HomologicalComplex.homologyMap_comp, ← Functor.map_comp, homologyMap_eq_of_homotopic hfg,
      CategoryTheory.Functor.map_id, HomologicalComplex.homologyMap_id]
  · rw [← HomologicalComplex.homologyMap_comp, ← Functor.map_comp, homologyMap_eq_of_homotopic hgf,
      CategoryTheory.Functor.map_id, HomologicalComplex.homologyMap_id]

end TopCat
