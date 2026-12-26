import MathlibExt.SimplicialChains
import MathlibExt.ChainKunneth
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.TensorProduct.Basis

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Eilenberg-Zilber theorem

For simplicial sets `K` and `L` and a commutative ring `k`, the chains of the product `K ⊗ L` and
the
tensor product of the chains of `K` and of `L` have the same homology, by natural chain maps both
ways whose composites are the identity on homology.

The proof is by acyclic models on pairs of simplicial sets: the chains of the product are free on
the models `(Δ[n], Δ[n])`, the tensor product of chains is free on the models `(Δ[p], Δ[q])` with
`p + q = n`, and both are exact in positive degrees on every pair of standard simplices.

Reference: S. Eilenberg and J. A. Zilber, *On products of complexes*, Amer. J. Math. 75 (1953);
S. Eilenberg and S. Mac Lane, *Acyclic models*, Amer. J. Math. 75 (1953).
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct

universe u

namespace SSet.EZ

variable (k : Type u) [CommRing k]

/-- The chains of the product, as a functor of the pair. -/
noncomputable def prodChains : SSet.{u} × SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ :=
  MonoidalCategory.tensor SSet.{u} ⋙ chains k

/-- The tensor product of the chains, as a functor of the pair. -/
noncomputable def tensorChains : SSet.{u} × SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ where
  obj X := ChainTensor.complex ((chains k).obj X.1) ((chains k).obj X.2)
  map f := ChainTensor.map ((chains k).map f.1) ((chains k).map f.2)
  map_id X := by
    change ChainTensor.map ((chains k).map (𝟙 X.1)) ((chains k).map (𝟙 X.2)) = _
    rw [CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id, ChainTensor.map_id]
  map_comp f g := by
    change ChainTensor.map ((chains k).map (f.1 ≫ g.1)) ((chains k).map (f.2 ≫ g.2)) = _
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ChainTensor.map_comp]

variable {k}

/-- Morphisms from a pair of standard simplices are pairs of simplices. -/
def pairEquiv (p q : ℕ) (X : SSet.{u} × SSet.{u}) :
    (((Δ[p] : SSet.{u}), (Δ[q] : SSet.{u})) ⟶ X) ≃ X.1 _⦋p⦌ × X.2 _⦋q⦌ :=
  yonedaEquiv.prodCongr yonedaEquiv

/-- The generator `(ι, ι)` of the chains of `Δ[n] ⊗ Δ[n]` in degree `n`. -/
noncomputable def prodGen (n : ℕ) :
    ((prodChains k).obj ((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u}))).X n :=
  single (K := (Δ[n] : SSet.{u}) ⊗ Δ[n]) (yonedaEquiv (𝟙 _), yonedaEquiv (𝟙 _))

variable (k) in
/-- The chains of the product are free on the models `(Δ[n], Δ[n])`. -/
noncomputable def prodFree (n : ℕ) :
    AcyclicModels.FreeOnFamily (AcyclicModels.deg (prodChains k) n)
      (fun _ : PUnit.{u + 1} => ((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u}))) where
  gen _ := prodGen n
  basis X := (chainsBasis (X.1 ⊗ X.2) n).reindex
    ((Equiv.uniqueSigma fun _ : PUnit.{u + 1} => (((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u})) ⟶ X)).trans
      (pairEquiv n n X)).symm
  basis_apply X i f := by
    erw [Module.Basis.reindex_apply, Equiv.symm_symm, chainsBasis_apply]
    exact (chains_map_single (k := k) (f.1 ⊗ₘ f.2) (n := n)
      (yonedaEquiv (𝟙 Δ[n]), yonedaEquiv (𝟙 Δ[n]))).symm

/-- The generator `ι ⊗ ι` of the tensor product of chains of `Δ[p]` and `Δ[q]`. -/
noncomputable def tensorGen {n : ℕ} (pq : ChainTensor.Pair n) :
    ((tensorChains k).obj ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u}))).X n :=
  ChainTensor.ins _ _ pq.1.1 pq.1.2 (ChainTensor.sum_eq pq)
    (single (yonedaEquiv (𝟙 _)) ⊗ₜ single (yonedaEquiv (𝟙 _)))

variable (k) in
/-- The tensor product of chains is free on the models `(Δ[p], Δ[q])` with `p + q = n`. -/
noncomputable def tensorFree (n : ℕ) :
    AcyclicModels.FreeOnFamily (AcyclicModels.deg (tensorChains k) n)
      (fun pq : ChainTensor.Pair n => ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u}))) where
  gen pq := tensorGen pq
  basis X := (Pi.basis fun pq : ChainTensor.Pair n =>
      (chainsBasis X.1 pq.1.1).tensorProduct (chainsBasis X.2 pq.1.2)).reindex
    (Equiv.sigmaCongrRight fun pq : ChainTensor.Pair n => pairEquiv pq.1.1 pq.1.2 X).symm
  basis_apply X pq f := by
    erw [Module.Basis.reindex_apply, Equiv.symm_symm, Pi.basis_apply]
    simp only [Equiv.sigmaCongrRight_apply, pairEquiv, Equiv.prodCongr_apply, Prod.map_fst,
      Prod.map_snd]
    erw [Module.Basis.tensorProduct_apply, chainsBasis_apply,
      chainsBasis_apply]
    change _ = ChainTensor.mapAux ((chains k).map f.1) ((chains k).map f.2) n (tensorGen pq)
    rw [tensorGen, ChainTensor.mapAux_ins, TensorProduct.map_tmul]
    erw [chains_map_single, chains_map_single]
    rfl

/-! ## Exactness on the models -/

theorem prodChains_exact (a b n : ℕ)
    (z : ((prodChains k).obj ((Δ[a] : SSet.{u}), (Δ[b] : SSet.{u}))).X (n + 1))
    (hz : ((prodChains k).obj ((Δ[a] : SSet.{u}), (Δ[b] : SSet.{u}))).d (n + 1) n z = 0) :
    ∃ w, ((prodChains k).obj ((Δ[a] : SSet.{u}), (Δ[b] : SSet.{u}))).d (n + 2) (n + 1) w = z :=
  ((stdSimplexCone a).prod (stdSimplexCone b)).exact n z hz

section ConeMap

variable {K : SSet.{u}} (c : Cone K)

theorem lmap_single {L : SSet.{u}} {n m : ℕ} (g : K _⦋n⦌ → L _⦋m⦌) (x : K _⦋n⦌) :
    Finsupp.lmapDomain k k g (single x) = single (k := k) (g x) :=
  Finsupp.mapDomain_single

/-- The components of the map collapsing the chains onto the vertex of a cone. -/
noncomputable def coneMapF : ∀ n, ((chains k).obj K).X n ⟶ ((chains k).obj K).X n
  | 0 => ModuleCat.ofHom (Finsupp.lmapDomain k k fun _ => c.pt)
  | _ + 1 => 0

variable (k) in
/-- The chain map collapsing the chains onto the vertex of a cone. -/
noncomputable def coneMap : (chains k).obj K ⟶ (chains k).obj K where
  f := coneMapF c
  comm' := by
    rintro _ j rfl
    cases j with
    | zero =>
      rw [show coneMapF c (0 + 1) = 0 from rfl, CategoryTheory.Limits.zero_comp]
      refine ModuleCat.hom_ext ((chainsBasis K 1).ext fun x => ?_)
      rw [chainsBasis_apply]
      change (0 : ((chains k).obj K).X 0) =
        Finsupp.lmapDomain k k (fun _ => c.pt) (((chains k).obj K).d 1 0 (single x))
      rw [chains_d_single, map_sum, Fin.sum_univ_two, map_zsmul, map_zsmul, lmap_single,
        lmap_single]
      simp only [Fin.val_zero, Fin.val_one, pow_zero, pow_one, one_smul, neg_smul]
      exact (add_neg_cancel _).symm
    | succ m =>
      rw [show coneMapF c (m + 1 + 1) = 0 from rfl, show coneMapF c (m + 1) = 0 from rfl,
        CategoryTheory.Limits.zero_comp, CategoryTheory.Limits.comp_zero]

theorem coneMap_succ (n : ℕ) : (coneMap k c).f (n + 1) = 0 := rfl

theorem coneHtpy_zero : (𝟙 ((chains k).obj K) : _ ⟶ _).f 0 - (coneMap k c).f 0 =
    ModuleCat.ofHom (c.h k 0) ≫ ((chains k).obj K).d 1 0 := by
  refine ModuleCat.hom_ext ((chainsBasis K 0).ext fun x => ?_)
  rw [chainsBasis_apply, ModuleCat.hom_sub, LinearMap.sub_apply]
  have h1 : ((coneMap k c).f 0).hom (single x) = single c.pt := lmap_single _ _
  rw [h1]
  exact (c.d_h_single x).symm

theorem coneHtpy_succ (n : ℕ) : (𝟙 ((chains k).obj K) : _ ⟶ _).f (n + 1) - (coneMap k c).f (n + 1) =
    ModuleCat.ofHom (c.h k (n + 1)) ≫ ((chains k).obj K).d (n + 2) (n + 1) +
      ((chains k).obj K).d (n + 1) n ≫ ModuleCat.ofHom (c.h k n) := by
  refine ModuleCat.hom_ext (LinearMap.ext fun z => ?_)
  rw [coneMap_succ, sub_zero, ModuleCat.hom_add, LinearMap.add_apply]
  exact (c.d_h n z).symm

end ConeMap

end SSet.EZ

namespace ChainTensor

variable {k : Type u} [CommRing k] {C D C' D' : ChainComplex (ModuleCat.{u} k) ℕ}

theorem map_f_succ_eq_zero (f : C ⟶ C') (g : D ⟶ D') (hf : ∀ p, f.f (p + 1) = 0)
    (hg : ∀ q, g.f (q + 1) = 0) (n : ℕ) : (map f g).f (n + 1) = 0 := by
  refine ModuleCat.hom_ext (LinearMap.ext fun x => get_ext C' D' fun p q h => ?_)
  change get C' D' p q h (mapAux f g (n + 1) x) = get C' D' p q h 0
  rw [get_mapAux, map_zero]
  cases p with
  | succ a =>
    have : fl f (a + 1) = 0 := by rw [fl, hf]; rfl
    rw [this, TensorProduct.map_zero_left, LinearMap.zero_apply]
  | zero =>
    obtain ⟨b, rfl⟩ : ∃ b, q = b + 1 := ⟨n, by omega⟩
    have : fl g (b + 1) = 0 := by rw [fl, hg]; rfl
    rw [this, TensorProduct.map_zero_right, LinearMap.zero_apply]

theorem homologyMap_eq_zero_of_f {A B : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (n : ℕ)
    (h : f.f n = 0) : HomologicalComplex.homologyMap f n = 0 := by
  refine ModuleCat.hom_ext (ext_cls fun z => ?_)
  rw [homologyMap_cls]
  have : (⟨(f.f n).hom z, f_mem_Z f z⟩ : Z B n) = 0 :=
    Subtype.ext (by change (f.f n).hom z = 0; rw [h]; rfl)
  rw [this, map_zero]
  rfl

end ChainTensor

namespace SSet.EZ

variable {k : Type u} [CommRing k]

/-- The tensor product of the chains of two cones is exact in positive degrees. -/
theorem tensor_exact {K L : SSet.{u}} (c : Cone K) (c' : Cone L) (n : ℕ)
    (z : (ChainTensor.complex ((chains k).obj K) ((chains k).obj L)).X (n + 1))
    (hz : (ChainTensor.complex ((chains k).obj K) ((chains k).obj L)).d (n + 1) n z = 0) :
    ∃ w, (ChainTensor.complex ((chains k).obj K) ((chains k).obj L)).d (n + 2) (n + 1) w = z := by
  have hzZ :
      z ∈ ChainTensor.Z (ChainTensor.complex ((chains k).obj K) ((chains k).obj L)) (n + 1) :=
    (ChainTensor.mem_Z_succ z).2 hz
  have e : HomologicalComplex.homologyMap
      (𝟙 (ChainTensor.complex ((chains k).obj K) ((chains k).obj L))) (n + 1) = 0 := by
    rw [← ChainTensor.map_id, ChainTensor.homologyMap_map_left (f := 𝟙 _) (f' := coneMap k c)
      (Hc := fun n => ModuleCat.ofHom (c.h k n)) (𝟙 _) (coneHtpy_zero c) (coneHtpy_succ c),
      ChainTensor.homologyMap_map_right (g := 𝟙 _) (g' := coneMap k c')
      (Hd := fun n => ModuleCat.ofHom (c'.h k n)) (coneMap k c) (coneHtpy_zero c')
      (coneHtpy_succ c')]
    exact ChainTensor.homologyMap_eq_zero_of_f _ _
      (ChainTensor.map_f_succ_eq_zero _ _ (coneMap_succ c) (coneMap_succ c') n)
  have h0 : ChainTensor.cls _ (n + 1) ⟨z, hzZ⟩ = 0 := by
    have := congrArg (fun φ => ModuleCat.Hom.hom φ (ChainTensor.cls _ (n + 1) ⟨z, hzZ⟩)) e
    rw [HomologicalComplex.homologyMap_id] at this
    exact this
  obtain ⟨w, hw⟩ := ChainTensor.exists_of_cls_eq_zero _ h0
  exact ⟨w, hw.symm⟩

end SSet.EZ

namespace AcyclicModels.FreeOnFamily

variable {𝒞 : Type*} [Category 𝒞] {k : Type*} [Ring k] {S T : 𝒞 ⥤ ModuleCat k} {ι : Type*}
  {M : ι → 𝒞} (F : FreeOnFamily S M)

theorem desc_basis (t : ∀ i, T.obj (M i)) (X : 𝒞) (f : Σ i, M i ⟶ X) :
    (F.desc t).app X (F.basis X f) = T.map f.2 (t f.1) :=
  Module.Basis.constr_basis _ _ _ _

end AcyclicModels.FreeOnFamily

namespace SSet.EZ

variable {k : Type u} [CommRing k]

theorem prodFree_basis (n : ℕ) (X : SSet.{u} × SSet.{u}) (i : PUnit.{u + 1})
    (f : ((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u})) ⟶ X) :
    (prodFree k n).basis X ⟨i, f⟩ = single (K := X.1 ⊗ X.2) (yonedaEquiv f.1, yonedaEquiv f.2) := by
  erw [Module.Basis.reindex_apply, Equiv.symm_symm, chainsBasis_apply]
  rfl

theorem tensorFree_basis (n : ℕ) (X : SSet.{u} × SSet.{u}) (pq : ChainTensor.Pair n)
    (f : ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})) ⟶ X) :
    (tensorFree k n).basis X ⟨pq, f⟩ = ChainTensor.ins _ _ pq.1.1 pq.1.2 (ChainTensor.sum_eq pq)
      (single (yonedaEquiv f.1) ⊗ₜ single (yonedaEquiv f.2)) := by
  erw [Module.Basis.reindex_apply, Equiv.symm_symm, Pi.basis_apply]
  simp only [Equiv.sigmaCongrRight_apply, pairEquiv, Equiv.prodCongr_apply, Prod.map_fst,
    Prod.map_snd]
  erw [Module.Basis.tensorProduct_apply, chainsBasis_apply,
    chainsBasis_apply]
  rfl

/-- The vertex of `Δ[0]`. -/
theorem stdSimplex_zero_eq (x y : (Δ[0] : SSet.{u}) _⦋0⦌) : x = y :=
  DFunLike.ext _ _ fun _ => Subsingleton.elim (α := Fin 1) _ _

/-- The only pair `(0, 0)` of total degree `0`. -/
def pair₀ : ChainTensor.Pair 0 := ⟨(0, 0), by simp⟩

variable (k) in
/-- The Eilenberg-Zilber map in degree `0`: `(x, y) ↦ x ⊗ y`. -/
noncomputable def ez₀ : AcyclicModels.deg (prodChains k) 0 ⟶ AcyclicModels.deg (tensorChains k) 0 :=
  (prodFree k 0).desc fun _ => tensorGen pair₀

variable (k) in
/-- The Alexander-Whitney map in degree `0`: `x ⊗ y ↦ (x, y)`. -/
noncomputable def aw₀ : AcyclicModels.deg (tensorChains k) 0 ⟶ AcyclicModels.deg (prodChains k) 0 :=
  (tensorFree k 0).desc fun pq =>
    single (K := (Δ[pq.1.1] : SSet.{u}) ⊗ Δ[pq.1.2])
      (stdSimplex.const _ 0 _, stdSimplex.const _ 0 _)

theorem ez₀_single (X : SSet.{u} × SSet.{u}) (x : X.1 _⦋0⦌) (y : X.2 _⦋0⦌) :
    (ez₀ k).app X (single (K := X.1 ⊗ X.2) (x, y)) =
      ChainTensor.ins _ _ 0 0 rfl (single x ⊗ₜ single y) := by
  have e := prodFree_basis (k := k) 0 X PUnit.unit (yonedaEquiv.symm x, yonedaEquiv.symm y)
  simp only [Equiv.apply_symm_apply] at e
  rw [← e]
  erw [AcyclicModels.FreeOnFamily.desc_basis]
  erw [← (tensorFree k 0).basis_apply X pair₀ (yonedaEquiv.symm x, yonedaEquiv.symm y),
    tensorFree_basis]
  simp only [Equiv.apply_symm_apply]
  rfl

theorem aw₀_single (X : SSet.{u} × SSet.{u}) (x : X.1 _⦋0⦌) (y : X.2 _⦋0⦌) :
    (aw₀ k).app X (ChainTensor.ins _ _ 0 0 rfl (single x ⊗ₜ single y)) =
      single (K := X.1 ⊗ X.2) (x, y) := by
  have e := tensorFree_basis (k := k) 0 X pair₀ (yonedaEquiv.symm x, yonedaEquiv.symm y)
  simp only [Equiv.apply_symm_apply] at e
  erw [← e, AcyclicModels.FreeOnFamily.desc_basis]
  erw [chains_map_single]
  congr 1
  refine Prod.ext ?_ ?_
  · change (yonedaEquiv.symm x).app _ (stdSimplex.const 0 0 _) = x
    rw [stdSimplex_zero_eq (stdSimplex.const 0 0 _) (yonedaEquiv (𝟙 _)), ← yonedaEquiv_comp,
      Category.id_comp, Equiv.apply_symm_apply]
  · change (yonedaEquiv.symm y).app _ (stdSimplex.const 0 0 _) = y
    rw [stdSimplex_zero_eq (stdSimplex.const 0 0 _) (yonedaEquiv (𝟙 _)), ← yonedaEquiv_comp,
      Category.id_comp, Equiv.apply_symm_apply]

theorem ez₀_aw₀ : ((ez₀ k) ≫ (aw₀ k)).app ((Δ[0] : SSet.{u}), (Δ[0] : SSet.{u})) (prodGen 0) =
    prodGen 0 := by
  change (aw₀ k).app _ ((ez₀ k).app _ ((prodFree k 0).gen PUnit.unit)) = _
  rw [ez₀, AcyclicModels.FreeOnFamily.desc_gen]
  change ((tensorFree k 0).desc _).app _ ((tensorFree k 0).gen pair₀) = _
  rw [AcyclicModels.FreeOnFamily.desc_gen]
  exact congrArg (single (k := k)) (Prod.ext (stdSimplex_zero_eq _ _) (stdSimplex_zero_eq _ _))

theorem aw₀_ez₀ (pq : ChainTensor.Pair 0) :
    ((aw₀ k) ≫ (ez₀ k)).app ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})) (tensorGen pq) =
      tensorGen pq := by
  obtain ⟨⟨p, q⟩, h⟩ := pq
  obtain ⟨rfl, rfl⟩ : p = 0 ∧ q = 0 := by
    rw [Finset.mem_antidiagonal] at h
    omega
  change (ez₀ k).app _ ((aw₀ k).app _ ((tensorFree k 0).gen ⟨(0, 0), h⟩)) = _
  rw [aw₀, AcyclicModels.FreeOnFamily.desc_gen]
  have e : single (K := (Δ[0] : SSet.{u}) ⊗ Δ[0]) (k := k)
      (stdSimplex.const _ 0 _, stdSimplex.const _ 0 _) = (prodFree k 0).gen PUnit.unit :=
    congrArg (single (k := k)) (Prod.ext (stdSimplex_zero_eq _ _) (stdSimplex_zero_eq _ _))
  erw [e, ez₀, AcyclicModels.FreeOnFamily.desc_gen]
  rfl

/-- Two vertices of the tensor product of the chains of two cones are homologous. -/
theorem tensor_exists_d_eq {K L : SSet.{u}} (c : Cone K) (c' : Cone L) (x x' : K _⦋0⦌)
    (y y' : L _⦋0⦌) :
    ∃ w, (ChainTensor.complex ((chains k).obj K) ((chains k).obj L)).d 1 0 w =
      ChainTensor.ins _ _ 0 0 rfl (single x ⊗ₜ single y) -
        ChainTensor.ins _ _ 0 0 rfl (single x' ⊗ₜ single y') := by
  obtain ⟨w₁, hw₁⟩ := c.exists_d_eq (k := k) x x'
  obtain ⟨w₂, hw₂⟩ := c'.exists_d_eq (k := k) y y'
  refine ⟨ChainTensor.ins _ _ 1 0 rfl (w₁ ⊗ₜ single y) +
    ChainTensor.ins _ _ 0 1 rfl (single x' ⊗ₜ w₂), ?_⟩
  rw [map_add]
  erw [ChainTensor.complex_d]
  rw [ChainTensor.dAux_ins_left _ _ (rfl : 0 + 0 = 0) w₁ ⟨single y, ChainTensor.mem_Z_zero _⟩]
  erw [ChainTensor.complex_d]
  rw [ChainTensor.dAux_ins_right _ _ (rfl : 0 + 0 = 0) ⟨single x', ChainTensor.mem_Z_zero _⟩ w₂,
    pow_zero, one_smul]
  change ChainTensor.ins _ _ 0 0 rfl ((((chains k).obj K).d 1 0 w₁) ⊗ₜ single y) +
    ChainTensor.ins _ _ 0 0 rfl (single x' ⊗ₜ (((chains k).obj L).d 1 0 w₂)) = _
  rw [hw₁, hw₂, TensorProduct.sub_tmul, TensorProduct.tmul_sub, map_sub, map_sub]
  abel

theorem chains_d_one_single {K : SSet.{u}} (x : K _⦋1⦌) :
    ((chains k).obj K).d 1 0 (single x) = single (K.δ 0 x) - single (K.δ 1 x) := by
  erw [chains_d_single]
  rw [Fin.sum_univ_two]
  simp [sub_eq_add_neg]

/-- The degree-`0` Eilenberg-Zilber map sends boundaries of the generator to boundaries. -/
theorem ez_h₁ (i : PUnit.{u + 1}) : ∃ w, (AcyclicModels.bd (tensorChains k) 1 0).app
    ((Δ[1] : SSet.{u}), (Δ[1] : SSet.{u})) w =
      (AcyclicModels.bd (prodChains k) 1 0 ≫ ez₀ k).app _ ((prodFree k 1).gen i) := by
  obtain ⟨w, hw⟩ := tensor_exists_d_eq (k := k) (stdSimplexCone 1) (stdSimplexCone 1)
    (x := (Δ[1] : SSet.{u}).δ 0 (yonedaEquiv (𝟙 _)))
    (x' := (Δ[1] : SSet.{u}).δ 1 (yonedaEquiv (𝟙 _)))
    (y := (Δ[1] : SSet.{u}).δ 0 (yonedaEquiv (𝟙 _)))
    (y' := (Δ[1] : SSet.{u}).δ 1 (yonedaEquiv (𝟙 _)))
  refine ⟨w, hw.trans ?_⟩
  change _ = (ez₀ k).app _ (((prodChains k).obj _).d 1 0 (prodGen 1))
  rw [prodGen]
  erw [chains_d_one_single]
  rw [map_sub]
  erw [ez₀_single, ez₀_single]
  rfl

/-- The degree-`0` Alexander-Whitney map sends boundaries of the generators to boundaries. -/
theorem aw_h₁ (pq : ChainTensor.Pair 1) : ∃ w, (AcyclicModels.bd (prodChains k) 1 0).app
    ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})) w =
      (AcyclicModels.bd (tensorChains k) 1 0 ≫ aw₀ k).app _ ((tensorFree k 1).gen pq) := by
  obtain ⟨⟨p, q⟩, h⟩ := pq
  have hpq : p + q = 1 := Finset.mem_antidiagonal.1 h
  rcases (by omega : (p = 1 ∧ q = 0) ∨ (p = 0 ∧ q = 1)) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · obtain ⟨w, hw⟩ := ((stdSimplexCone 1).prod (stdSimplexCone 0)).exists_d_eq (k := k)
      (((Δ[1] : SSet.{u}).δ 0 (yonedaEquiv (𝟙 _))), yonedaEquiv (𝟙 _))
      (((Δ[1] : SSet.{u}).δ 1 (yonedaEquiv (𝟙 _))), yonedaEquiv (𝟙 _))
    refine ⟨w, hw.trans ?_⟩
    change _ = (aw₀ k).app _ (((tensorChains k).obj ((Δ[1] : SSet.{u}), (Δ[0] : SSet.{u}))).d 1 0
      (ChainTensor.ins _ _ 1 0 rfl (single (yonedaEquiv (𝟙 (Δ[1] : SSet.{u}))) ⊗ₜ
        single (yonedaEquiv (𝟙 (Δ[0] : SSet.{u}))))))
    erw [ChainTensor.complex_d]
    rw [ChainTensor.dAux_ins_left _ _ (rfl : 0 + 0 = 0) _ ⟨_, ChainTensor.mem_Z_zero _⟩]
    erw [chains_d_one_single]
    rw [TensorProduct.sub_tmul, map_sub, map_sub,
      aw₀_single (k := k) ((Δ[1] : SSet.{u}), (Δ[0] : SSet.{u})),
      aw₀_single (k := k) ((Δ[1] : SSet.{u}), (Δ[0] : SSet.{u}))]
  · obtain ⟨w, hw⟩ := ((stdSimplexCone 0).prod (stdSimplexCone 1)).exists_d_eq (k := k)
      (yonedaEquiv (𝟙 _), ((Δ[1] : SSet.{u}).δ 0 (yonedaEquiv (𝟙 _))))
      (yonedaEquiv (𝟙 _), ((Δ[1] : SSet.{u}).δ 1 (yonedaEquiv (𝟙 _))))
    refine ⟨w, hw.trans ?_⟩
    change _ = (aw₀ k).app _ (((tensorChains k).obj ((Δ[0] : SSet.{u}), (Δ[1] : SSet.{u}))).d 1 0
      (ChainTensor.ins _ _ 0 1 rfl (single (yonedaEquiv (𝟙 (Δ[0] : SSet.{u}))) ⊗ₜ
        single (yonedaEquiv (𝟙 (Δ[1] : SSet.{u}))))))
    erw [ChainTensor.complex_d]
    rw [ChainTensor.dAux_ins_right _ _ (rfl : 0 + 0 = 0) ⟨_, ChainTensor.mem_Z_zero _⟩ _,
      pow_zero, one_smul]
    erw [chains_d_one_single]
    rw [TensorProduct.tmul_sub, map_sub, map_sub,
      aw₀_single (k := k) ((Δ[0] : SSet.{u}), (Δ[1] : SSet.{u})),
      aw₀_single (k := k) ((Δ[0] : SSet.{u}), (Δ[1] : SSet.{u}))]

/-! ## The Eilenberg-Zilber theorem -/

variable (k) in
theorem prodExact : AcyclicModels.ExactOnModels
    (fun n (_ : PUnit.{u + 1}) => ((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u}))) (prodChains k) :=
  fun m _ n z hz => prodChains_exact m m n z hz

variable (k) in
theorem prodExact' : AcyclicModels.ExactOnModels
    (fun n (pq : ChainTensor.Pair n) => ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})))
      (prodChains k) :=
  fun _ pq n z hz => prodChains_exact pq.1.1 pq.1.2 n z hz

variable (k) in
theorem tensorExact : AcyclicModels.ExactOnModels
    (fun n (pq : ChainTensor.Pair n) => ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})))
      (tensorChains k) :=
  fun _ pq n z hz => tensor_exact (stdSimplexCone pq.1.1) (stdSimplexCone pq.1.2) n z hz

variable (k) in
theorem tensorExact' : AcyclicModels.ExactOnModels
    (fun n (_ : PUnit.{u + 1}) => ((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u}))) (tensorChains k) :=
  fun m _ n z hz => tensor_exact (stdSimplexCone m) (stdSimplexCone m) n z hz

variable (k) in
/-- **The Eilenberg-Zilber map** `C(K ⊗ L) ⟶ C(K) ⊗ C(L)`, natural in `K` and `L`. -/
noncomputable def ez : prodChains k ⟶ tensorChains k :=
  AcyclicModels.extend (fun n (_ : PUnit.{u + 1}) => ((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u})))
    (prodFree k) (ez₀ k) ez_h₁ (tensorExact' k)

variable (k) in
/-- **The Alexander-Whitney map** `C(K) ⊗ C(L) ⟶ C(K ⊗ L)`, natural in `K` and `L`. -/
noncomputable def aw : tensorChains k ⟶ prodChains k :=
  AcyclicModels.extend (fun n (pq : ChainTensor.Pair n) => ((Δ[pq.1.1] : SSet.{u}),
    (Δ[pq.1.2] : SSet.{u}))) (tensorFree k) (aw₀ k) aw_h₁ (prodExact' k)

theorem homologyMap_ez_aw (X : SSet.{u} × SSet.{u}) (n : ℕ) :
    HomologicalComplex.homologyMap ((ez k).app X ≫ (aw k).app X) n = 𝟙 _ := by
  have := AcyclicModels.homologyMap_eq_of_family
    (fun n (_ : PUnit.{u + 1}) => ((Δ[n] : SSet.{u}), (Δ[n] : SSet.{u}))) (prodFree k)
    (prodExact k) (ez k ≫ aw k) (𝟙 _) (fun _ => ⟨0, by
      rw [map_zero, eq_comm, sub_eq_zero]
      exact ez₀_aw₀⟩) X n
  rw [NatTrans.comp_app] at this
  rw [this, NatTrans.id_app, HomologicalComplex.homologyMap_id]

theorem homologyMap_aw_ez (X : SSet.{u} × SSet.{u}) (n : ℕ) :
    HomologicalComplex.homologyMap ((aw k).app X ≫ (ez k).app X) n = 𝟙 _ := by
  have := AcyclicModels.homologyMap_eq_of_family
    (fun n (pq : ChainTensor.Pair n) => ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})))
    (tensorFree k) (tensorExact k) (aw k ≫ ez k) (𝟙 _) (fun pq => ⟨0, by
      rw [map_zero, eq_comm, sub_eq_zero]
      exact aw₀_ez₀ pq⟩) X n
  rw [NatTrans.comp_app] at this
  rw [this, NatTrans.id_app, HomologicalComplex.homologyMap_id]

/-- **The Eilenberg-Zilber theorem.** The Eilenberg-Zilber map is an isomorphism on homology. -/
theorem homologyMap_ez_bijective (X : SSet.{u} × SSet.{u}) (n : ℕ) :
    Function.Bijective (HomologicalComplex.homologyMap ((ez k).app X) n) :=
  (ConcreteCategory.isIso_iff_bijective _).1
    ⟨⟨HomologicalComplex.homologyMap ((aw k).app X) n,
      by rw [← HomologicalComplex.homologyMap_comp, homologyMap_ez_aw],
      by rw [← HomologicalComplex.homologyMap_comp, homologyMap_aw_ez]⟩⟩

end SSet.EZ
