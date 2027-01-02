import Mathlib.LinearAlgebra.DirectSum.TensorProduct
import Mathlib.RingTheory.Coalgebra.Hom
import MathlibExt.SplitChains
import MathlibExt.ConvolutionAlgebra
import MathlibExt.HomologyCross

/-!
# The homology of a simplicial set as a coalgebra

Let `k` be a commutative ring over which the chains of simplicial sets split (`SSet.SplitChains`), for
example a commutative `ℚ`-algebra.

* `SSet.HT k K`: the total homology `⨁ n, H_n(K; k)`.
* `SSet.crossT`: the cross product `HT k K ⊗ HT k L ≃ HT k (K × L)`.
* `SSet.HT` is a coalgebra: the comultiplication is the map induced by the diagonal, followed by the
  inverse of the cross product, and the counit is the augmentation.
* `SSet.HTcoalgHom`: a map of simplicial sets induces a map of coalgebras.
* `SSet.comul_cocomm`: the comultiplication is cocommutative with the sign `(-1)^(p q)`.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct DirectSum

universe u

namespace SSet

open EZ

section Total

variable (k : Type u) [CommRing k]

/-- The total homology of a simplicial set. -/
def HT (K : SSet.{u}) : Type u := ⨁ n, H k K n

noncomputable instance (K : SSet.{u}) : AddCommGroup (HT k K) :=
  inferInstanceAs (AddCommGroup (⨁ n, H k K n))

noncomputable instance (K : SSet.{u}) : Module k (HT k K) :=
  inferInstanceAs (Module k (⨁ n, H k K n))

/-- The inclusion of `H_n`. -/
noncomputable def ι (K : SSet.{u}) (n : ℕ) : H k K n →ₗ[k] HT k K :=
  DirectSum.lof k ℕ (fun n => H k K n) n

/-- The projection to `H_n`. -/
noncomputable def π (K : SSet.{u}) (n : ℕ) : HT k K →ₗ[k] H k K n :=
  DirectSum.component k ℕ (fun n => H k K n) n

variable {k} {K L M K' L' : SSet.{u}}

theorem π_ι (n : ℕ) (x : H k K n) : π k K n (ι k K n x) = x :=
  DirectSum.component.lof_self (M := fun n => H k K n) k n x

theorem π_ι_ne {m n : ℕ} (h : m ≠ n) (x : H k K m) : π k K n (ι k K m x) = 0 :=
  (DirectSum.component.of (M := fun n => H k K n) k n m x).trans (dif_neg h)

theorem HT_ext {x y : HT k K} (h : ∀ n, π k K n x = π k K n y) : x = y :=
  DFinsupp.ext h

theorem ι_injective (n : ℕ) : Function.Injective (ι k K n) :=
  Function.LeftInverse.injective (π_ι n)

theorem HT_hom_ext {N : Type*} [AddCommGroup N] [Module k N] {f g : HT k K →ₗ[k] N}
    (h : ∀ n x, f (ι k K n x) = g (ι k K n x)) : f = g :=
  DirectSum.linearMap_ext k fun n => LinearMap.ext (h n)

theorem HT_induction {p : HT k K → Prop} (x : HT k K) (h0 : p 0) (hι : ∀ n x, p (ι k K n x))
    (ha : ∀ x y, p x → p y → p (x + y)) : p x :=
  DirectSum.induction_on x h0 hι ha

theorem HT_hom_ext₂ {N : Type*} [AddCommGroup N] [Module k N] {f g : HT k K ⊗[k] HT k L →ₗ[k] N}
    (h : ∀ p q x y, f (ι k K p x ⊗ₜ ι k L q y) = g (ι k K p x ⊗ₜ ι k L q y)) : f = g :=
  TensorProduct.ext <| HT_hom_ext fun p x => HT_hom_ext fun q y => h p q x y

theorem HT_hom_ext₃ {N : Type*} [AddCommGroup N] [Module k N]
    {f g : (HT k K ⊗[k] HT k L) ⊗[k] HT k M →ₗ[k] N}
    (h : ∀ p q r x y z, f ((ι k K p x ⊗ₜ ι k L q y) ⊗ₜ ι k M r z) =
      g ((ι k K p x ⊗ₜ ι k L q y) ⊗ₜ ι k M r z)) : f = g :=
  TensorProduct.ext <| HT_hom_ext₂ fun p q x y => HT_hom_ext fun r z => h p q r x y z

variable (k) in
/-- The map induced on total homology. -/
noncomputable def HTmap (f : K ⟶ L) : HT k K →ₗ[k] HT k L :=
  DirectSum.lmap fun n => Hmap k f n

theorem HTmap_ι (f : K ⟶ L) (n : ℕ) (x : H k K n) :
    HTmap k f (ι k K n x) = ι k L n (Hmap k f n x) :=
  DirectSum.lmap_lof (fun n => Hmap k f n) n x

theorem HTmap_id (x : HT k K) : HTmap k (𝟙 K) x = x := by
  refine LinearMap.congr_fun (g := LinearMap.id) (HT_hom_ext fun n x => ?_) x
  rw [HTmap_ι, Hmap_id]
  rfl

theorem HTmap_comp (f : K ⟶ L) (g : L ⟶ M) (x : HT k K) :
    HTmap k (f ≫ g) x = HTmap k g (HTmap k f x) := by
  refine LinearMap.congr_fun (g := HTmap k g ∘ₗ HTmap k f) (HT_hom_ext fun n x => ?_) x
  rw [LinearMap.comp_apply, HTmap_ι, HTmap_ι, HTmap_ι, Hmap_comp]

/-! ### The cross product -/

variable (k K L) in
/-- The bidegrees of the tensor product. -/
abbrev Bi (pq : ℕ × ℕ) : Type u := H k K pq.1 ⊗[k] H k L pq.2

variable (k K L) in
/-- The cross products of all bidegrees. -/
noncomputable def crossP : (⨁ pq, Bi k K L pq) →ₗ[k] HT k (K ⊗ L) :=
  DirectSum.toModule k (ℕ × ℕ) _ fun pq => ι k (K ⊗ L) (pq.1 + pq.2) ∘ₗ cross rfl

theorem crossP_lof (pq : ℕ × ℕ) (t : H k K pq.1 ⊗[k] H k L pq.2) :
    crossP k K L (DirectSum.lof k (ℕ × ℕ) (Bi k K L) pq t) =
      ι k (K ⊗ L) (pq.1 + pq.2) (cross rfl t) :=
  DirectSum.toModule_lof (M := Bi k K L) (N := HT k (K ⊗ L))
    (φ := fun pq => ι k (K ⊗ L) (pq.1 + pq.2) ∘ₗ cross rfl) k pq t

variable (k K L) in
/-- The cross product on total homology. -/
noncomputable def crossT : HT k K ⊗[k] HT k L →ₗ[k] HT k (K ⊗ L) :=
  crossP k K L ∘ₗ (TensorProduct.directSum k k (fun n => H k K n) (fun n => H k L n)).toLinearMap

theorem ι_cross {p q n : ℕ} (h : p + q = n) (t : H k K p ⊗[k] H k L q) :
    ι k (K ⊗ L) n (cross h t) = ι k (K ⊗ L) (p + q) (cross rfl t) := by
  subst h; rfl

theorem crossT_ι {p q n : ℕ} (h : p + q = n) (x : H k K p) (y : H k L q) :
    crossT k K L (ι k K p x ⊗ₜ ι k L q y) = ι k (K ⊗ L) n (cross h (x ⊗ₜ y)) := by
  rw [ι_cross]
  refine (congrArg (crossP k K L) (TensorProduct.directSum_lof_tmul_lof
    (M₁ := fun n => H k K n) (M₂ := fun n => H k L n) k k p x q y)).trans ?_
  exact crossP_lof (p, q) _

theorem crossT_naturality (f : K ⟶ K') (g : L ⟶ L') (t : HT k K ⊗[k] HT k L) :
    crossT k K' L' (TensorProduct.map (HTmap k f) (HTmap k g) t) =
      HTmap k (f ⊗ₘ g) (crossT k K L t) := by
  refine LinearMap.congr_fun (f := crossT k K' L' ∘ₗ TensorProduct.map (HTmap k f) (HTmap k g))
    (g := HTmap k (f ⊗ₘ g) ∘ₗ crossT k K L) (HT_hom_ext₂ fun p q x y => ?_) t
  rw [LinearMap.comp_apply, LinearMap.comp_apply, TensorProduct.map_tmul, HTmap_ι, HTmap_ι,
    crossT_ι rfl, crossT_ι rfl, HTmap_ι, cross_naturality]

theorem crossT_assoc (t : (HT k K ⊗[k] HT k L) ⊗[k] HT k M) :
    HTmap k (prodAssoc K L M) (crossT k (K ⊗ L) M ((crossT k K L).rTensor _ t)) =
      crossT k K (L ⊗ M) ((crossT k L M).lTensor _ (TensorProduct.assoc k _ _ _ t)) := by
  refine LinearMap.congr_fun (f := HTmap k (prodAssoc K L M) ∘ₗ crossT k (K ⊗ L) M ∘ₗ
    (crossT k K L).rTensor _) (g := crossT k K (L ⊗ M) ∘ₗ (crossT k L M).lTensor _ ∘ₗ
    (TensorProduct.assoc k _ _ _).toLinearMap) (HT_hom_ext₃ fun p q r x y z => ?_) t
  change HTmap k (prodAssoc K L M) (crossT k (K ⊗ L) M
      (crossT k K L (ι k K p x ⊗ₜ ι k L q y) ⊗ₜ ι k M r z)) =
    crossT k K (L ⊗ M) (ι k K p x ⊗ₜ crossT k L M (ι k L q y ⊗ₜ ι k M r z))
  rw [crossT_ι rfl, crossT_ι rfl, crossT_ι rfl, crossT_ι (add_assoc p q r).symm, HTmap_ι,
    cross_assoc rfl rfl rfl (add_assoc p q r).symm]

/-! ### The Künneth theorem -/

theorem π_crossP (n : ℕ) (t : ⨁ pq, Bi k K L pq) :
    π k (K ⊗ L) n (crossP k K L t) =
      ∑ pq : ChainTensor.Pair n, cross (ChainTensor.sum_eq pq) (t pq.1) := by
  induction t using DirectSum.induction_on with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, ← Finset.sum_add_distrib]; simp
  | of i t =>
    refine (congrArg _ (crossP_lof i t)).trans ?_
    by_cases h : i.1 + i.2 = n
    · subst h
      rw [π_ι, Finset.sum_eq_single (ChainTensor.pr i.1 i.2 rfl)]
      · exact congrArg _ (DirectSum.of_eq_same (β := Bi k K L) i t).symm
      · intro b _ hb
        exact (congrArg _ (DirectSum.of_eq_of_ne (β := Bi k K L) _ _ _
          fun e => hb (Subtype.ext e))).trans (map_zero _)
      · exact fun h => absurd (Finset.mem_univ _) h
    · rw [π_ι_ne h, Finset.sum_eq_zero]
      intro b _
      exact (congrArg _ (DirectSum.of_eq_of_ne (β := Bi k K L) _ _ _
        fun e => h (by rw [← e]; exact ChainTensor.sum_eq b))).trans (map_zero _)

theorem sum_cross (n : ℕ) (t : ∀ pq : ChainTensor.Pair n, H k K pq.1.1 ⊗[k] H k L pq.1.2) :
    ∑ pq : ChainTensor.Pair n, cross (ChainTensor.sum_eq pq) (t pq) =
      (HomologicalComplex.homologyMap (awPair k K L) n).hom (ChainTensor.kunneth _ _ n t) := by
  rw [ChainTensor.kunneth, LinearMap.sum_apply, map_sum]
  rfl

variable [SplitChains k]

variable (k K L) in
/-- **The Künneth theorem**: the cross product on total homology is bijective. -/
theorem crossT_bijective : Function.Bijective (crossT k K L) := by
  have hb : ∀ n, Function.Bijective fun t => (HomologicalComplex.homologyMap (awPair k K L) n).hom
      (ChainTensor.kunneth _ _ n t) := fun n =>
    (homologyMap_aw_bijective (K, L) n).comp (ChainTensor.kunneth_bijective _ _ n)
  refine Function.Bijective.comp (g := crossP k K L) ⟨?_, ?_⟩ (TensorProduct.directSum k k
    (fun n => H k K n) (fun n => H k L n)).bijective
  · rw [injective_iff_map_eq_zero]
    intro t ht
    refine DFinsupp.ext fun pq => ?_
    have h1 := (sum_cross (pq.1 + pq.2) fun a => t a.1).symm.trans (π_crossP (pq.1 + pq.2) t).symm
    rw [ht, map_zero] at h1
    have h2 := (hb _).1 (h1.trans (by simp : _ = (HomologicalComplex.homologyMap (awPair k K L)
      (pq.1 + pq.2)).hom (ChainTensor.kunneth _ _ _ 0)).symm.symm)
    exact congrFun h2 (ChainTensor.pr pq.1 pq.2 rfl)
  · intro z
    induction z using HT_induction with
    | h0 => exact ⟨0, map_zero _⟩
    | ha x y hx hy =>
      obtain ⟨a, rfl⟩ := hx
      obtain ⟨b, rfl⟩ := hy
      exact ⟨a + b, map_add _ _ _⟩
    | hι n z =>
      obtain ⟨t, rfl⟩ := (hb n).2 z
      refine ⟨∑ pq, DirectSum.lof k (ℕ × ℕ) (Bi k K L) pq.1 (t pq), ?_⟩
      beta_reduce
      rw [map_sum, ← sum_cross, map_sum]
      exact Finset.sum_congr rfl fun pq _ => (crossP_lof pq.1 _).trans (ι_cross _ _).symm

variable (k K L) in
/-- The cross product on total homology, as an equivalence. -/
noncomputable def crossE : HT k K ⊗[k] HT k L ≃ₗ[k] HT k (K ⊗ L) :=
  LinearEquiv.ofBijective (crossT k K L) (crossT_bijective k K L)

theorem crossT_symm_apply (z : HT k (K ⊗ L)) : crossT k K L ((crossE k K L).symm z) = z :=
  (crossE k K L).apply_symm_apply z

end Total

/-! ### The augmentation -/

section Aug

variable {k : Type u} [CommRing k] {K L : SSet.{u}}

variable (k K) in
/-- The sum of the coefficients of a chain of degree zero. -/
noncomputable def augChain : ((chains k).obj K).X 0 →ₗ[k] k :=
  (chainsBasis K 0).constr k fun _ => (1 : k)

theorem augChain_single (v : K _⦋0⦌) : augChain k K (single v) = 1 := by
  rw [← chainsBasis_apply, augChain, Module.Basis.constr_basis]

variable (k K) in
/-- The augmentation `H_0(K; k) → k`. -/
noncomputable def aug : H k K 0 →ₗ[k] k :=
  ChainTensor.desc (augChain k K ∘ₗ Submodule.subtype _) fun w => by
    refine mem_of_single (LinearMap.ker (augChain k K ∘ₗ (((chains k).obj K).d 1 0).hom))
      (fun x => ?_) w
    change augChain k K (((chains k).obj K).d 1 0 (single x)) = 0
    rw [chains_d_single, Fin.sum_univ_two]
    simp [augChain_single]

theorem aug_point (v : K _⦋0⦌) : aug k K (point k v) = 1 :=
  (ChainTensor.desc_cls _ _ _).trans (augChain_single v)

/-- The classes of the vertices generate the homology of degree zero. -/
theorem H_zero_induction {S : Submodule k (H k K 0)} (h : ∀ v, point k v ∈ S) (x : H k K 0) :
    x ∈ S := by
  obtain ⟨z, rfl⟩ := ChainTensor.cls_surjective _ 0 x
  let j : ((chains k).obj K).X 0 →ₗ[k] H k K 0 := ChainTensor.cls _ 0 ∘ₗ
    LinearMap.codRestrict _ LinearMap.id fun z => ChainTensor.mem_Z_zero z
  exact mem_of_single (S.comap j) h z.1

theorem aug_Hmap (f : K ⟶ L) (x : H k K 0) : aug k L (Hmap k f 0 x) = aug k K x := by
  have := H_zero_induction (S := LinearMap.ker (aug k L ∘ₗ Hmap k f 0 - aug k K)) (fun v => by
    rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.comp_apply, Hmap_point, aug_point,
      aug_point, sub_self]) x
  exact sub_eq_zero.1 this

/-- The positive homology of a contractible simplicial set is zero. -/
theorem H_eq_zero_of_cone (c : Cone K) {n : ℕ} (hn : n ≠ 0) (x : H k K n) : x = 0 := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  obtain ⟨⟨z, hz⟩, rfl⟩ := ChainTensor.cls_surjective _ _ x
  obtain ⟨w, hw⟩ := c.exact n z ((ChainTensor.mem_Z_succ z).1 hz)
  subst hw
  exact ChainTensor.cls_d w

theorem snd_cross_zero {q : ℕ} (x : H k K 0) (y : H k L q) :
    Hmap k (snd K L) q (cross (zero_add q) (x ⊗ₜ y)) = aug k K x • y := by
  have := H_zero_induction (S := LinearMap.ker (Hmap k (snd K L) q ∘ₗ cross (zero_add q) ∘ₗ
    (TensorProduct.mk k _ _).flip y - (aug k K).smulRight y)) (fun v => by
      rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smulRight_apply, aug_point, one_smul,
        sub_eq_zero]
      exact snd_cross_point v y) x
  exact sub_eq_zero.1 this

theorem fst_cross_zero {p : ℕ} (x : H k K p) (y : H k L 0) :
    Hmap k (fst K L) p (cross (add_zero p) (x ⊗ₜ y)) = aug k L y • x := by
  have := H_zero_induction (S := LinearMap.ker (Hmap k (fst K L) p ∘ₗ cross (add_zero p) ∘ₗ
    TensorProduct.mk k _ _ x - (aug k L).smulRight x)) (fun v => by
      rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smulRight_apply, aug_point, one_smul,
        sub_eq_zero]
      exact fst_cross_point x v) y
  exact sub_eq_zero.1 this

theorem snd_cross_pos {p q n : ℕ} (h : p + q = n) (hp : p ≠ 0) (x : H k K p) (y : H k L q) :
    Hmap k (snd K L) n (cross h (x ⊗ₜ y)) = 0 := by
  have h1 := cross_naturality h (toPt K) (𝟙 L) x y
  rw [H_eq_zero_of_cone (stdSimplexCone 0) hp (Hmap k (toPt K) p x), zero_tmul, map_zero] at h1
  have h2 : snd K L = (toPt K ⊗ₘ 𝟙 L) ≫ snd Δ[0] L := rfl
  rw [h2, Hmap_comp, ← h1, map_zero]

theorem fst_cross_pos {p q n : ℕ} (h : p + q = n) (hq : q ≠ 0) (x : H k K p) (y : H k L q) :
    Hmap k (fst K L) n (cross h (x ⊗ₜ y)) = 0 := by
  have h1 := cross_naturality h (𝟙 K) (toPt L) x y
  rw [H_eq_zero_of_cone (stdSimplexCone 0) hq (Hmap k (toPt L) q y), tmul_zero, map_zero] at h1
  have h2 : fst K L = (𝟙 K ⊗ₘ toPt L) ≫ fst K Δ[0] := rfl
  rw [h2, Hmap_comp, ← h1, map_zero]

variable (k K) in
/-- The augmentation of the total homology. -/
noncomputable def augT : HT k K →ₗ[k] k := aug k K ∘ₗ π k K 0

theorem augT_ι_zero (x : H k K 0) : augT k K (ι k K 0 x) = aug k K x :=
  congrArg (aug k K) (π_ι 0 x)

theorem augT_ι {n : ℕ} (hn : n ≠ 0) (x : H k K n) : augT k K (ι k K n x) = 0 :=
  (congrArg (aug k K) (π_ι_ne hn x)).trans (map_zero _)

theorem augT_HTmap (f : K ⟶ L) (x : HT k K) : augT k L (HTmap k f x) = augT k K x := by
  refine LinearMap.congr_fun (f := augT k L ∘ₗ HTmap k f) (HT_hom_ext fun n x => ?_) x
  rw [LinearMap.comp_apply, HTmap_ι]
  by_cases hn : n = 0
  · subst hn
    rw [augT_ι_zero, augT_ι_zero, aug_Hmap]
  · rw [augT_ι hn, augT_ι hn]

theorem snd_crossT (t : HT k K ⊗[k] HT k L) :
    HTmap k (snd K L) (crossT k K L t) = TensorProduct.lid k _ ((augT k K).rTensor _ t) := by
  refine LinearMap.congr_fun (f := HTmap k (snd K L) ∘ₗ crossT k K L)
    (g := (TensorProduct.lid k _).toLinearMap ∘ₗ (augT k K).rTensor _)
    (HT_hom_ext₂ fun p q x y => ?_) t
  change HTmap k (snd K L) (crossT k K L _) = augT k K (ι k K p x) • ι k L q y
  by_cases hp : p = 0
  · subst hp
    rw [crossT_ι (zero_add q), HTmap_ι, snd_cross_zero, augT_ι_zero, map_smul]
  · rw [crossT_ι rfl, HTmap_ι, snd_cross_pos rfl hp, augT_ι hp, map_zero, zero_smul]

theorem fst_crossT (t : HT k K ⊗[k] HT k L) :
    HTmap k (fst K L) (crossT k K L t) = TensorProduct.rid k _ ((augT k L).lTensor _ t) := by
  refine LinearMap.congr_fun (f := HTmap k (fst K L) ∘ₗ crossT k K L)
    (g := (TensorProduct.rid k _).toLinearMap ∘ₗ (augT k L).lTensor _)
    (HT_hom_ext₂ fun p q x y => ?_) t
  change HTmap k (fst K L) (crossT k K L _) = augT k L (ι k L q y) • ι k K p x
  by_cases hq : q = 0
  · subst hq
    rw [crossT_ι (add_zero p), HTmap_ι, fst_cross_zero, augT_ι_zero, map_smul]
  · rw [crossT_ι rfl, HTmap_ι, fst_cross_pos rfl hq, augT_ι hq, map_zero, zero_smul]

end Aug

/-! ### The coalgebra -/

section Coalgebra

variable {k : Type u} [CommRing k] [SplitChains k] {K L : SSet.{u}}

/-- The diagonal. -/
def diag (K : SSet.{u}) : K ⟶ K ⊗ K where
  app _ := TypeCat.ofHom fun x => (x, x)
  naturality _ _ _ := rfl

variable (k K) in
/-- The comultiplication of the total homology. -/
noncomputable def comulT : HT k K →ₗ[k] HT k K ⊗[k] HT k K :=
  (crossE k K K).symm.toLinearMap ∘ₗ HTmap k (diag K)

theorem crossT_comulT (x : HT k K) : crossT k K K (comulT k K x) = HTmap k (diag K) x :=
  crossT_symm_apply _

theorem crossT_rTensor_comulT (t : HT k K ⊗[k] HT k L) :
    crossT k (K ⊗ K) L ((crossT k K K).rTensor _ ((comulT k K).rTensor _ t)) =
      HTmap k (diag K ⊗ₘ 𝟙 L) (crossT k K L t) := by
  rw [← crossT_naturality, ← LinearMap.comp_apply (LinearMap.rTensor _ _), ← LinearMap.rTensor_comp]
  congr 2
  refine TensorProduct.ext' fun x y => ?_
  rw [LinearMap.rTensor_tmul, TensorProduct.map_tmul, HTmap_id, LinearMap.comp_apply, crossT_comulT]

theorem crossT_lTensor_comulT (t : HT k K ⊗[k] HT k L) :
    crossT k K (L ⊗ L) ((crossT k L L).lTensor _ ((comulT k L).lTensor _ t)) =
      HTmap k (𝟙 K ⊗ₘ diag L) (crossT k K L t) := by
  rw [← crossT_naturality, ← LinearMap.comp_apply (LinearMap.lTensor _ _), ← LinearMap.lTensor_comp]
  congr 2
  refine TensorProduct.ext' fun x y => ?_
  rw [LinearMap.lTensor_tmul, TensorProduct.map_tmul, HTmap_id, LinearMap.comp_apply, crossT_comulT]

/-- The total homology of a simplicial set is a coalgebra. -/
noncomputable instance (K : SSet.{u}) : Coalgebra k (HT k K) where
  comul := comulT k K
  counit := augT k K
  coassoc := by
    refine LinearMap.ext fun x => (crossT_bijective k K (K ⊗ K)).1.comp
      ((crossE k K K).lTensor (HT k K)).injective ?_
    change crossT k K (K ⊗ K) ((crossT k K K).lTensor _ (TensorProduct.assoc k _ _ _
      ((comulT k K).rTensor _ (comulT k K x)))) = crossT k K (K ⊗ K) ((crossT k K K).lTensor _
        ((comulT k K).lTensor _ (comulT k K x)))
    rw [← crossT_assoc, crossT_rTensor_comulT, crossT_lTensor_comulT, crossT_comulT, ← HTmap_comp,
      ← HTmap_comp, ← HTmap_comp]
    rfl
  rTensor_counit_comp_comul := LinearMap.ext fun x => (TensorProduct.lid k _).injective <| by
    refine (snd_crossT (comulT k K x)).symm.trans ?_
    rw [crossT_comulT, ← HTmap_comp]
    exact (HTmap_id x).trans (one_smul k x).symm
  lTensor_counit_comp_comul := LinearMap.ext fun x => (TensorProduct.rid k _).injective <| by
    refine (fst_crossT (comulT k K x)).symm.trans ?_
    rw [crossT_comulT, ← HTmap_comp]
    exact (HTmap_id x).trans (one_smul k x).symm

variable (k) in
/-- A map of simplicial sets induces a map of coalgebras on total homology. -/
noncomputable def HTcoalgHom (f : K ⟶ L) : HT k K →ₗc[k] HT k L where
  toLinearMap := HTmap k f
  counit_comp := LinearMap.ext (augT_HTmap f)
  map_comp_comul := LinearMap.ext fun x => (crossT_bijective k L L).1 <| by
    refine (crossT_naturality f f (comulT k K x)).trans ?_
    refine Eq.trans ?_ (crossT_comulT (HTmap k f x)).symm
    rw [crossT_comulT, ← HTmap_comp, ← HTmap_comp]
    rfl

/-! ### Commutativity and the grading -/

variable (k K L) in
/-- The exchange of the factors of the tensor product, with its sign. -/
noncomputable def braidT : HT k K ⊗[k] HT k L →ₗ[k] HT k L ⊗[k] HT k K :=
  (crossE k L K).symm.toLinearMap ∘ₗ HTmap k (exch K L) ∘ₗ crossT k K L

theorem braidT_ι (p q : ℕ) (x : H k K p) (y : H k L q) :
    braidT k K L (ι k K p x ⊗ₜ ι k L q y) =
      ((-1 : k) ^ (p * q)) • (ι k L q y ⊗ₜ ι k K p x) := by
  refine (crossT_bijective k L K).1 ?_
  refine (crossT_symm_apply _).trans ?_
  change HTmap k (exch K L) (crossT k K L _) = _
  rw [crossT_ι rfl, HTmap_ι, cross_swap rfl (add_comm q p), map_smul, map_smul,
    crossT_ι (add_comm q p)]

theorem braidT_comul (x : HT k K) :
    braidT k K K (Coalgebra.comul x) = Coalgebra.comul (R := k) x := by
  refine (crossT_bijective k K K).1 ((crossT_symm_apply _).trans ?_)
  change HTmap k (exch K K) (crossT k K K (comulT k K x)) = crossT k K K (comulT k K x)
  rw [crossT_comulT, ← HTmap_comp]
  rfl

variable (k K) in
/-- The grading of the total homology. -/
noncomputable def gr (n : ℕ) : Submodule k (HT k K) := LinearMap.range (ι k K n)

omit [SplitChains k] in
theorem iSup_gr : ⨆ n, gr k K n = ⊤ := by
  refine eq_top_iff.2 fun x _ => ?_
  induction x using HT_induction with
  | h0 => exact zero_mem _
  | ha x y hx hy => exact add_mem (hx trivial) (hy trivial)
  | hι n x => exact Submodule.mem_iSup_of_mem n ⟨x, rfl⟩

theorem comul_mem_gr (n : ℕ) (x : HT k K) (hx : x ∈ gr k K n) :
    Coalgebra.comul (R := k) x ∈ Convolution.tensorDegree (gr k K) n := by
  obtain ⟨x, rfl⟩ := hx
  obtain ⟨t, ht⟩ := ((homologyMap_aw_bijective (K, K) n).comp
    (ChainTensor.kunneth_bijective _ _ n)).2 (Hmap k (diag K) n x)
  have e : Coalgebra.comul (R := k) (ι k K n x) =
      ∑ pq : ChainTensor.Pair n, TensorProduct.map (ι k K pq.1.1) (ι k K pq.1.2) (t pq) := by
    refine (crossT_bijective k K K).1 ((crossT_comulT _).trans ?_)
    rw [HTmap_ι, ← ht, map_sum]
    refine (congrArg (ι k (K ⊗ K) n) (sum_cross n t).symm).trans ?_
    rw [map_sum]
    refine Finset.sum_congr rfl fun pq _ => ?_
    refine LinearMap.congr_fun (f := ι k (K ⊗ K) n ∘ₗ cross (ChainTensor.sum_eq pq))
      (g := crossT k K K ∘ₗ TensorProduct.map (ι k K pq.1.1) (ι k K pq.1.2))
      (TensorProduct.ext' fun x y => ?_) (t pq)
    exact (crossT_ι (ChainTensor.sum_eq pq) x y).symm
  rw [e]
  refine sum_mem fun pq _ => ?_
  induction t pq using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact zero_mem _
  | add x y hx hy => rw [map_add]; exact add_mem hx hy
  | tmul x y =>
    have := Convolution.tmul_mem_tensorDegree (F := gr k K) (i := pq.1.1) (j := pq.1.2)
      (a := ι k K _ x) (b := ι k K _ y) ⟨x, rfl⟩ ⟨y, rfl⟩
    rwa [ChainTensor.sum_eq pq] at this

end Coalgebra

end SSet
