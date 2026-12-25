import MathlibExt.AcyclicModels
import Mathlib.Algebra.Category.ModuleCat.Adjunctions
import Mathlib.AlgebraicTopology.AlternatingFaceMapComplex
import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.AlgebraicTopology.SimplicialSet.Monoidal

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Chains of simplicial sets and homotopy invariance

* `SSet.chains k`: the complex of simplicial chains with coefficients in a ring `k`.
* `SSet.Cone`: a contraction of a simplicial set to a vertex by an extra degeneracy; then the chains
  are exact in positive degrees (`SSet.Cone.exact`).
* `SSet.homologyMap_eq_of_homotopy`: the two ends of a homotopy `K ⊗ Δ[1] ⟶ L` agree on homology.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace SSet

variable (k : Type u) [Ring k]

/-- The complex of simplicial chains. -/
noncomputable def chains : SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ :=
  (SimplicialObject.whiskering _ _).obj (ModuleCat.free k) ⋙
    AlgebraicTopology.alternatingFaceMapComplex _

variable {k}

/-- A simplex, as a chain. -/
noncomputable def single {K : SSet.{u}} {n : ℕ} (x : K _⦋n⦌) : ((chains k).obj K).X n :=
  Finsupp.single x (1 : k)

/-- The simplices are a basis of the chains. -/
noncomputable def chainsBasis (K : SSet.{u}) (n : ℕ) :
    Module.Basis (K _⦋n⦌) k (((chains k).obj K).X n) :=
  Module.Basis.ofRepr (LinearEquiv.refl k (K _⦋n⦌ →₀ k))

theorem chainsBasis_apply {K : SSet.{u}} {n : ℕ} (x : K _⦋n⦌) :
    chainsBasis (k := k) K n x = single x := rfl

/-- A submodule that contains the simplices contains all chains. -/
theorem mem_of_single {K : SSet.{u}} {n : ℕ} (S : Submodule k (((chains k).obj K).X n))
    (h : ∀ x : K _⦋n⦌, single x ∈ S) (z : ((chains k).obj K).X n) : z ∈ S := by
  have : S.mkQ = 0 := (chainsBasis K n).ext fun x => by
    rw [chainsBasis_apply]
    exact (Submodule.Quotient.mk_eq_zero S).mpr (h x)
  exact (Submodule.Quotient.mk_eq_zero S).mp (LinearMap.congr_fun this z)

theorem chains_map_single {K L : SSet.{u}} (f : K ⟶ L) {n : ℕ} (x : K _⦋n⦌) :
    ((chains k).map f).f n (single x) = single (f.app _ x) :=
  Finsupp.mapDomain_single

theorem chains_d_single {K : SSet.{u}} {n : ℕ} (x : K _⦋n + 1⦌) :
    ((chains k).obj K).d (n + 1) n (single x) =
      ∑ i : Fin (n + 2), (-1 : ℤ) ^ (i : ℕ) • single (K.δ i x) := by
  change ((AlgebraicTopology.AlternatingFaceMapComplex.obj
    (((SimplicialObject.whiskering _ _).obj (ModuleCat.free k)).obj K)).d (n + 1) n).hom _ = _
  rw [AlgebraicTopology.AlternatingFaceMapComplex.obj_d_eq]
  rw [ModuleCat.hom_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  have h {A B : ModuleCat.{u} k} (z : ℤ) (f : A ⟶ B) (a : A) : (z • f).hom a = z • f.hom a :=
    LinearMap.congr_fun (map_zsmul (ModuleCat.homAddEquiv (M := A) (N := B)) z f) a
  exact (h _ _ _).trans (congrArg _ Finsupp.mapDomain_single)

/-- The chains of degree `n` are free on the standard simplex. -/
noncomputable def chainsFree (n : ℕ) :
    AcyclicModels.FreeOn (AcyclicModels.deg (chains k) n) (Δ[n] : SSet.{u}) where
  gen := single (yonedaEquiv (𝟙 _))
  basis X := (chainsBasis X n).reindex yonedaEquiv.symm
  basis_apply X f := by
    refine (Module.Basis.reindex_apply _ _ _).trans ((chainsBasis_apply (k := k) _).trans ?_)
    refine Eq.trans ?_ (chains_map_single (k := k) f _).symm
    exact congrArg (single (k := k)) (by
      rw [← yonedaEquiv_comp, Category.id_comp, Equiv.symm_symm])

/-- A contraction of a simplicial set to a vertex: an extra degeneracy. -/
structure Cone (K : SSet.{u}) where
  /-- The vertex. -/
  pt : K _⦋0⦌
  /-- The extra degeneracy. -/
  s (n : ℕ) : K _⦋n⦌ → K _⦋n + 1⦌
  δ_zero (n : ℕ) (x : K _⦋n⦌) : K.δ 0 (s n x) = x
  δ_one (x : K _⦋0⦌) : K.δ 1 (s 0 x) = pt
  δ_succ (n : ℕ) (i : Fin (n + 2)) (x : K _⦋n + 1⦌) : K.δ i.succ (s (n + 1) x) = s n (K.δ i x)

namespace Cone

variable {K : SSet.{u}} (c : Cone K)

variable (k) in
/-- The extra degeneracy on chains. -/
noncomputable def h (n : ℕ) : ((chains k).obj K).X n →ₗ[k] ((chains k).obj K).X (n + 1) :=
  Finsupp.lmapDomain k k (c.s n)

theorem h_single {n : ℕ} (x : K _⦋n⦌) : c.h k n (single x) = single (c.s n x) :=
  Finsupp.mapDomain_single

theorem d_h (n : ℕ) (z : ((chains k).obj K).X (n + 1)) :
    ((chains k).obj K).d (n + 2) (n + 1) (c.h k (n + 1) z) +
      c.h k n (((chains k).obj K).d (n + 1) n z) = z := by
  have : (((chains k).obj K).d (n + 2) (n + 1)).hom ∘ₗ c.h k (n + 1) +
      c.h k n ∘ₗ (((chains k).obj K).d (n + 1) n).hom = LinearMap.id := by
    refine (chainsBasis K (n + 1)).ext fun x => ?_
    rw [chainsBasis_apply]
    change ((chains k).obj K).d (n + 2) (n + 1) (c.h k (n + 1) (single x)) +
      c.h k n (((chains k).obj K).d (n + 1) n (single x)) = single x
    rw [h_single, chains_d_single, chains_d_single, map_sum, Fin.sum_univ_succ, c.δ_zero]
    simp only [map_zsmul, h_single, c.δ_succ, Fin.val_zero, pow_zero, one_smul, Fin.val_succ,
      pow_succ, mul_neg, mul_one, neg_smul, Finset.sum_neg_distrib]
    exact neg_add_cancel_right _ _
  exact LinearMap.congr_fun this z

include c in
/-- The chains of a contractible simplicial set are exact in positive degrees. -/
theorem exact (n : ℕ) (z : ((chains k).obj K).X (n + 1))
    (hz : ((chains k).obj K).d (n + 1) n z = 0) :
    ∃ w, ((chains k).obj K).d (n + 2) (n + 1) w = z :=
  ⟨c.h k (n + 1) z, by simpa [hz] using c.d_h n z⟩

theorem d_h_single (x : K _⦋0⦌) :
    ((chains k).obj K).d 1 0 (c.h k 0 (single x)) = single x - single c.pt := by
  rw [h_single, chains_d_single, Fin.sum_univ_two, c.δ_zero, c.δ_one]
  simp [sub_eq_add_neg]

include c in
/-- Two vertices of a contractible simplicial set are homologous. -/
theorem exists_d_eq (x y : K _⦋0⦌) : ∃ w, ((chains k).obj K).d 1 0 w = single x - single y := by
  exact ⟨c.h k 0 (single x) - c.h k 0 (single y), by
    rw [map_sub, d_h_single, d_h_single]; abel⟩

/-- The product of two contractions. -/
def prod {L : SSet.{u}} (c : Cone K) (c' : Cone L) : Cone (K ⊗ L) where
  pt := (c.pt, c'.pt)
  s n x := (c.s n x.1, c'.s n x.2)
  δ_zero n x := Prod.ext (c.δ_zero n x.1) (c'.δ_zero n x.2)
  δ_one x := Prod.ext (c.δ_one x.1) (c'.δ_one x.2)
  δ_succ n i x := Prod.ext (c.δ_succ n i x.1) (c'.δ_succ n i x.2)

end Cone

/-- The standard simplex contracts to its first vertex. -/
def stdSimplexCone (m : ℕ) : Cone (Δ[m] : SSet.{u}) where
  pt := stdSimplex.const m 0 _
  s n x := stdSimplex.objMk ⟨Fin.cons 0 x, by
      intro a b hab
      induction a using Fin.cases with
      | zero => exact Fin.zero_le _
      | succ a =>
        induction b using Fin.cases with
        | zero => simp at hab
        | succ b => exact stdSimplex.monotone_apply x (Fin.succ_le_succ_iff.mp hab)⟩
  δ_zero n x := DFunLike.ext _ _ fun i => rfl
  δ_one x := DFunLike.ext _ _ fun i => by fin_cases i; rfl
  δ_succ n i x := DFunLike.ext _ _ fun j => by
    induction j using Fin.cases with
    | zero =>
      change Fin.cons (α := fun _ => Fin (m + 1)) 0 x (i.succ.succAbove 0) = 0
      rw [Fin.succ_succAbove_zero, Fin.cons_zero]
    | succ j =>
      change Fin.cons (α := fun _ => Fin (m + 1)) 0 x (i.succ.succAbove j.succ) = x (i.succAbove j)
      rw [Fin.succ_succAbove_succ, Fin.cons_succ]

/-- The end of the cylinder `K ⊗ Δ[1]` at a vertex of `Δ[1]`. -/
def cylinderEnd (K : SSet.{u}) (e : Fin 2) : K ⟶ K ⊗ Δ[1] where
  app n := TypeCat.ofHom fun x => (x, stdSimplex.const 1 e n)

/-- The two ends of the cylinder agree on homology. -/
theorem homologyMap_cylinderEnd (K : SSet.{u}) (n : ℕ) :
    HomologicalComplex.homologyMap ((chains k).map (cylinderEnd K 0)) n =
      HomologicalComplex.homologyMap ((chains k).map (cylinderEnd K 1)) n := by
  let T : SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ := tensorRight Δ[1] ⋙ chains k
  let j (e : Fin 2) : chains k ⟶ T :=
    { app := fun K => (chains k).map (cylinderEnd K e)
      naturality := fun K L f => ((chains k).map_comp _ _).symm.trans
        ((chains k).map_comp (cylinderEnd K e) (f ▷ Δ[1])) }
  have c (n : ℕ) := (stdSimplexCone.{u} n).prod (stdSimplexCone.{u} 1)
  rw [← sub_eq_zero, ← HomologicalComplex.homologyMap_sub]
  refine AcyclicModels.homologyMap_eq_zero (S := chains k) (T := T) (fun n => Δ[n]) chainsFree
    (j 0 - j 1) ?_ (fun n z hz => (c (n + 1)).exact n z hz) K n
  obtain ⟨w, hw⟩ := (c 0).exists_d_eq (k := k)
    ((cylinderEnd Δ[0] 0).app _ (yonedaEquiv (𝟙 _))) ((cylinderEnd Δ[0] 1).app _ (yonedaEquiv (𝟙 _)))
  refine ⟨w, hw.trans ?_⟩
  exact (congrArg₂ (· - ·) (chains_map_single _ _) (chains_map_single _ _)).symm

/-- **Homotopy invariance.** The two ends of a homotopy agree on homology. -/
theorem homologyMap_eq_of_homotopy {K L : SSet.{u}} (H : K ⊗ Δ[1] ⟶ L) (n : ℕ) :
    HomologicalComplex.homologyMap ((chains k).map (cylinderEnd K 0 ≫ H)) n =
      HomologicalComplex.homologyMap ((chains k).map (cylinderEnd K 1 ≫ H)) n := by
  simp only [Functor.map_comp, HomologicalComplex.homologyMap_comp, homologyMap_cylinderEnd]

end SSet
