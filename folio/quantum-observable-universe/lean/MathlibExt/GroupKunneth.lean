import MathlibExt.SplitChains
import MathlibExt.EilenbergZilber
import MathlibExt.NerveChains

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Künneth theorem for group homology

For groups `G` and `H` and a commutative ring `k`, with trivial coefficients:

* `groupHomology.prodNerveIso`: the nerve of `G × H` is the product of the nerves.
* `groupHomology.kunneth`: the Künneth map `⊕_{p + q = n} H_p(G; k) ⊗ H_q(H; k) → H_n(G × H; k)`,
  built from the cross product of chains, the Alexander-Whitney map and the nerve isomorphisms.
* `groupHomology.kunneth_bijective`: the Künneth map is bijective if the chains over `k`
split, for example if `k` is a commutative `ℚ`-algebra.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k] {C D C' D' : ChainComplex (ModuleCat.{u} k) ℕ}

theorem kunnethSrcMap_bijective (f : C ⟶ C') (g : D ⟶ D')
    (hf : ∀ p, Function.Bijective (HomologicalComplex.homologyMap f p))
    (hg : ∀ q, Function.Bijective (HomologicalComplex.homologyMap g q)) (n : ℕ) :
    Function.Bijective (kunnethSrcMap f g n) := by
  let e : (∀ pq : Pair n, C.homology pq.1.1 ⊗[k] D.homology pq.1.2) ≃ₗ[k]
      (∀ pq : Pair n, C'.homology pq.1.1 ⊗[k] D'.homology pq.1.2) :=
    LinearEquiv.piCongrRight fun pq => TensorProduct.congr
      (LinearEquiv.ofBijective _ (hf pq.1.1)) (LinearEquiv.ofBijective _ (hg pq.1.2))
  have : ⇑(kunnethSrcMap f g n) = ⇑e := rfl
  rw [this]
  exact e.bijective

theorem kunnethSrcMap_comp {C'' D'' : ChainComplex (ModuleCat.{u} k) ℕ} (f : C ⟶ C') (g : D ⟶ D')
    (f' : C' ⟶ C'') (g' : D' ⟶ D'') (n : ℕ)
    (x : ∀ pq : Pair n, C.homology pq.1.1 ⊗[k] D.homology pq.1.2) :
    kunnethSrcMap (f ≫ f') (g ≫ g') n x = kunnethSrcMap f' g' n (kunnethSrcMap f g n x) := by
  funext pq
  change TensorProduct.map (HomologicalComplex.homologyMap (f ≫ f') _).hom
      (HomologicalComplex.homologyMap (g ≫ g') _).hom (x pq) =
    TensorProduct.map (HomologicalComplex.homologyMap f' _).hom
      (HomologicalComplex.homologyMap g' _).hom (TensorProduct.map
        (HomologicalComplex.homologyMap f _).hom (HomologicalComplex.homologyMap g _).hom (x pq))
  rw [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp, ModuleCat.hom_comp,
    ModuleCat.hom_comp, TensorProduct.map_comp, LinearMap.comp_apply]

end ChainTensor

namespace SSet.EZ

variable {k : Type u} [CommRing k]

theorem homologyMap_aw_bijective (X : SSet.{u} × SSet.{u}) (n : ℕ) :
    Function.Bijective (HomologicalComplex.homologyMap ((aw k).app X) n) :=
  (ConcreteCategory.isIso_iff_bijective _).1
    ⟨⟨HomologicalComplex.homologyMap ((ez k).app X) n,
      by rw [← HomologicalComplex.homologyMap_comp, homologyMap_aw_ez],
      by rw [← HomologicalComplex.homologyMap_comp, homologyMap_ez_aw]⟩⟩

end SSet.EZ

namespace groupHomology

variable {k : Type u} [CommRing k] {G H : Type u} [Group G] [Group H]

/-- The nerve of a group. -/
abbrev N (G : Type u) [Group G] : SSet.{u} := nerve (SingleObj G)

/-- The map of nerves induced by a group homomorphism. -/
abbrev nmap {G H : Type u} [Group G] [Group H] (f : G →* H) : N G ⟶ N H :=
  nerveMap (SingleObj.mapHom G H f)

/-- The map from the nerve of a product to the product of the nerves. -/
def prodNerve (G H : Type u) [Group G] [Group H] : N (G × H) ⟶ N G ⊗ N H :=
  CartesianMonoidalCategory.lift (nmap (MonoidHom.fst G H)) (nmap (MonoidHom.snd G H))

theorem prodNerve_app_bijective (n : SimplexCategoryᵒᵖ) :
    Function.Bijective ((prodNerve G H).app n) := by
  obtain ⟨m⟩ := n
  induction m using SimplexCategory.rec with
  | _ m =>
  refine ⟨fun x y hxy => bar_injective ?_, fun z => ?_⟩
  · have h1 := congrArg (fun t => bar t.1) hxy
    have h2 := congrArg (fun t => bar t.2) hxy
    simp only at h1 h2
    change bar ((nmap (MonoidHom.fst G H)).app _ x) = bar ((nmap (MonoidHom.fst G H)).app _ y) at h1
    change bar ((nmap (MonoidHom.snd G H)).app _ x) = bar ((nmap (MonoidHom.snd G H)).app _ y) at h2
    rw [bar_map, bar_map] at h1 h2
    funext i
    exact Prod.ext (congrFun h1 i) (congrFun h2 i)
  · obtain ⟨y, hy⟩ := bar_surjective (G := G × H) (n := m) fun i => (bar z.1 i, bar z.2 i)
    refine ⟨y, Prod.ext (bar_injective ?_) (bar_injective ?_)⟩
    · change bar ((nmap (MonoidHom.fst G H)).app _ y) = _
      rw [bar_map, hy]
      rfl
    · change bar ((nmap (MonoidHom.snd G H)).app _ y) = _
      rw [bar_map, hy]
      rfl

instance : IsIso (prodNerve G H) := by
  have (n : SimplexCategoryᵒᵖ) : IsIso ((prodNerve G H).app n) :=
    (isIso_iff_bijective _).2 (prodNerve_app_bijective n)
  exact NatIso.isIso_of_isIso_app _

variable (k) in
/-- The inhomogeneous chains of the trivial representation. -/
noncomputable abbrev IC (G : Type u) [Group G] : ChainComplex (ModuleCat.{u} k) ℕ :=
  inhomogeneousChains (Rep.trivial k G k)

variable (k G H) in
/-- The chain map from the tensor product of the chains of the nerves to the chains of `G × H`:
the Alexander-Whitney map, then the nerve of the product. -/
noncomputable def Φ : (SSet.EZ.tensorChains k).obj (N G, N H) ⟶ IC k (G × H) :=
  ((SSet.EZ.aw k).app (N G, N H) : _ ⟶ (SSet.chains k).obj (N G ⊗ N H)) ≫
    (SSet.chains k).map (inv (prodNerve G H)) ≫ (nerveIso k (G × H)).hom

theorem homologyMap_Φ_bijective (n : ℕ) :
    Function.Bijective (HomologicalComplex.homologyMap (Φ k G H) n) := by
  have : IsIso (HomologicalComplex.homologyMap ((SSet.EZ.aw k).app (N G, N H)) n) :=
    (ConcreteCategory.isIso_iff_bijective _).2 (SSet.EZ.homologyMap_aw_bijective _ n)
  refine (ConcreteCategory.isIso_iff_bijective _).1 ?_
  rw [Φ, HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp]
  infer_instance

variable (k G H) in
/-- **The Künneth map** `⊕_{p + q = n} H_p(G; k) ⊗ H_q(H; k) → H_n(G × H; k)`. -/
noncomputable def kunneth (n : ℕ) :
    (∀ pq : ChainTensor.Pair n, groupHomology (Rep.trivial k G k) pq.1.1 ⊗[k]
      groupHomology (Rep.trivial k H k) pq.1.2) →ₗ[k] groupHomology (Rep.trivial k (G × H) k) n :=
  (HomologicalComplex.homologyMap (Φ k G H) n).hom ∘ₗ ChainTensor.kunneth _ _ n ∘ₗ
    ChainTensor.kunnethSrcMap (nerveIso k G).inv (nerveIso k H).inv n

/-- **The Künneth theorem for groups**: the Künneth map is bijective if the chains over `k`
split, for example if `k` is a commutative `ℚ`-algebra. -/
theorem kunneth_bijective [SSet.SplitChains k] (n : ℕ) : Function.Bijective (kunneth k G H n) :=
  (homologyMap_Φ_bijective n).comp ((ChainTensor.kunneth_bijective _ _ n).comp
    (ChainTensor.kunnethSrcMap_bijective _ _ (fun _ => (ConcreteCategory.isIso_iff_bijective _).1
      inferInstance) (fun _ => (ConcreteCategory.isIso_iff_bijective _).1 inferInstance) n))

/-! ## Naturality -/

variable {G' H' : Type u} [Group G'] [Group H']

theorem prodNerve_naturality (f : G →* G') (g : H →* H') :
    nmap (f.prodMap g) ≫ prodNerve G' H' = prodNerve G H ≫ (nmap f ⊗ₘ nmap g) := by
  refine NatTrans.ext (funext fun n => ?_)
  ext x
  obtain ⟨m⟩ := n
  induction m using SimplexCategory.rec with
  | _ m =>
  refine Prod.ext (bar_injective ?_) (bar_injective ?_)
  · change bar ((nmap (MonoidHom.fst G' H')).app _ ((nmap (f.prodMap g)).app _ x)) =
      bar ((nmap f).app _ ((nmap (MonoidHom.fst G H)).app _ x))
    rw [bar_map, bar_map, bar_map, bar_map]
    rfl
  · change bar ((nmap (MonoidHom.snd G' H')).app _ ((nmap (f.prodMap g)).app _ x)) =
      bar ((nmap g).app _ ((nmap (MonoidHom.snd G H)).app _ x))
    rw [bar_map, bar_map, bar_map, bar_map]
    rfl

theorem prodNerve_inv_naturality (f : G →* G') (g : H →* H') :
    (nmap f ⊗ₘ nmap g) ≫ inv (prodNerve G' H') = inv (prodNerve G H) ≫ nmap (f.prodMap g) := by
  rw [IsIso.eq_inv_comp, ← Category.assoc, ← prodNerve_naturality, Category.assoc,
    IsIso.hom_inv_id, Category.comp_id]

theorem Φ_naturality (f : G →* G') (g : H →* H') :
    (SSet.EZ.tensorChains k).map ((nmap f, nmap g) : (N G, N H) ⟶ (N G', N H')) ≫ Φ k G' H' =
      Φ k G H ≫ chainsMap (f.prodMap g) (trivialMap k (f.prodMap g)) := by
  rw [Φ, Φ, ← Category.assoc, (SSet.EZ.aw k).naturality, Category.assoc, Category.assoc]
  congr 1
  rw [← Category.assoc, show (SSet.EZ.prodChains k).map ((nmap f, nmap g) : (N G, N H) ⟶
      (N G', N H')) = (SSet.chains k).map (nmap f ⊗ₘ nmap g) from rfl,
    ← CategoryTheory.Functor.map_comp, prodNerve_inv_naturality, CategoryTheory.Functor.map_comp,
    Category.assoc, nerveIso_naturality, Category.assoc]

theorem nerveIso_inv_naturality (f : G →* G') :
    chainsMap f (trivialMap k f) ≫ (nerveIso k G').inv =
      (nerveIso k G).inv ≫ (SSet.chains k).map (nmap f) := by
  rw [Iso.comp_inv_eq, Category.assoc, nerveIso_naturality, Iso.inv_hom_id_assoc]

/-- **Naturality of the Künneth map** in both groups. -/
theorem kunneth_naturality (f : G →* G') (g : H →* H') (n : ℕ)
    (x : ∀ pq : ChainTensor.Pair n, groupHomology (Rep.trivial k G k) pq.1.1 ⊗[k]
      groupHomology (Rep.trivial k H k) pq.1.2) :
    kunneth k G' H' n (ChainTensor.kunnethSrcMap (chainsMap f (trivialMap k f))
      (chainsMap g (trivialMap k g)) n x) =
      map (f.prodMap g) (trivialMap k (f.prodMap g)) n (kunneth k G H n x) := by
  change (HomologicalComplex.homologyMap (Φ k G' H') n).hom (ChainTensor.kunneth _ _ n
      (ChainTensor.kunnethSrcMap (nerveIso k G').inv (nerveIso k H').inv n
        (ChainTensor.kunnethSrcMap (chainsMap f (trivialMap k f)) (chainsMap g (trivialMap k g)) n
          x))) = (map (f.prodMap g) (trivialMap k (f.prodMap g)) n).hom
      ((HomologicalComplex.homologyMap (Φ k G H) n).hom (ChainTensor.kunneth _ _ n
        (ChainTensor.kunnethSrcMap (nerveIso k G).inv (nerveIso k H).inv n x)))
  rw [← ChainTensor.kunnethSrcMap_comp, nerveIso_inv_naturality, nerveIso_inv_naturality,
    ChainTensor.kunnethSrcMap_comp, ChainTensor.kunneth_naturality]
  change ((HomologicalComplex.homologyMap ((SSet.EZ.tensorChains k).map
      ((nmap f, nmap g) : (N G, N H) ⟶ (N G', N H'))) n ≫
      HomologicalComplex.homologyMap (Φ k G' H') n).hom _) =
    ((HomologicalComplex.homologyMap (Φ k G H) n ≫
      HomologicalComplex.homologyMap (chainsMap (f.prodMap g)
        (trivialMap k (f.prodMap g))) n).hom _)
  rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp, Φ_naturality]

/-! ## The cross product of two classes -/

variable (k) in
/-- **The cross product** `H_p(G; k) ⊗ H_q(H; k) → H_{p + q}(G × H; k)`. -/
noncomputable def cross {p q n : ℕ} (h : p + q = n) :
    groupHomology (Rep.trivial k G k) p ⊗[k] groupHomology (Rep.trivial k H k) q →ₗ[k]
      groupHomology (Rep.trivial k (G × H) k) n :=
  (HomologicalComplex.homologyMap (Φ k G H) n).hom ∘ₗ ChainTensor.cross h ∘ₗ
    TensorProduct.map (HomologicalComplex.homologyMap (nerveIso k G).inv p).hom
      (HomologicalComplex.homologyMap (nerveIso k H).inv q).hom

/-- The Künneth map is the sum of the cross products. -/
theorem kunneth_apply (n : ℕ) (x : ∀ pq : ChainTensor.Pair n,
    groupHomology (Rep.trivial k G k) pq.1.1 ⊗[k] groupHomology (Rep.trivial k H k) pq.1.2) :
    kunneth k G H n x = ∑ pq : ChainTensor.Pair n, cross k (ChainTensor.sum_eq pq) (x pq) := by
  simp only [kunneth, ChainTensor.kunneth, LinearMap.comp_apply]
  erw [LinearMap.sum_apply, map_sum]
  rfl

theorem map_tensor_map {A B C D E F : ModuleCat.{u} k} (a : A ⟶ B) (b : B ⟶ C) (c : D ⟶ E)
    (d : E ⟶ F) (t : A ⊗[k] D) :
    TensorProduct.map b.hom d.hom (TensorProduct.map a.hom c.hom t) =
      TensorProduct.map (a ≫ b).hom (c ≫ d).hom t := by
  rw [ModuleCat.hom_comp, ModuleCat.hom_comp, TensorProduct.map_comp, LinearMap.comp_apply]

/-- **Naturality of the cross product** in both groups. -/
theorem cross_naturality (f : G →* G') (g : H →* H') {p q n : ℕ} (h : p + q = n)
    (t : groupHomology (Rep.trivial k G k) p ⊗[k] groupHomology (Rep.trivial k H k) q) :
    cross k h (TensorProduct.map (map f (trivialMap k f) p).hom (map g (trivialMap k g) q).hom t) =
      map (f.prodMap g) (trivialMap k (f.prodMap g)) n (cross k h t) := by
  change (HomologicalComplex.homologyMap (Φ k G' H') n).hom (ChainTensor.cross h
      (TensorProduct.map (HomologicalComplex.homologyMap (nerveIso k G').inv p).hom
        (HomologicalComplex.homologyMap (nerveIso k H').inv q).hom
        (TensorProduct.map (HomologicalComplex.homologyMap (chainsMap f (trivialMap k f)) p).hom
          (HomologicalComplex.homologyMap (chainsMap g (trivialMap k g)) q).hom t))) =
    (map (f.prodMap g) (trivialMap k (f.prodMap g)) n).hom
      ((HomologicalComplex.homologyMap (Φ k G H) n).hom (ChainTensor.cross h
        (TensorProduct.map (HomologicalComplex.homologyMap (nerveIso k G).inv p).hom
          (HomologicalComplex.homologyMap (nerveIso k H).inv q).hom t)))
  rw [map_tensor_map, ← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp,
    nerveIso_inv_naturality, nerveIso_inv_naturality, HomologicalComplex.homologyMap_comp,
    HomologicalComplex.homologyMap_comp, ← map_tensor_map, ChainTensor.cross_naturality]
  change ((HomologicalComplex.homologyMap ((SSet.EZ.tensorChains k).map
      ((nmap f, nmap g) : (N G, N H) ⟶ (N G', N H'))) n ≫
      HomologicalComplex.homologyMap (Φ k G' H') n).hom _) =
    ((HomologicalComplex.homologyMap (Φ k G H) n ≫
      HomologicalComplex.homologyMap (chainsMap (f.prodMap g)
        (trivialMap k (f.prodMap g))) n).hom _)
  rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp, Φ_naturality]

end groupHomology
