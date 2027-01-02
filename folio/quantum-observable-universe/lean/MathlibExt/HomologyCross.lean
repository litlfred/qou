import MathlibExt.CrossProduct

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The cross product in the homology of simplicial sets

For a commutative ring `k` and simplicial sets `K` and `L`:

* `SSet.cross`: the cross product `H_p(K) ⊗ H_q(L) → H_{p+q}(K × L)`.
* `SSet.cross_naturality`: it is natural in `K` and `L`.
* `SSet.cross_swap`: `β_* (x × y) = (-1)^(p q) y × x`, for the exchange `β` of the two factors.
* `SSet.cross_assoc`: `α_* ((x × y) × z) = x × (y × z)`.
* `SSet.cross_point`: the cross product with the class of a vertex.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k] {A B C D : ChainComplex (ModuleCat.{u} k) ℕ}

/-- The cross product and the exchange of the factors. -/
theorem homologyMap_swap_cross {p q n : ℕ} (h : p + q = n) (h' : q + p = n) (x : C.homology p)
    (y : D.homology q) :
    HomologicalComplex.homologyMap (swap C D) n (cross h (x ⊗ₜ y)) =
      ((-1 : k) ^ (p * q)) • cross h' (y ⊗ₜ x) := by
  obtain ⟨z, rfl⟩ := cls_surjective C p x
  obtain ⟨w, rfl⟩ := cls_surjective D q y
  rw [cross_cls, cross_cls, homologyMap_cls, ← map_smul]
  refine congrArg (cls _ n) (Subtype.ext ?_)
  change swapAux C D n (ins C D p q h (z.1 ⊗ₜ w.1)) = ((-1 : k) ^ (p * q)) •
    ins D C q p h' (w.1 ⊗ₜ z.1)
  rw [← insT_eq h, swapAux_insT, insT_eq h']

/-- The cross product is associative. -/
theorem homologyMap_assoc_cross {p q r m s n : ℕ} (h' : p + q = m) (h : m + r = n) (hs : q + r = s)
    (hn : p + s = n) (x : A.homology p) (y : B.homology q) (z : C.homology r) :
    HomologicalComplex.homologyMap (assoc A B C) n (cross h (cross h' (x ⊗ₜ y) ⊗ₜ z)) =
      cross hn (x ⊗ₜ cross hs (y ⊗ₜ z)) := by
  obtain ⟨x, rfl⟩ := cls_surjective A p x
  obtain ⟨y, rfl⟩ := cls_surjective B q y
  obtain ⟨z, rfl⟩ := cls_surjective C r z
  rw [cross_cls, cross_cls, cross_cls, cross_cls, homologyMap_cls]
  exact congrArg (cls _ n) (Subtype.ext (assocAux_ins h' h hs hn x.1 y.1 z.1))

end ChainTensor

namespace SSet

open EZ

variable (k : Type u) [CommRing k]

/-- The homology of a simplicial set. -/
noncomputable abbrev H (K : SSet.{u}) (n : ℕ) : ModuleCat.{u} k := ((chains k).obj K).homology n

/-- The map induced on homology. -/
noncomputable def Hmap {K L : SSet.{u}} (f : K ⟶ L) (n : ℕ) : H k K n →ₗ[k] H k L n :=
  (HomologicalComplex.homologyMap ((chains k).map f) n).hom

variable {k} {K K' L L' M : SSet.{u}}

theorem Hmap_id (n : ℕ) (x : H k K n) : Hmap k (𝟙 K) n x = x := by
  rw [Hmap, CategoryTheory.Functor.map_id, HomologicalComplex.homologyMap_id]
  rfl

theorem Hmap_comp (f : K ⟶ L) (g : L ⟶ M) (n : ℕ) (x : H k K n) :
    Hmap k (f ≫ g) n x = Hmap k g n (Hmap k f n x) := by
  rw [Hmap, CategoryTheory.Functor.map_comp, HomologicalComplex.homologyMap_comp]
  rfl

/-- **The cross product** `H_p(K) ⊗ H_q(L) → H_n(K × L)`, for `p + q = n`. -/
noncomputable def cross {p q n : ℕ} (h : p + q = n) : H k K p ⊗[k] H k L q →ₗ[k] H k (K ⊗ L) n :=
  (HomologicalComplex.homologyMap (awPair k K L) n).hom ∘ₗ ChainTensor.cross h

theorem cross_naturality {p q n : ℕ} (h : p + q = n) (f : K ⟶ K') (g : L ⟶ L') (x : H k K p)
    (y : H k L q) :
    cross h (Hmap k f p x ⊗ₜ Hmap k g q y) = Hmap k (f ⊗ₘ g) n (cross h (x ⊗ₜ y)) := by
  have e₁ := ChainTensor.cross_naturality ((chains k).map f) ((chains k).map g) h (x ⊗ₜ y)
  have e₂ := congrArg (fun φ : ChainTensor.complex _ _ ⟶ (chains k).obj (K' ⊗ L') =>
    (HomologicalComplex.homologyMap φ n).hom
    (ChainTensor.cross h (x ⊗ₜ y))) (awPair_naturality k f g)
  simp only [HomologicalComplex.homologyMap_comp] at e₂
  exact (congrArg (HomologicalComplex.homologyMap (awPair k K' L') n).hom e₁).trans e₂

theorem cross_swap {p q n : ℕ} (h : p + q = n) (h' : q + p = n) (x : H k K p) (y : H k L q) :
    Hmap k (exch K L) n (cross h (x ⊗ₜ y)) = ((-1 : k) ^ (p * q)) • cross h' (y ⊗ₜ x) := by
  have e := congrArg (fun φ => φ.hom (ChainTensor.cross h (x ⊗ₜ y))) (homologyMap_awSwap k (K, L) n)
  have e₁ : (awSwap k).app (K, L) = awPair k K L ≫ (chains k).map (exch K L) := rfl
  have e₂ : (swapAw k).app (K, L) = ChainTensor.swap _ _ ≫ awPair k L K := rfl
  rw [e₁, e₂, HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp] at e
  refine e.trans ?_
  refine (congrArg (HomologicalComplex.homologyMap (awPair k L K) n).hom
    (ChainTensor.homologyMap_swap_cross h h' x y)).trans ?_
  exact map_smul _ _ _

theorem cross_assoc {p q r m s n : ℕ} (h' : p + q = m) (h : m + r = n) (hs : q + r = s)
    (hn : p + s = n) (x : H k K p) (y : H k L q) (z : H k M r) :
    Hmap k (prodAssoc K L M) n (cross h (cross h' (x ⊗ₜ y) ⊗ₜ z)) =
      cross hn (x ⊗ₜ cross hs (y ⊗ₜ z)) := by
  have e := congrArg (fun φ => φ.hom (ChainTensor.cross h (ChainTensor.cross h' (x ⊗ₜ y) ⊗ₜ z)))
    (homologyMap_awTriple k K L M n)
  rw [awTripleLeft, awTriple, HomologicalComplex.homologyMap_comp,
    HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp,
    HomologicalComplex.homologyMap_comp] at e
  have e₁ := ChainTensor.cross_naturality (awPair k K L) (𝟙 ((chains k).obj M)) h
    (ChainTensor.cross h' (x ⊗ₜ y) ⊗ₜ z)
  have e₂ := ChainTensor.cross_naturality (𝟙 ((chains k).obj K)) (awPair k L M) hn
    (x ⊗ₜ ChainTensor.cross hs (y ⊗ₜ z))
  rw [HomologicalComplex.homologyMap_id] at e₁ e₂
  have e₃ := ChainTensor.homologyMap_assoc_cross h' h hs hn x y z
  refine ((congrArg (fun t => Hmap k (prodAssoc K L M) n
    ((HomologicalComplex.homologyMap (awPair k (K ⊗ L) M) n).hom t)) e₁).trans e).trans ?_
  refine (congrArg (fun t => (HomologicalComplex.homologyMap (awPair k K (L ⊗ M)) n).hom
    ((HomologicalComplex.homologyMap (ChainTensor.map (𝟙 _) (awPair k L M)) n).hom t)) e₃).trans ?_
  exact congrArg (HomologicalComplex.homologyMap (awPair k K (L ⊗ M)) n).hom e₂.symm

variable (k) in
/-- The class of a vertex. -/
noncomputable def point (v : L _⦋0⦌) : H k L 0 :=
  ChainTensor.cls _ 0 ⟨single v, ChainTensor.mem_Z_zero _⟩

theorem Hmap_point (f : L ⟶ L') (v : L _⦋0⦌) : Hmap k f 0 (point k v) = point k (f.app _ v) := by
  refine (ChainTensor.homologyMap_cls _ _).trans (congrArg (ChainTensor.cls _ 0) (Subtype.ext ?_))
  exact chains_map_single f v

/-- The map `x ↦ (x, v)`, for a vertex `v`. -/
def atRight (K : SSet.{u}) (v : L _⦋0⦌) : K ⟶ K ⊗ L :=
  CartesianMonoidalCategory.lift (𝟙 K) (toPt K ≫ yonedaEquiv.symm v)

/-- The map `y ↦ (v, y)`, for a vertex `v`. -/
def atLeft (L : SSet.{u}) (v : K _⦋0⦌) : L ⟶ K ⊗ L :=
  CartesianMonoidalCategory.lift (toPt L ≫ yonedaEquiv.symm v) (𝟙 L)

/-- The cross product with the class of a vertex on the right. -/
theorem cross_point_right {p : ℕ} (x : H k K p) (v : L _⦋0⦌) :
    cross (add_zero p) (x ⊗ₜ point k v) = Hmap k (atRight K v) p x := by
  let c : Cone (Δ[0] : SSet.{u}) := stdSimplexCone 0
  let i : (Δ[0] : SSet.{u}) ⟶ L := yonedaEquiv.symm v
  have e₀ : Hmap k i 0 (point k (L := Δ[0]) c.pt) = point k v := by
    rw [Hmap_point]
    refine congrArg (point k) ?_
    rw [stdSimplex_zero_eq c.pt (yonedaEquiv (𝟙 _)), ← yonedaEquiv_comp, Category.id_comp]
    exact yonedaEquiv.apply_symm_apply v
  have e₂ : cross (add_zero p) (x ⊗ₜ point k (L := Δ[0]) c.pt) = Hmap k (withPt c K) p x := by
    have := congrArg (fun φ => φ.hom x) (homologyMap_inl_aw (k := k) c K p)
    simp only [HomologicalComplex.homologyMap_comp] at this
    refine (congrArg (HomologicalComplex.homologyMap (awPair k K Δ[0]) p).hom ?_).trans this
    exact ChainTensor.cross_tmul_cls x _
  have e₃ := cross_naturality (add_zero p) (𝟙 K) i x (point k (L := Δ[0]) c.pt)
  rw [Hmap_id, e₀, e₂, ← Hmap_comp] at e₃
  rw [e₃]
  congr 1

/-- The cross product with the class of a vertex on the left. -/
theorem cross_point_left {q : ℕ} (v : K _⦋0⦌) (y : H k L q) :
    cross (zero_add q) (point k v ⊗ₜ y) = Hmap k (atLeft L v) q y := by
  have e := cross_swap (add_zero q) (zero_add q) y (point k v)
  rw [mul_zero, pow_zero, one_smul] at e
  rw [← e, cross_point_right, ← Hmap_comp]
  rfl

/-- The projection of a product to its first factor. -/
def fst (K L : SSet.{u}) : K ⊗ L ⟶ K where
  app _ := TypeCat.ofHom fun x => x.1
  naturality _ _ _ := rfl

/-- The projection of a product to its second factor. -/
def snd (K L : SSet.{u}) : K ⊗ L ⟶ L where
  app _ := TypeCat.ofHom fun x => x.2
  naturality _ _ _ := rfl

/-- The cross product with the class of a vertex, projected to the first factor. -/
theorem fst_cross_point {p : ℕ} (x : H k K p) (v : L _⦋0⦌) :
    Hmap k (fst K L) p (cross (add_zero p) (x ⊗ₜ point k v)) = x := by
  let i : Δ[0] ⟶ L := yonedaEquiv.symm v
  let c : Cone (Δ[0] : SSet.{u}) := stdSimplexCone 0
  have e₀ : point k (L := Δ[0]) c.pt = Hmap k (toPt L) 0 (point k v) := by
    rw [Hmap_point]
    exact congrArg (point k) (stdSimplex_zero_eq _ _)
  have e₁ : Hmap k (fst K L) p (cross (add_zero p) (x ⊗ₜ point k v)) =
      Hmap k (fst K Δ[0]) p (cross (add_zero p) (x ⊗ₜ point k (L := Δ[0]) c.pt)) := by
    have := cross_naturality (add_zero p) (𝟙 K) (toPt L) x (point k v)
    rw [Hmap_id, ← e₀] at this
    rw [this, ← Hmap_comp]
    rfl
  rw [e₁]
  have e₂ : cross (add_zero p) (x ⊗ₜ point k (L := Δ[0]) c.pt) = Hmap k (withPt c K) p x := by
    have := congrArg (fun φ => φ.hom x) (homologyMap_inl_aw (k := k) c K p)
    simp only [HomologicalComplex.homologyMap_comp] at this
    refine (congrArg (HomologicalComplex.homologyMap (awPair k K Δ[0]) p).hom ?_).trans this
    exact ChainTensor.cross_tmul_cls x _
  rw [e₂, ← Hmap_comp]
  exact Hmap_id p x

/-- The cross product with the class of a vertex, projected to the second factor. -/
theorem snd_cross_point {q : ℕ} (v : K _⦋0⦌) (y : H k L q) :
    Hmap k (snd K L) q (cross (zero_add q) (point k v ⊗ₜ y)) = y := by
  have e := cross_swap (add_zero q) (zero_add q) y (point k v)
  rw [mul_zero, pow_zero, one_smul] at e
  rw [← e, ← Hmap_comp]
  exact fst_cross_point y v

end SSet
