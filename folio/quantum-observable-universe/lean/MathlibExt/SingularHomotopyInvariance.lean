import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Topology.Homotopy.Basic
import MathlibExt.SimplicialHomotopyChain
import QOU.Transcendental.MathlibExt.TopologicalSimplex

/-!
# Singular homology is homotopy invariant

Homotopic maps `f₀ f₁ : X → Y` of topological spaces induce chain homotopic maps of singular
chain complexes, with coefficients in any object of any preadditive category with coproducts
(`singularChainComplex_homotopy`), and hence the same map on singular homology
(`singularHomology_map_eq`).

**Why.** Let `F : I × X → Y` be a homotopy. The prism `Δⁿ × I` is the union of the `n + 1`
simplices `[v_0, …, v_j, w_j, …, w_n]`, where `v_k = (e_k, 0)` and `w_k = (e_k, 1)`. On the
`j`-th one, a point with barycentric coordinates `t` lies over `σ_j t ∈ Δⁿ`, where the
degeneracy `σ_j` merges the coordinates `j` and `j + 1`, at time `θ_j t = t_0 + ⋯ + t_j`, where
`θ_j : [n+1] → [1]` sends `k` to `0` for `k ≤ j` and to `1` otherwise. So a singular simplex `σ`
of `X` gives the singular `(n+1)`-simplex `h_j σ = F ∘ (θ_j, σ ∘ σ_j)` of `Y`. The face identities
of a simplicial homotopy (`MathlibExt.SimplicialHomotopyChain.SimplicialHomotopy`) for these maps
are identities between morphisms of the simplex category: those for `σ_j` are the cosimplicial
identities, and those for `θ_j` are checked on vertices. The chain homotopy then comes from
`SimplicialHomotopy.homotopy`.
-/

set_option autoImplicit false

universe u

noncomputable section

namespace MathlibExt.SingularHomotopyInvariance

open CategoryTheory SimplexCategory Simplicial Opposite unitInterval

/-- `θ_j : [n+1] → [1]`, sending `k` to `0` for `k ≤ j` and to `1` otherwise. -/
def theta (n : ℕ) (j : Fin (n + 1)) : ⦋n + 1⦌ ⟶ ⦋1⦌ :=
  mkHom ⟨fun k => if (k : ℕ) ≤ j then 0 else 1, fun a b hab => by
    dsimp only
    have : (a : ℕ) ≤ b := hab
    split_ifs <;> (first | (exact le_rfl) | omega | (exact Fin.zero_le _))⟩

theorem theta_apply (n : ℕ) (j : Fin (n + 1)) (k : Fin (n + 2)) :
    ((theta n j).toOrderHom k : ℕ) = if (k : ℕ) ≤ j then 0 else 1 := by
  show ((if (k : ℕ) ≤ j then (0 : Fin 2) else 1 : Fin 2) : ℕ) = _
  split_ifs <;> rfl

/-- Two morphisms to `[1]` agree when they agree on every vertex. -/
theorem hom_one_ext {m : ℕ} (f g : ⦋m⦌ ⟶ ⦋1⦌)
    (h : ∀ k : Fin (m + 1), (f.toOrderHom k : ℕ) = g.toOrderHom k) : f = g := by
  ext k : 3
  exact Fin.ext (h k)

theorem delta_apply {n : ℕ} (i : Fin (n + 2)) (k : Fin (n + 1)) :
    ((δ i).toOrderHom k : ℕ) = if (k : ℕ) < i then (k : ℕ) else (k : ℕ) + 1 := by
  show ((i.succAbove k : Fin (n + 2)) : ℕ) = _
  split_ifs with h
  · rw [Fin.succAbove_of_castSucc_lt _ _ (by simpa [Fin.lt_def] using h)]; rfl
  · rw [Fin.succAbove_of_le_castSucc _ _ (by simpa [Fin.le_iff_val_le_val] using h)]; rfl

theorem const_apply (m : ℕ) (e : Fin 2) (k : Fin (m + 1)) :
    ((const ⦋m⦌ ⦋1⦌ e).toOrderHom k : ℕ) = e := rfl

theorem delta_zero_theta_zero (n : ℕ) : δ 0 ≫ theta n 0 = const ⦋n⦌ ⦋1⦌ 1 := by
  refine hom_one_ext _ _ fun k => ?_
  rw [comp_toOrderHom, OrderHom.comp_coe, Function.comp_apply, theta_apply, delta_apply,
    const_apply]
  simp

theorem delta_last_theta_last (n : ℕ) :
    δ (Fin.last (n + 1)) ≫ theta n (Fin.last n) = const ⦋n⦌ ⦋1⦌ 0 := by
  refine hom_one_ext _ _ fun k => ?_
  rw [comp_toOrderHom, OrderHom.comp_coe, Function.comp_apply, theta_apply, delta_apply,
    const_apply]
  have := k.2
  simp only [Fin.val_last]
  split_ifs <;> first | rfl | omega

theorem delta_theta_succ (n : ℕ) (j : Fin n) :
    δ j.succ.castSucc ≫ theta n j.succ = δ j.succ.castSucc ≫ theta n j.castSucc := by
  refine hom_one_ext _ _ fun k => ?_
  simp only [comp_toOrderHom, OrderHom.comp_coe, Function.comp_apply, theta_apply, delta_apply,
    Fin.val_castSucc, Fin.val_succ]
  split_ifs <;> first | rfl | omega

theorem delta_theta_lt (n : ℕ) (i : Fin (n + 2)) (j : Fin (n + 1)) (hij : (i : ℕ) ≤ j) :
    δ i.castSucc ≫ theta (n + 1) j.succ = theta n j := by
  refine hom_one_ext _ _ fun k => ?_
  simp only [comp_toOrderHom, OrderHom.comp_coe, Function.comp_apply, theta_apply, delta_apply,
    Fin.val_castSucc, Fin.val_succ]
  split_ifs <;> first | rfl | omega

theorem delta_theta_gt (n : ℕ) (i : Fin (n + 2)) (j : Fin (n + 1)) (hij : (j : ℕ) < i) :
    δ i.succ ≫ theta (n + 1) j.castSucc = theta n j := by
  refine hom_one_ext _ _ fun k => ?_
  simp only [comp_toOrderHom, OrderHom.comp_coe, Function.comp_apply, theta_apply, delta_apply,
    Fin.val_castSucc, Fin.val_succ]
  split_ifs <;> first | rfl | omega

theorem toTopMap_comp {a b c : SimplexCategory} (f : a ⟶ b) (g : b ⟶ c) (x : a.toTopObj) :
    toTopMap (f ≫ g) x = toTopMap g (toTopMap f x) :=
  SimplexCategory.toTopMap_comp f g x

theorem toTopMap_id (a : SimplexCategory) (x : a.toTopObj) : toTopMap (𝟙 a) x = x :=
  SimplexCategory.toTopMap_id a x

/-- The time coordinate `t ↦ t_0` of `Δ¹ ≅ I`, applied to the vertex `1`, is `0`. -/
theorem time_const_one (m : ℕ) (x : ⦋m⦌.toTopObj) :
    toTopObjOneHomeo (toTopMap (const ⦋m⦌ ⦋1⦌ 1) x) = 0 := by
  apply Subtype.ext
  rw [coe_toTopObjOneHomeo, coe_toTopMap, Set.Icc.coe_zero, NNReal.coe_eq_zero,
    Finset.sum_eq_zero]
  intro k hk
  have h1 : (1 : Fin 2) = 0 := (Finset.mem_filter.1 hk).2
  exact absurd h1 (by decide)

/-- The time coordinate of the vertex `0` is `1`. -/
theorem time_const_zero (m : ℕ) (x : ⦋m⦌.toTopObj) :
    toTopObjOneHomeo (toTopMap (const ⦋m⦌ ⦋1⦌ 0) x) = 1 := by
  apply Subtype.ext
  rw [coe_toTopObjOneHomeo, coe_toTopMap, Set.Icc.coe_one]
  refine (congrArg NNReal.toReal (Finset.sum_congr ?_ fun _ _ => rfl)).trans
    (congrArg NNReal.toReal x.2)
  exact Finset.filter_true_of_mem fun _ _ => rfl

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The prism map: `h_j σ = F ∘ (θ_j, σ ∘ σ_j)`. -/
def prism (F : C(I × X, Y)) (n : ℕ) (j : Fin (n + 1)) (σ' : C(⦋n⦌.toTopObj, X)) :
    C(⦋n + 1⦌.toTopObj, Y) :=
  F.comp (((toTopObjOneHomeo : C(⦋1⦌.toTopObj, I)).comp ⟨toTopMap (theta n j), by fun_prop⟩).prodMk
    (σ'.comp ⟨toTopMap (SimplexCategory.σ j), by fun_prop⟩))

theorem prism_comp {F : C(I × X, Y)} {n m : ℕ} (j : Fin (n + 1)) (σ' : C(⦋n⦌.toTopObj, X))
    (d : ⦋m⦌ ⟶ ⦋n + 1⦌) (t : ⦋m⦌.toTopObj) :
    prism F n j σ' (toTopMap d t) =
      F (toTopObjOneHomeo (toTopMap (d ≫ theta n j) t),
        σ' (toTopMap (d ≫ SimplexCategory.σ j) t)) := by
  simp [prism, toTopMap_comp]

section faces

variable {f₀ f₁ : C(X, Y)} (F : ContinuousMap.Homotopy f₀ f₁)

/-- `toTopMap` as a continuous map. -/
def tm {a b : SimplexCategory} (d : a ⟶ b) : C(a.toTopObj, b.toTopObj) := ⟨toTopMap d, by fun_prop⟩

theorem prism_face_zero (n : ℕ) (σ' : C(⦋n⦌.toTopObj, X)) :
    (prism F.toContinuousMap n 0 σ').comp (tm (δ 0)) = f₀.comp σ' := by
  ext t
  have hs : δ (0 : Fin (n + 2)) ≫ SimplexCategory.σ (0 : Fin (n + 1)) = 𝟙 _ :=
    δ_comp_σ_self' (by rfl)
  simp only [ContinuousMap.comp_apply, tm, ContinuousMap.coe_mk, prism_comp,
    delta_zero_theta_zero, hs, toTopMap_id, time_const_one]
  exact F.apply_zero _

theorem prism_face_last (n : ℕ) (σ' : C(⦋n⦌.toTopObj, X)) :
    (prism F.toContinuousMap n (Fin.last n) σ').comp (tm (δ (Fin.last (n + 1)))) = f₁.comp σ' := by
  ext t
  have hs : δ (Fin.last (n + 1)) ≫ SimplexCategory.σ (Fin.last n) = 𝟙 _ :=
    δ_comp_σ_succ' (by rfl)
  simp only [ContinuousMap.comp_apply, tm, ContinuousMap.coe_mk, prism_comp,
    delta_last_theta_last, hs, toTopMap_id, time_const_zero]
  exact F.apply_one _

theorem prism_face_succ (n : ℕ) (j : Fin n) (σ' : C(⦋n⦌.toTopObj, X)) :
    (prism F.toContinuousMap n j.succ σ').comp (tm (δ j.succ.castSucc)) =
      (prism F.toContinuousMap n j.castSucc σ').comp (tm (δ j.succ.castSucc)) := by
  ext t
  have h1 : δ j.succ.castSucc ≫ SimplexCategory.σ j.succ = 𝟙 _ := δ_comp_σ_self
  have h2 : δ j.succ.castSucc ≫ SimplexCategory.σ j.castSucc = 𝟙 _ :=
    δ_comp_σ_succ' (Fin.ext (by simp))
  simp only [ContinuousMap.comp_apply, tm, ContinuousMap.coe_mk, prism_comp, h1, h2,
    delta_theta_succ]

theorem prism_face_lt (n : ℕ) (i : Fin (n + 2)) (j : Fin (n + 1)) (hij : (i : ℕ) ≤ j)
    (σ' : C(⦋n + 1⦌.toTopObj, X)) :
    (prism F.toContinuousMap (n + 1) j.succ σ').comp (tm (δ i.castSucc)) =
      prism F.toContinuousMap n j (σ'.comp (tm (δ i))) := by
  ext t
  have h1 : δ i.castSucc ≫ SimplexCategory.σ j.succ = SimplexCategory.σ j ≫ δ i :=
    δ_comp_σ_of_le (Fin.le_iff_val_le_val.2 hij)
  change prism F.toContinuousMap (n + 1) j.succ σ' (toTopMap _ t) = _
  rw [prism_comp, h1, delta_theta_lt n i j hij]
  simp [prism, tm, toTopMap_comp]

theorem prism_face_gt (n : ℕ) (i : Fin (n + 2)) (j : Fin (n + 1)) (hij : (j : ℕ) < i)
    (σ' : C(⦋n + 1⦌.toTopObj, X)) :
    (prism F.toContinuousMap (n + 1) j.castSucc σ').comp (tm (δ i.succ)) =
      prism F.toContinuousMap n j (σ'.comp (tm (δ i))) := by
  ext t
  have h1 : δ i.succ ≫ SimplexCategory.σ j.castSucc = SimplexCategory.σ j ≫ δ i :=
    δ_comp_σ_of_gt (Fin.lt_def.2 hij)
  change prism F.toContinuousMap (n + 1) j.castSucc σ' (toTopMap _ t) = _
  rw [prism_comp, h1, delta_theta_gt n i j hij]
  simp [prism, tm, toTopMap_comp]

end faces

section sset

open TopCat

theorem toSSetObjEquiv_map (Z : TopCat) {a b : SimplexCategory} (d : a ⟶ b)
    (s : (toSSet.obj Z).obj (op b)) :
    toSSetCoordEquiv Z (op a) ((toSSet.obj Z).map d.op s) = (toSSetCoordEquiv Z (op b) s).comp (tm d) :=
  ContinuousMap.ext fun p => toSSetCoordEquiv_map d.op s p

theorem toSSetObjEquiv_map_app {Z W : TopCat} (φ : Z ⟶ W) (a : SimplexCategoryᵒᵖ)
    (s : (toSSet.obj Z).obj a) :
    toSSetCoordEquiv W a ((toSSet.map φ).app a s) = φ.hom.comp (toSSetCoordEquiv Z a s) :=
  rfl

variable {Z W : TopCat.{u}} {f₀ f₁ : Z ⟶ W}

/-- The prism maps on singular simplices, read through `toSSetCoordEquiv`. -/
def prismSSet (F : ContinuousMap.Homotopy f₀.hom f₁.hom) (n : ℕ) (j : Fin (n + 1)) :
    (toSSet.obj Z) _⦋n⦌ ⟶ (toSSet.obj W) _⦋n + 1⦌ :=
  TypeCat.ofHom fun s => (toSSetCoordEquiv W _).symm (prism F.toContinuousMap n j (toSSetCoordEquiv Z _ s))

theorem equiv_prismSSet_delta (F : ContinuousMap.Homotopy f₀.hom f₁.hom) (n m : ℕ) (j : Fin (n + 1))
    (d : ⦋m⦌ ⟶ ⦋n + 1⦌) (s : (toSSet.obj Z) _⦋n⦌) :
    toSSetCoordEquiv W (op ⦋m⦌) ((toSSet.obj W).map d.op (prismSSet F n j s)) =
      (prism F.toContinuousMap n j (toSSetCoordEquiv Z _ s)).comp (tm d) := by
  rw [toSSetObjEquiv_map]
  simp [prismSSet]

theorem equiv_prismSSet_map (F : ContinuousMap.Homotopy f₀.hom f₁.hom) (n : ℕ) {m : ℕ}
    (j : Fin (n + 1)) (d : ⦋n⦌ ⟶ ⦋m⦌) (s : (toSSet.obj Z) _⦋m⦌) :
    toSSetCoordEquiv W _ (prismSSet F n j ((toSSet.obj Z).map d.op s)) =
      prism F.toContinuousMap n j ((toSSetCoordEquiv Z _ s).comp (tm d)) := by
  rw [← toSSetObjEquiv_map]
  exact (toSSetCoordEquiv W _).apply_symm_apply _

/-- A homotopy `F` from `f₀` to `f₁` gives a simplicial homotopy between the induced maps of
singular simplicial sets. -/
def simplicialHomotopy (F : ContinuousMap.Homotopy f₀.hom f₁.hom) :
    SimplicialHomotopyChain.SimplicialHomotopy (toSSet.map f₀) (toSSet.map f₁) where
  h := prismSSet F
  face_zero n := by
    ext s
    apply (toSSetCoordEquiv W _).injective
    exact (equiv_prismSSet_delta F n n 0 (δ 0) s).trans (prism_face_zero F n _)
  face_last n := by
    ext s
    apply (toSSetCoordEquiv W _).injective
    exact (equiv_prismSSet_delta F n n _ (δ _) s).trans (prism_face_last F n _)
  face_succ n j := by
    ext s
    apply (toSSetCoordEquiv W _).injective
    exact (equiv_prismSSet_delta F n n _ (δ _) s).trans
      ((prism_face_succ F n j _).trans (equiv_prismSSet_delta F n n _ (δ _) s).symm)
  face_lt n i j hij := by
    ext s
    apply (toSSetCoordEquiv W _).injective
    refine (equiv_prismSSet_delta F (n + 1) (n + 1) _ (δ _) s).trans
      ((prism_face_lt F n i j hij _).trans ?_)
    exact (equiv_prismSSet_map F n j (δ i) s).symm
  face_gt n i j hij := by
    ext s
    apply (toSSetCoordEquiv W _).injective
    refine (equiv_prismSSet_delta F (n + 1) (n + 1) _ (δ _) s).trans
      ((prism_face_gt F n i j hij _).trans ?_)
    exact (equiv_prismSSet_map F n j (δ i) s).symm

end sset

section homology

open AlgebraicTopology Limits

variable (V : Type*) [Category V] [HasCoproducts.{u} V] [Preadditive V]
  {Z W : TopCat.{u}} {f₀ f₁ : Z ⟶ W}

/-- Homotopic maps induce chain homotopic maps of singular chain complexes, with coefficients in
any object `R` of a preadditive category with coproducts. -/
def singularChainComplex_homotopy (R : V) (F : ContinuousMap.Homotopy f₀.hom f₁.hom) :
    Homotopy (((singularChainComplexFunctor V).obj R).map f₀)
      (((singularChainComplexFunctor V).obj R).map f₁) :=
  ((simplicialHomotopy F).map (sigmaConst.obj R)).homotopy

variable [CategoryWithHomology V]

/-- Singular homology is homotopy invariant: homotopic maps induce the same map. -/
theorem singularHomology_map_eq (n : ℕ) (R : V) (F : ContinuousMap.Homotopy f₀.hom f₁.hom) :
    ((singularHomologyFunctor V n).obj R).map f₀ = ((singularHomologyFunctor V n).obj R).map f₁ :=
  (singularChainComplex_homotopy V R F).homologyMap_eq n

end homology

end MathlibExt.SingularHomotopyInvariance

end
