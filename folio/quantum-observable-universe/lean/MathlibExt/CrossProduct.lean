import MathlibExt.ChainTensorSymm
import MathlibExt.KunnethUnit

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The cross product in the homology of simplicial sets

For simplicial sets `K` and `L` and a commutative ring `k`:

* `SSet.cross`: the cross product `H_p(K) ⊗ H_q(L) → H_{p+q}(K × L)`.
* `SSet.cross_naturality`: it is natural in `K` and `L`.
* `SSet.cross_swap`: `β_* (x × y) = (-1)^(p q) y × x`, for the exchange `β` of the two factors.
* `SSet.cross_assoc`: `α_* ((x × y) × z) = x × (y × z)`.

The last two follow by acyclic models from the same statements for the tensor product of chain
complexes.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct

universe v u w₁ w₂

namespace AcyclicModels

open ChainTensor

variable {𝒞 : Type v} [Category.{u} 𝒞] {𝒟 : Type v} [Category.{u} 𝒟] {k : Type u} [CommRing k]
  (S : 𝒞 ⥤ ChainComplex (ModuleCat.{u} k) ℕ) (R : 𝒟 ⥤ ChainComplex (ModuleCat.{u} k) ℕ)

/-- The tensor product of two functors to chain complexes, as a functor of the pair. -/
noncomputable def tensorPair : 𝒞 × 𝒟 ⥤ ChainComplex (ModuleCat.{u} k) ℕ where
  obj X := complex (S.obj X.1) (R.obj X.2)
  map f := ChainTensor.map (S.map f.1) (R.map f.2)
  map_id X := by
    change ChainTensor.map (S.map (𝟙 X.1)) (R.map (𝟙 X.2)) = _
    rw [CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id, ChainTensor.map_id]
  map_comp f g := by
    change ChainTensor.map (S.map (f.1 ≫ g.1)) (R.map (f.2 ≫ g.2)) = _
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ChainTensor.map_comp]

variable {S R} {ι : ℕ → Type w₁} {κ : ℕ → Type w₂} {M : ∀ n, ι n → 𝒞} {N : ∀ n, κ n → 𝒟}

/-- The index set of the models of a tensor product. -/
abbrev TensorIdx (ι : ℕ → Type w₁) (κ : ℕ → Type w₂) (n : ℕ) : Type (max w₁ w₂) :=
  Σ pq : Pair n, ι pq.1.1 × κ pq.1.2

/-- The models of a tensor product. -/
abbrev tensorModel (M : ∀ n, ι n → 𝒞) (N : ∀ n, κ n → 𝒟) (n : ℕ) (a : TensorIdx ι κ n) : 𝒞 × 𝒟 :=
  (M _ a.2.1, N _ a.2.2)

/-- The tensor product of free functors is free. -/
noncomputable def FreeOnFamily.tensor (F : ∀ n, FreeOnFamily (deg S n) (M n))
    (G : ∀ n, FreeOnFamily (deg R n) (N n)) (n : ℕ) :
    FreeOnFamily (deg (tensorPair S R) n) (tensorModel M N n) where
  gen a := ins _ _ a.1.1.1 a.1.1.2 (sum_eq a.1) ((F _).gen a.2.1 ⊗ₜ (G _).gen a.2.2)
  basis X := (Pi.basis fun pq : Pair n =>
      ((F pq.1.1).basis X.1).tensorProduct ((G pq.1.2).basis X.2)).reindex
    { toFun := fun a => ⟨⟨a.1, a.2.1.1, a.2.2.1⟩, (a.2.1.2, a.2.2.2)⟩
      invFun := fun b => ⟨b.1.1, ⟨b.1.2.1, b.2.1⟩, ⟨b.1.2.2, b.2.2⟩⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  basis_apply X a f := by
    refine (Module.Basis.reindex_apply _ _ _).trans ?_
    refine (Pi.basis_apply _ _).trans ?_
    refine (congrArg (ins (S.obj X.1) (R.obj X.2) a.1.1.1 a.1.1.2 (sum_eq a.1))
      ((Module.Basis.tensorProduct_apply _ _ _ _).trans
        (congrArg₂ (· ⊗ₜ[k] ·) ((F _).basis_apply X.1 a.2.1 f.1)
          ((G _).basis_apply X.2 a.2.2 f.2)))).trans ?_
    exact ((mapAux_ins (S.map f.1) (R.map f.2) (sum_eq a.1) _).trans
      (congrArg _ (TensorProduct.map_tmul _ _ _ _))).symm

end AcyclicModels

namespace SSet

open ChainTensor EZ

variable (k : Type u) [CommRing k]

/-- The exchange of the two factors. -/
def exch (K L : SSet.{u}) : K ⊗ L ⟶ L ⊗ K where
  app _ := TypeCat.ofHom fun x => (x.2, x.1)
  naturality _ _ _ := rfl

theorem exch_naturality {K K' L L' : SSet.{u}} (f : K ⟶ K') (g : L ⟶ L') :
    (f ⊗ₘ g) ≫ exch K' L' = exch K L ≫ (g ⊗ₘ f) := rfl

/-! ### Commutativity -/

/-- The chains of `L × K`, as a functor of `(K, L)`. -/
noncomputable def prodChainsSwap : SSet.{u} × SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ where
  obj X := (chains k).obj (X.2 ⊗ X.1)
  map f := (chains k).map (f.2 ⊗ₘ f.1)
  map_id X := by
    change (chains k).map (𝟙 X.2 ⊗ₘ 𝟙 X.1) = _
    rw [id_tensorHom_id, CategoryTheory.Functor.map_id]
  map_comp f g := by
    change (chains k).map ((f.2 ≫ g.2) ⊗ₘ (f.1 ≫ g.1)) = _
    rw [← tensorHom_comp_tensorHom, CategoryTheory.Functor.map_comp]

/-- The Alexander-Whitney map, then the exchange of the factors. -/
noncomputable def awSwap : tensorChains k ⟶ prodChainsSwap k where
  app X := (aw k).app X ≫ (chains k).map (exch X.1 X.2)
  naturality X Y f := by
    have h : (prodChains k).map f ≫ (chains k).map (exch Y.1 Y.2) =
        (chains k).map (exch X.1 X.2) ≫ (prodChainsSwap k).map f := by
      change (chains k).map (f.1 ⊗ₘ f.2) ≫ _ = _ ≫ (chains k).map (f.2 ⊗ₘ f.1)
      rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp, exch_naturality]
    rw [← Category.assoc, (aw k).naturality, Category.assoc, Category.assoc, h]

/-- The exchange of the factors with its sign, then the Alexander-Whitney map. -/
noncomputable def swapAw : tensorChains k ⟶ prodChainsSwap k where
  app X := swap _ _ ≫ (aw k).app (X.2, X.1)
  naturality X Y f := by
    change ChainTensor.map ((chains k).map f.1) ((chains k).map f.2) ≫ _ ≫ _ = _
    rw [← Category.assoc, ChainTensor.swap_naturality, Category.assoc, Category.assoc]
    congr 1
    exact (aw k).naturality ((f.2, f.1) : (X.2, X.1) ⟶ (Y.2, Y.1))

theorem prodChainsSwap_exact : AcyclicModels.ExactOnModels
    (fun n (pq : ChainTensor.Pair n) => ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})))
      (prodChainsSwap k) :=
  fun _ pq n z hz => prodChains_exact pq.1.2 pq.1.1 n z hz

theorem homologyMap_awSwap (X : SSet.{u} × SSet.{u}) (n : ℕ) :
    HomologicalComplex.homologyMap ((awSwap k).app X) n =
      HomologicalComplex.homologyMap ((swapAw k).app X) n := by
  refine AcyclicModels.homologyMap_eq_of_family
    (fun n (pq : ChainTensor.Pair n) => ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})))
    (tensorFree k) (prodChainsSwap_exact k) (awSwap k) (swapAw k)
    (fun pq => ⟨0, ?_⟩) X n
  obtain ⟨⟨p, q⟩, h⟩ := pq
  obtain ⟨rfl, rfl⟩ : p = 0 ∧ q = 0 := by
    rw [Finset.mem_antidiagonal] at h
    omega
  rw [map_zero, eq_comm, sub_eq_zero]
  let ι := single (k := k) (yonedaEquiv (𝟙 (Δ[0] : SSet.{u})))
  have e₁ : ((aw k).app ((Δ[0] : SSet.{u}), (Δ[0] : SSet.{u}))).f 0
      (ins _ _ 0 0 rfl (ι ⊗ₜ ι)) = single (yonedaEquiv (𝟙 _), yonedaEquiv (𝟙 _)) :=
    aw₀_single (k := k) ((Δ[0] : SSet.{u}), (Δ[0] : SSet.{u})) _ _
  have e₂ : swapAux ((chains k).obj (Δ[0] : SSet.{u})) ((chains k).obj (Δ[0] : SSet.{u})) 0
      (ins _ _ 0 0 rfl (ι ⊗ₜ ι)) = ins _ _ 0 0 rfl (ι ⊗ₜ ι) := by
    rw [← insT_eq rfl, swapAux_insT, mul_zero, pow_zero, one_smul]
  refine ((congrArg (((chains k).map (exch _ _)).f 0) e₁).trans (chains_map_single _ _)).trans ?_
  exact ((congrArg (((aw k).app ((Δ[0] : SSet.{u}), (Δ[0] : SSet.{u}))).f 0) e₂).trans e₁).symm

/-! ### Associativity -/

/-- The associativity of the product. -/
def prodAssoc (K L M : SSet.{u}) : (K ⊗ L) ⊗ M ⟶ K ⊗ (L ⊗ M) where
  app _ := TypeCat.ofHom fun x => (x.1.1, (x.1.2, x.2))
  naturality _ _ _ := rfl

/-- The triple tensor product of chains. -/
noncomputable abbrev tensorChains₃ :
    (SSet.{u} × SSet.{u}) × SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ :=
  AcyclicModels.tensorPair (tensorChains k) (chains k)

/-- The chains of the triple product. -/
noncomputable def prodChains₃ :
    (SSet.{u} × SSet.{u}) × SSet.{u} ⥤ ChainComplex (ModuleCat.{u} k) ℕ where
  obj X := (chains k).obj (X.1.1 ⊗ (X.1.2 ⊗ X.2))
  map f := (chains k).map (f.1.1 ⊗ₘ (f.1.2 ⊗ₘ f.2))
  map_id X := by
    change (chains k).map (𝟙 X.1.1 ⊗ₘ (𝟙 X.1.2 ⊗ₘ 𝟙 X.2)) = _
    rw [id_tensorHom_id, id_tensorHom_id, CategoryTheory.Functor.map_id]
  map_comp f g := by
    change (chains k).map ((f.1.1 ≫ g.1.1) ⊗ₘ ((f.1.2 ≫ g.1.2) ⊗ₘ (f.2 ≫ g.2))) = _
    rw [← tensorHom_comp_tensorHom, ← tensorHom_comp_tensorHom, CategoryTheory.Functor.map_comp]

/-- Three commutative squares in a row. -/
theorem paste₃ {𝒞 : Type*} [Category 𝒞] {a b c d a' b' c' d' : 𝒞} {p : a ⟶ b} {q : b ⟶ c}
    {r : c ⟶ d} {p' : a' ⟶ b'} {q' : b' ⟶ c'} {r' : c' ⟶ d'} {f₀ : a ⟶ a'} {f₁ : b ⟶ b'}
    {f₂ : c ⟶ c'} {f₃ : d ⟶ d'} (h₁ : f₀ ≫ p' = p ≫ f₁) (h₂ : f₁ ≫ q' = q ≫ f₂)
    (h₃ : f₂ ≫ r' = r ≫ f₃) : f₀ ≫ p' ≫ q' ≫ r' = (p ≫ q ≫ r) ≫ f₃ := by
  rw [← Category.assoc, h₁, Category.assoc, ← Category.assoc f₁, h₂, Category.assoc, h₃,
    Category.assoc, Category.assoc]

/-- The Alexander-Whitney map of a pair, with its source and target written out. -/
noncomputable def awPair (K L : SSet.{u}) :
    ChainTensor.complex ((chains k).obj K) ((chains k).obj L) ⟶ (chains k).obj (K ⊗ L) :=
  (aw k).app (K, L)

theorem awPair_naturality {K K' L L' : SSet.{u}} (f : K ⟶ K') (g : L ⟶ L') :
    ChainTensor.map ((chains k).map f) ((chains k).map g) ≫ awPair k K' L' =
      awPair k K L ≫ (chains k).map (f ⊗ₘ g) :=
  (aw k).naturality ((f, g) : (K, L) ⟶ (K', L'))

/-- `(x ⊗ y) ⊗ z ↦ (x × y) × z`, in the chains of `K × (L × M)`. -/
noncomputable def awTripleLeft (K L M : SSet.{u}) :
    ChainTensor.complex (ChainTensor.complex ((chains k).obj K) ((chains k).obj L))
      ((chains k).obj M) ⟶ (chains k).obj (K ⊗ (L ⊗ M)) :=
  ChainTensor.map (awPair k K L) (𝟙 _) ≫ awPair k (K ⊗ L) M ≫ (chains k).map (prodAssoc K L M)

theorem awTripleLeft_naturality {K K' L L' M M' : SSet.{u}} (f : K ⟶ K') (g : L ⟶ L')
    (e : M ⟶ M') :
    ChainTensor.map (ChainTensor.map ((chains k).map f) ((chains k).map g)) ((chains k).map e) ≫
        awTripleLeft k K' L' M' =
      awTripleLeft k K L M ≫ (chains k).map (f ⊗ₘ (g ⊗ₘ e)) := by
  have h₁ : ChainTensor.map (ChainTensor.map ((chains k).map f) ((chains k).map g))
        ((chains k).map e) ≫ ChainTensor.map (awPair k K' L') (𝟙 _) =
      ChainTensor.map (awPair k K L) (𝟙 _) ≫
        ChainTensor.map ((chains k).map (f ⊗ₘ g)) ((chains k).map e) := by
    rw [← ChainTensor.map_comp, ← ChainTensor.map_comp, Category.comp_id, Category.id_comp,
      awPair_naturality]
  have h₂ : (chains k).map ((f ⊗ₘ g) ⊗ₘ e) ≫ (chains k).map (prodAssoc K' L' M') =
      (chains k).map (prodAssoc K L M) ≫ (chains k).map (f ⊗ₘ (g ⊗ₘ e)) := by
    rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp]
    rfl
  exact paste₃ h₁ (awPair_naturality k (f ⊗ₘ g) e) h₂

/-- `(x ⊗ y) ⊗ z ↦ x × (y × z)`. -/
noncomputable def awTriple (K L M : SSet.{u}) :
    ChainTensor.complex (ChainTensor.complex ((chains k).obj K) ((chains k).obj L))
      ((chains k).obj M) ⟶ (chains k).obj (K ⊗ (L ⊗ M)) :=
  ChainTensor.assoc _ _ _ ≫ ChainTensor.map (𝟙 _) (awPair k L M) ≫ awPair k K (L ⊗ M)

theorem awTriple_naturality {K K' L L' M M' : SSet.{u}} (f : K ⟶ K') (g : L ⟶ L') (e : M ⟶ M') :
    ChainTensor.map (ChainTensor.map ((chains k).map f) ((chains k).map g)) ((chains k).map e) ≫
        awTriple k K' L' M' =
      awTriple k K L M ≫ (chains k).map (f ⊗ₘ (g ⊗ₘ e)) := by
  have h : ChainTensor.map ((chains k).map f)
        (ChainTensor.map ((chains k).map g) ((chains k).map e)) ≫
        ChainTensor.map (𝟙 _) (awPair k L' M') =
      ChainTensor.map (𝟙 _) (awPair k L M) ≫
        ChainTensor.map ((chains k).map f) ((chains k).map (g ⊗ₘ e)) := by
    rw [← ChainTensor.map_comp, ← ChainTensor.map_comp, Category.comp_id, Category.id_comp,
      awPair_naturality]
  exact paste₃ (ChainTensor.assoc_naturality _ _ _) h (awPair_naturality k f (g ⊗ₘ e))

theorem tensorChains_map {X Y : SSet.{u} × SSet.{u}} (f : X ⟶ Y) : (tensorChains k).map f =
    ChainTensor.map ((chains k).map f.1) ((chains k).map f.2) := rfl

theorem awRight_naturality {X Y : (SSet.{u} × SSet.{u}) × SSet.{u}} (f : X ⟶ Y) :
    ChainTensor.map ((tensorChains k).map f.1) ((chains k).map f.2) ≫
        awTriple k Y.1.1 Y.1.2 Y.2 =
      awTriple k X.1.1 X.1.2 X.2 ≫ (chains k).map (f.1.1 ⊗ₘ (f.1.2 ⊗ₘ f.2)) := by
  rw [tensorChains_map]
  exact awTriple_naturality k f.1.1 f.1.2 f.2

/-- `awTriple`, as a map between the values of the two functors. -/
noncomputable def awRightApp (X : (SSet.{u} × SSet.{u}) × SSet.{u}) :
    (tensorChains₃ k).obj X ⟶ (prodChains₃ k).obj X := awTriple k X.1.1 X.1.2 X.2

theorem awRightApp_naturality {X Y : (SSet.{u} × SSet.{u}) × SSet.{u}} (f : X ⟶ Y) :
    (tensorChains₃ k).map f ≫ awRightApp k Y = awRightApp k X ≫ (prodChains₃ k).map f :=
  awRight_naturality k f

/-- `awTripleLeft`, as a map between the values of the two functors. -/
noncomputable def awLeftApp (X : (SSet.{u} × SSet.{u}) × SSet.{u}) :
    (tensorChains₃ k).obj X ⟶ (prodChains₃ k).obj X := awTripleLeft k X.1.1 X.1.2 X.2

theorem awLeft_naturality {X Y : (SSet.{u} × SSet.{u}) × SSet.{u}} (f : X ⟶ Y) :
    ChainTensor.map ((tensorChains k).map f.1) ((chains k).map f.2) ≫
        awTripleLeft k Y.1.1 Y.1.2 Y.2 =
      awTripleLeft k X.1.1 X.1.2 X.2 ≫ (chains k).map (f.1.1 ⊗ₘ (f.1.2 ⊗ₘ f.2)) := by
  rw [tensorChains_map]
  exact awTripleLeft_naturality k f.1.1 f.1.2 f.2

theorem awLeftApp_naturality {X Y : (SSet.{u} × SSet.{u}) × SSet.{u}} (f : X ⟶ Y) :
    (tensorChains₃ k).map f ≫ awLeftApp k Y = awLeftApp k X ≫ (prodChains₃ k).map f :=
  awLeft_naturality k f

/-- `(x ⊗ y) ⊗ z ↦ (x × y) × z`, for all triples. -/
noncomputable def awLeft : tensorChains₃ k ⟶ prodChains₃ k where
  app := awLeftApp k
  naturality _ _ f := awLeftApp_naturality k f

/-- `(x ⊗ y) ⊗ z ↦ x × (y × z)`, for all triples. -/
noncomputable def awRight : tensorChains₃ k ⟶ prodChains₃ k where
  app := awRightApp k
  naturality _ _ f := awRightApp_naturality k f

theorem prodChains₃_exact : AcyclicModels.ExactOnModels
    (AcyclicModels.tensorModel (fun n (pq : ChainTensor.Pair n) =>
      ((Δ[pq.1.1] : SSet.{u}), (Δ[pq.1.2] : SSet.{u})))
      (fun n (_ : PUnit.{1}) => (Δ[n] : SSet.{u}))) (prodChains₃ k) :=
  fun _ a n z hz => ((stdSimplexCone a.2.1.1.1).prod
    ((stdSimplexCone a.2.1.1.2).prod (stdSimplexCone a.1.1.2))).exact n z hz

variable {k} in
theorem awPair_zero (K L : SSet.{u}) (x : K _⦋0⦌) (y : L _⦋0⦌) :
    (awPair k K L).f 0 (ins _ _ 0 0 rfl (single x ⊗ₜ single y)) = single (K := K ⊗ L) (x, y) :=
  aw₀_single (k := k) (K, L) x y

variable {k} in
/-- The generator `(x ⊗ y) ⊗ z` in degree zero. -/
noncomputable def pt₃ {K L M : SSet.{u}} (x : K _⦋0⦌) (y : L _⦋0⦌) (z : M _⦋0⦌) :
    (ChainTensor.complex (ChainTensor.complex ((chains k).obj K) ((chains k).obj L))
      ((chains k).obj M)).X 0 :=
  ins _ _ 0 0 rfl
      (ins ((chains k).obj K) ((chains k).obj L) 0 0 rfl (single x ⊗ₜ single y) ⊗ₜ single z)

theorem awTriple_zero {K L M : SSet.{u}} (x : K _⦋0⦌) (y : L _⦋0⦌) (z : M _⦋0⦌) :
    (awTriple k K L M).f 0 (pt₃ x y z) = single (K := K ⊗ (L ⊗ M)) (x, (y, z)) := by
  have e₁ : (ChainTensor.assoc _ _ _).f 0 (pt₃ (k := k) x y z) =
      ins _ (complex ((chains k).obj L) ((chains k).obj M)) 0 0 rfl
        (single x ⊗ₜ ins _ _ 0 0 rfl (single y ⊗ₜ single z)) :=
    assocAux_ins (p := 0) (q := 0) (r := 0) (m := 0) (s := 0) (n := 0) rfl rfl rfl rfl _ _ _
  have e₂ : (ChainTensor.map (𝟙 ((chains k).obj K)) (awPair k L M)).f 0
      (ins _ (complex ((chains k).obj L) ((chains k).obj M)) 0 0 rfl
        (single x ⊗ₜ ins _ _ 0 0 rfl (single y ⊗ₜ single z))) =
      ins _ _ 0 0 rfl (single x ⊗ₜ single (K := L ⊗ M) (y, z)) :=
    (mapAux_tmul _ _ _ _ _).trans (congrArg (fun t => ins ((chains k).obj K)
      ((chains k).obj (L ⊗ M)) 0 0 rfl (single x ⊗ₜ t)) (awPair_zero L M y z))
  refine (congrArg (fun t => (awPair k K (L ⊗ M)).f 0
    ((ChainTensor.map (𝟙 ((chains k).obj K)) (awPair k L M)).f 0 t)) e₁).trans ?_
  exact (congrArg ((awPair k K (L ⊗ M)).f 0) e₂).trans (awPair_zero K (L ⊗ M) x (y, z))

theorem awTripleLeft_zero {K L M : SSet.{u}} (x : K _⦋0⦌) (y : L _⦋0⦌) (z : M _⦋0⦌) :
    (awTripleLeft k K L M).f 0 (pt₃ x y z) = single (K := K ⊗ (L ⊗ M)) (x, (y, z)) := by
  have e₂ : (ChainTensor.map (awPair k K L) (𝟙 ((chains k).obj M))).f 0 (pt₃ x y z) =
      ins _ _ 0 0 rfl (single (K := K ⊗ L) (x, y) ⊗ₜ single z) :=
    (mapAux_tmul _ _ _ _ _).trans (congrArg (fun t => ins ((chains k).obj (K ⊗ L))
      ((chains k).obj M) 0 0 rfl (t ⊗ₜ single z)) (awPair_zero K L x y))
  refine (congrArg (fun t => ((chains k).map (prodAssoc K L M)).f 0
    ((awPair k (K ⊗ L) M).f 0 t)) e₂).trans ?_
  exact (congrArg (((chains k).map (prodAssoc K L M)).f 0) (awPair_zero (K ⊗ L) M (x, y) z)).trans
    (chains_map_single _ _)

theorem homologyMap_awLeft (X : (SSet.{u} × SSet.{u}) × SSet.{u}) (n : ℕ) :
    HomologicalComplex.homologyMap ((awLeft k).app X) n =
      HomologicalComplex.homologyMap ((awRight k).app X) n := by
  refine AcyclicModels.homologyMap_eq_of_family _
    (AcyclicModels.FreeOnFamily.tensor (tensorFree k) fun n => (chainsFree n).toFamily)
    (prodChains₃_exact k) (awLeft k) (awRight k) (fun a => ⟨0, ?_⟩) X n
  obtain ⟨⟨⟨m, r⟩, h⟩, ⟨⟨p, q⟩, h'⟩, ⟨⟩⟩ := a
  obtain ⟨rfl, rfl⟩ : m = 0 ∧ r = 0 := by
    rw [Finset.mem_antidiagonal] at h
    omega
  obtain ⟨rfl, rfl⟩ : p = 0 ∧ q = 0 := by
    rw [Finset.mem_antidiagonal] at h'
    change p + q = 0 at h'
    omega
  rw [map_zero, eq_comm, sub_eq_zero]
  let ι := yonedaEquiv (𝟙 (Δ[0] : SSet.{u}))
  exact (awTripleLeft_zero k ι ι ι).trans (awTriple_zero k ι ι ι).symm

theorem homologyMap_awTriple (K L M : SSet.{u}) (n : ℕ) :
    HomologicalComplex.homologyMap (awTripleLeft k K L M) n =
      HomologicalComplex.homologyMap (awTriple k K L M) n :=
  homologyMap_awLeft k ((K, L), M) n

end SSet
