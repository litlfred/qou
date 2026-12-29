import MathlibExt.GroupKunneth

/-!
# The unit of the cross product

* `ChainTensor.inl`: the chain map `x ↦ x ⊗ w` for a chain `w` of degree `0`, and
  `ChainTensor.cross_tmul_cls`: the cross product with the class of `w` is the map it induces.
* `SSet.EZ.homologyMap_inl_aw`: for a contractible `L` with vertex `v`, the Alexander-Whitney map
  after `x ↦ x ⊗ v` agrees on homology with the map induced by `x ↦ (x, v)` (acyclic models).
* `groupHomology.cross_one`: `x × 1 = inl_* x` in group homology.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k] (C D : ChainComplex (ModuleCat.{u} k) ℕ)

/-- The components of `x ↦ x ⊗ w`. -/
noncomputable def inlAux (w : D.X 0) (n : ℕ) : C.X n →ₗ[k] X C D n :=
  ins C D n 0 (add_zero n) ∘ₗ (TensorProduct.mk k _ _).flip w

/-- The chain map `x ↦ x ⊗ w` for a chain `w` of degree `0`. -/
noncomputable def inl (w : D.X 0) : C ⟶ complex C D where
  f n := ModuleCat.ofHom (inlAux C D w n)
  comm' := by
    rintro _ j rfl
    refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
    change ((complex C D).d (j + 1) j).hom (ins C D (j + 1) 0 _ (x ⊗ₜ w)) =
      ins C D j 0 (add_zero j) (dl C j x ⊗ₜ w)
    rw [complex_d]
    exact dAux_ins_left C D (add_zero j) x ⟨w, mem_Z_zero w⟩

theorem inl_f (w : D.X 0) (n : ℕ) (x : C.X n) :
    ((inl C D w).f n).hom x = ins C D n 0 (add_zero n) (x ⊗ₜ w) := rfl

variable {C D}

theorem inl_naturality {C' D' : ChainComplex (ModuleCat.{u} k) ℕ} (f : C ⟶ C') (g : D ⟶ D')
    (w : D.X 0) : inl C D w ≫ map f g = f ≫ inl C' D' ((g.f 0).hom w) := by
  refine HomologicalComplex.hom_ext _ _ fun n => ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
  change mapAux f g n (ins C D n 0 (add_zero n) (x ⊗ₜ w)) = ins C' D' n 0 (add_zero n)
    ((f.f n).hom x ⊗ₜ (g.f 0).hom w)
  rw [mapAux_ins, TensorProduct.map_tmul]

/-- The cross product with the class of a chain `w` of degree `0` is the map `x ↦ x ⊗ w`. -/
theorem cross_tmul_cls {p : ℕ} (y : C.homology p) (w : D.X 0) :
    cross (add_zero p) (y ⊗ₜ cls D 0 ⟨w, mem_Z_zero w⟩) =
      HomologicalComplex.homologyMap (inl C D w) p y := by
  obtain ⟨z, rfl⟩ := cls_surjective C p y
  rw [cross_cls, homologyMap_cls]
  rfl

end ChainTensor

namespace SSet.EZ

variable {k : Type u} [CommRing k]

/-- The map to the point. -/
def toPt (K : SSet.{u}) : K ⟶ Δ[0] where
  app n := TypeCat.ofHom fun _ => stdSimplex.const 0 0 n
  naturality _ _ _ := rfl

variable {L : SSet.{u}} (c : Cone L)

/-- The map `x ↦ (x, v)` to the product with a cone, `v` its vertex. -/
def withPt (K : SSet.{u}) : K ⟶ K ⊗ L :=
  CartesianMonoidalCategory.lift (𝟙 K) (toPt K ≫ yonedaEquiv.symm c.pt)

theorem withPt_naturality {K K' : SSet.{u}} (f : K ⟶ K') :
    f ≫ withPt c K' = withPt c K ≫ (f ▷ L) := rfl

variable (k L) in
/-- The functor `K ↦ C(K ⊗ L)`. -/
noncomputable def TL : SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ := tensorRight L ⋙ chains k

variable (k) in
/-- `x ↦ (x, v)` on chains, natural in `K`. -/
noncomputable def bMap : chains k ⟶ TL k L where
  app K := (chains k).map (withPt c K)
  naturality K K' f := by
    change (chains k).map f ≫ (chains k).map (withPt c K') =
      (chains k).map (withPt c K) ≫ (chains k).map (f ▷ L)
    rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp, withPt_naturality]

variable (k) in
/-- `x ↦ x ⊗ v`, then the Alexander-Whitney map, natural in `K`. -/
noncomputable def aMap : chains k ⟶ TL k L where
  app K := ChainTensor.inl _ _ (single c.pt) ≫ (aw k).app (K, L)
  naturality K K' f := by
    change (chains k).map f ≫ ChainTensor.inl _ _ (single c.pt) ≫ (aw k).app (K', L) =
      (ChainTensor.inl _ _ (single c.pt) ≫ (aw k).app (K, L)) ≫
        (prodChains k).map ((f, 𝟙 L) : (K, L) ⟶ (K', L))
    refine Eq.trans ?_ (Category.assoc _ _ _).symm
    refine Eq.trans ?_ (congrArg (ChainTensor.inl _ _ (single c.pt) ≫ ·)
      ((aw k).naturality ((f, 𝟙 L) : (K, L) ⟶ (K', L))))
    refine Eq.trans ?_ (Category.assoc _ _ _)
    refine (Category.assoc _ _ _).symm.trans (congrArg (· ≫ (aw k).app (K', L)) ?_)
    change _ = ChainTensor.inl _ _ (single c.pt) ≫ ChainTensor.map ((chains k).map f)
      ((chains k).map (𝟙 L))
    rw [ChainTensor.inl_naturality, CategoryTheory.Functor.map_id]
    rfl

/-- The Alexander-Whitney map after `x ↦ x ⊗ v` is `x ↦ (x, v)` on homology. -/
theorem homologyMap_inl_aw (K : SSet.{u}) (n : ℕ) :
    HomologicalComplex.homologyMap (ChainTensor.inl _ _ (single c.pt) ≫ (aw k).app (K, L)) n =
      HomologicalComplex.homologyMap ((chains k).map (withPt c K)) n := by
  refine AcyclicModels.homologyMap_eq_of_family (S := chains k) (T := TL k L)
    (fun n (_ : PUnit.{u + 1}) => (Δ[n] : SSet.{u}))
    (fun n => (chainsFree n).toFamily) (fun m _ n z hz => ((stdSimplexCone m).prod c).exact n z hz)
    (aMap k c) (bMap k c) (fun _ => ⟨0, ?_⟩) K n
  rw [map_zero, eq_comm, sub_eq_zero]
  change (aw₀ k).app ((Δ[0] : SSet.{u}), L)
      (ChainTensor.ins _ _ 0 0 rfl (single (yonedaEquiv (𝟙 _)) ⊗ₜ single c.pt)) =
    ((chains k).map (withPt c Δ[0])).f 0 (single (yonedaEquiv (𝟙 _)))
  rw [aw₀_single (k := k) ((Δ[0] : SSet.{u}), L), chains_map_single]
  congr 1
  refine Prod.ext rfl ?_
  change c.pt = (yonedaEquiv.symm c.pt).app _ (stdSimplex.const 0 0 _)
  rw [stdSimplex_zero_eq (stdSimplex.const 0 0 _) (yonedaEquiv (𝟙 _)), ← yonedaEquiv_comp,
    Category.id_comp, Equiv.apply_symm_apply]

end SSet.EZ

namespace groupHomology

variable {k : Type u} [CommRing k] {G H : Type u} [Group G] [Group H]

theorem trivialMap_comp {K : Type u} [Group K] (f : G →* H) (g : H →* K) :
    trivialMap k f ≫ (Rep.resFunctor f).map (trivialMap k g) = trivialMap k (g.comp f) := by
  rfl

theorem map_trivial_comp {K : Type u} [Group K] (f : G →* H) (g : H →* K) (n : ℕ)
    (x : groupHomology (Rep.trivial k G k) n) :
    map (g.comp f) (trivialMap k (g.comp f)) n x =
      map g (trivialMap k g) n (map f (trivialMap k f) n x) := by
  rw [← trivialMap_comp, map_comp]
  rfl

instance (m : ℕ) : Subsingleton ((N PUnit.{u + 1}) _⦋m⦌) :=
  ⟨fun _ _ => bar_injective (funext fun _ => Subsingleton.elim _ _)⟩

/-- The nerve of the trivial group is a cone. -/
noncomputable def punitCone : SSet.Cone (N PUnit.{u + 1}) where
  pt := (bar_surjective (G := PUnit.{u + 1}) (n := 0) fun _ => 1).choose
  s n _ := (bar_surjective (G := PUnit.{u + 1}) (n := n + 1) fun _ => 1).choose
  δ_zero _ _ := Subsingleton.elim _ _
  δ_one _ := Subsingleton.elim _ _
  δ_succ _ _ _ := Subsingleton.elim _ _

theorem withPt_inv : SSet.EZ.withPt punitCone (N G) ≫ inv (prodNerve G PUnit.{u + 1}) =
    nmap (MonoidHom.inl G PUnit.{u + 1}) := by
  rw [IsIso.comp_inv_eq]
  refine NatTrans.ext (funext fun n => ConcreteCategory.hom_ext _ _ fun x => ?_)
  obtain ⟨m⟩ := n
  induction m using SimplexCategory.rec with
  | _ m =>
  refine Prod.ext (bar_injective ?_) (Subsingleton.elim _ _)
  change bar x = bar ((nmap (MonoidHom.fst G PUnit.{u + 1})).app _
    ((nmap (MonoidHom.inl G PUnit.{u + 1})).app _ x))
  rw [bar_map, bar_map]
  rfl

variable (k) in
/-- The unit class of `H_0` of the trivial group. -/
noncomputable def onePU : groupHomology (Rep.trivial k PUnit.{u + 1} k) 0 :=
  HomologicalComplex.homologyMap (nerveIso k PUnit.{u + 1}).hom 0
    (ChainTensor.cls _ 0 ⟨SSet.single punitCone.pt, ChainTensor.mem_Z_zero _⟩)

variable (k H) in
/-- **The unit class** `1 ∈ H_0(H; k)`: the image of the unit class of the trivial group. -/
noncomputable def one : groupHomology (Rep.trivial k H k) 0 :=
  map (1 : PUnit.{u + 1} →* H) (trivialMap k _) 0 (onePU k)

theorem cross_onePU {p : ℕ} (x : groupHomology (Rep.trivial k G k) p) :
    cross k (add_zero p) (x ⊗ₜ onePU k) =
      map (MonoidHom.inl G PUnit.{u + 1}) (trivialMap k _) p x := by
  have e : (HomologicalComplex.homologyMap (nerveIso k PUnit.{u + 1}).inv 0).hom (onePU k) =
      ChainTensor.cls _ 0 ⟨SSet.single punitCone.pt, ChainTensor.mem_Z_zero _⟩ := by
    change (HomologicalComplex.homologyMap (nerveIso k PUnit.{u + 1}).hom 0 ≫
      HomologicalComplex.homologyMap (nerveIso k PUnit.{u + 1}).inv 0).hom _ = _
    rw [← HomologicalComplex.homologyMap_comp, Iso.hom_inv_id, HomologicalComplex.homologyMap_id]
    rfl
  have key : HomologicalComplex.homologyMap (nerveIso k G).inv p ≫
      HomologicalComplex.homologyMap (ChainTensor.inl _ _ (SSet.single punitCone.pt)) p ≫
        HomologicalComplex.homologyMap (Φ k G PUnit.{u + 1}) p =
      map (MonoidHom.inl G PUnit.{u + 1}) (trivialMap k _) p := by
    have h₀ : HomologicalComplex.homologyMap (ChainTensor.inl _ _ (SSet.single punitCone.pt)) p ≫
        HomologicalComplex.homologyMap (Φ k G PUnit.{u + 1}) p =
        HomologicalComplex.homologyMap ((SSet.chains k).map (SSet.EZ.withPt punitCone (N G))) p ≫
          HomologicalComplex.homologyMap ((SSet.chains k).map (inv (prodNerve G PUnit.{u + 1})) ≫
            (nerveIso k (G × PUnit.{u + 1})).hom) p := by
      refine (HomologicalComplex.homologyMap_comp _ _ p).symm.trans ?_
      refine (congrArg (HomologicalComplex.homologyMap · p) (Category.assoc
        (ChainTensor.inl _ _ (SSet.single punitCone.pt)) _ _).symm).trans ?_
      refine (HomologicalComplex.homologyMap_comp _ _ p).trans ?_
      exact congrArg (· ≫ HomologicalComplex.homologyMap _ p)
        (SSet.EZ.homologyMap_inl_aw (k := k) (K := N G) punitCone p)
    refine (congrArg (HomologicalComplex.homologyMap (nerveIso k G).inv p ≫ ·) h₀).trans ?_
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp, ← Category.assoc ((SSet.chains k).map _),
      ← CategoryTheory.Functor.map_comp, withPt_inv, nerveIso_naturality, Iso.inv_hom_id_assoc]
  change (HomologicalComplex.homologyMap (Φ k G PUnit.{u + 1}) p).hom (ChainTensor.cross _
    ((HomologicalComplex.homologyMap (nerveIso k G).inv p).hom x ⊗ₜ
      (HomologicalComplex.homologyMap (nerveIso k PUnit.{u + 1}).inv 0).hom (onePU k))) = _
  rw [e, ChainTensor.cross_tmul_cls, ← key]
  rfl

/-- **The unit of the cross product**: `x × 1 = inl_* x`. -/
theorem cross_one {p : ℕ} (x : groupHomology (Rep.trivial k G k) p) :
    cross k (add_zero p) (x ⊗ₜ one k H) = map (MonoidHom.inl G H) (trivialMap k _) p x := by
  have h1 : x ⊗ₜ one k H = TensorProduct.map (map (MonoidHom.id G) (trivialMap k _) p).hom
      (map (1 : PUnit.{u + 1} →* H) (trivialMap k _) 0).hom (x ⊗ₜ onePU k) := by
    rw [TensorProduct.map_tmul]
    congr 1
    exact (congrArg (fun φ => ModuleCat.Hom.hom φ x) (map_id (k := k) (G := G)
      (A := Rep.trivial k G k) (n := p))).symm
  rw [h1, cross_naturality, cross_onePU, ← map_trivial_comp]
  rfl

end groupHomology
