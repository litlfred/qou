import MathlibExt.HomologicalStability
import MathlibExt.PowerMapHomology

/-!
# The homology of a power of a group in low degrees

Let `A` and `K` be groups, and let `k` be a commutative ring over which chains split. For a subset of the
coordinates of `A^m` there is the endomorphism of `A^m × K` that keeps these coordinates and `K`, and takes
the other coordinates to `1`.

* `KTheory.sum_cut_eq_zero`: the alternating sum of these endomorphisms over all subsets is zero on the
  homology of degree `q < m`. So a class of degree `q` is a combination of classes for which one of the
  coordinates is trivial.
* `KTheory.sum_powProd_eq_zero`: let `f_1, …, f_m : M → N` be homomorphisms of abelian groups. The
  alternating sum of the maps on homology given by the products of the `f_i` over all subsets is zero in degree
  `q < m`. So the map on `H_q` is a polynomial function of degree `q` of the homomorphism.
-/

open groupHomology TensorProduct

namespace KTheory

universe u

variable (k : Type u) [CommRing k]

noncomputable section

/-- Two linear maps on the homology of a product agree if they agree on cross products. -/
theorem cross_ext [SSet.SplitChains k] {G H : Type u} [Group G] [Group H] {n : ℕ} {M : Type*}
    [AddCommGroup M] [Module k M] {f g : groupHomology (Rep.trivial k (G × H) k) n →ₗ[k] M}
    (h : ∀ (p q : ℕ) (hpq : p + q = n) (a : groupHomology (Rep.trivial k G k) p)
      (b : groupHomology (Rep.trivial k H k) q), f (cross k hpq (a ⊗ₜ b)) = g (cross k hpq (a ⊗ₜ b))) :
    f = g := by
  refine LinearMap.ext fun x => ?_
  obtain ⟨y, rfl⟩ := (kunneth_bijective (k := k) (G := G) (H := H) n).2 x
  rw [kunneth_apply, map_sum, map_sum]
  refine Finset.sum_congr rfl fun pq _ => ?_
  refine LinearMap.congr_fun (f := f ∘ₗ cross k _) (g := g ∘ₗ cross k _) ?_ (y pq)
  exact TensorProduct.ext' fun a b => h _ _ _ a b

theorem homologyMap_cross {G G' H H' : Type u} [Group G] [Group G'] [Group H] [Group H'] (f : G →* G')
    (g : H →* H') {p q n : ℕ} (h : p + q = n) (a : groupHomology (Rep.trivial k G k) p)
    (b : groupHomology (Rep.trivial k H k) q) : homologyMap k (f.prodMap g) n (cross k h (a ⊗ₜ b)) =
      cross k h (homologyMap k f p a ⊗ₜ homologyMap k g q b) :=
  (cross_naturality f g h (a ⊗ₜ b)).symm

/-- The sign of a subset: `-1` for each coordinate that is left out. -/
def cutSign {m : ℕ} (ε : Fin m → Bool) : ℤˣ := ∏ i, if ε i then 1 else -1

theorem cutSign_cons {m : ℕ} (b : Bool) (ε : Fin m → Bool) :
    cutSign (Fin.cons b ε : Fin (m + 1) → Bool) = (if b then 1 else -1) * cutSign ε := by
  rw [cutSign, Fin.prod_univ_succ]
  rfl

theorem sum_cons {m : ℕ} {M : Type*} [AddCommMonoid M] (f : (Fin (m + 1) → Bool) → M) :
    ∑ ε, f ε = ∑ ε : Fin m → Bool, f (Fin.cons true ε) + ∑ ε : Fin m → Bool, f (Fin.cons false ε) := by
  rw [← (Fin.consEquiv fun _ : Fin (m + 1) => Bool).sum_comp, Fintype.sum_prod_type, Fintype.sum_bool]
  rfl

section Cut

variable {A K : Type u} [Group A] [Group K]

/-- The endomorphism that keeps the coordinates in a subset. -/
def cut {m : ℕ} (ε : Fin m → Bool) : (Fin m → A) →* (Fin m → A) where
  toFun x i := if ε i then x i else 1
  map_one' := funext fun i => ite_self _
  map_mul' x y := funext fun i => by
    change (if ε i then x i * y i else 1) = (if ε i then x i else 1) * (if ε i then y i else 1)
    split_ifs
    · rfl
    · exact (mul_one 1).symm

/-- The first coordinate of a power split off. -/
def consProd (A K : Type u) [Group A] [Group K] (m : ℕ) :
    A × ((Fin m → A) × K) ≃* (Fin (m + 1) → A) × K where
  toFun x := (Fin.cons x.1 x.2.1, x.2.2)
  invFun x := (x.1 0, Fin.tail x.1, x.2)
  left_inv _ := rfl
  right_inv x := Prod.ext (Fin.cons_self_tail x.1) rfl
  map_mul' _ _ := Prod.ext (funext fun i => Fin.cases rfl (fun _ => rfl) i) rfl

theorem cut_consProd {m : ℕ} (b : Bool) (ε : Fin m → Bool) :
    ((cut (A := A) (Fin.cons b ε : Fin (m + 1) → Bool)).prodMap (MonoidHom.id K)).comp
      (consProd A K m).toMonoidHom = (consProd A K m).toMonoidHom.comp
        ((if b then MonoidHom.id A else 1 : A →* A).prodMap ((cut ε).prodMap (MonoidHom.id K))) := by
  refine MonoidHom.ext fun x => Prod.ext (funext fun i => ?_) rfl
  refine Fin.cases ?_ (fun i => rfl) i
  cases b <;> rfl

/-- **The alternating sum over the subsets of the coordinates is zero in low degrees.** -/
theorem sum_cut_eq_zero [SSet.SplitChains k] (A K : Type u) [Group A] [Group K] :
    ∀ {m q : ℕ} (_ : q < m) (x : groupHomology (Rep.trivial k ((Fin m → A) × K) k) q),
      ∑ ε : Fin m → Bool, cutSign ε • homologyMap k ((cut (A := A) ε).prodMap (MonoidHom.id K)) q x = 0
  | m + 1, q, hq, x => by
    obtain ⟨x, rfl⟩ := (homologyMap_equiv_bijective k (consProd A K m) q).2 x
    let F (b : Bool) (ε : Fin m → Bool) : A × ((Fin m → A) × K) →* A × ((Fin m → A) × K) :=
      (if b then MonoidHom.id A else 1 : A →* A).prodMap ((cut ε).prodMap (MonoidHom.id K))
    have h : (∑ ε : Fin m → Bool, cutSign ε • homologyMap k (F true ε) q) -
        ∑ ε : Fin m → Bool, cutSign ε • homologyMap k (F false ε) q = 0 := by
      refine cross_ext k fun p r hpr a b => ?_
      have e (b' : Bool) : (∑ ε : Fin m → Bool, cutSign ε • homologyMap k (F b' ε) q) (cross k hpr (a ⊗ₜ b)) =
          cross k hpr (homologyMap k (if b' then MonoidHom.id A else 1 : A →* A) p a ⊗ₜ
            ∑ ε : Fin m → Bool, cutSign ε • homologyMap k ((cut (A := A) ε).prodMap (MonoidHom.id K)) r b) := by
        rw [LinearMap.sum_apply, tmul_sum, map_sum]
        refine Finset.sum_congr rfl fun ε _ => ?_
        rw [LinearMap.smul_apply, homologyMap_cross, tmul_smul]
        exact ((cross k hpr).map_smul_of_tower _ _).symm
      rw [LinearMap.sub_apply, e, e, LinearMap.zero_apply]
      rcases p.eq_zero_or_pos with rfl | hp
      · rw [homologyMap_zero_end, homologyMap_zero_end, sub_self]
      · rw [sum_cut_eq_zero A K (by omega : r < m), tmul_zero, tmul_zero, sub_self]
    rw [sum_cons]
    have h' (b : Bool) : ∑ ε : Fin m → Bool, cutSign (Fin.cons b ε : Fin (m + 1) → Bool) •
        homologyMap k ((cut (A := A) (Fin.cons b ε : Fin (m + 1) → Bool)).prodMap (MonoidHom.id K)) q
          (homologyMap k (consProd A K m).toMonoidHom q x) = (if b then 1 else -1 : ℤˣ) •
        homologyMap k (consProd A K m).toMonoidHom q
          ((∑ ε : Fin m → Bool, cutSign ε • homologyMap k (F b ε) q) x) := by
      rw [LinearMap.sum_apply, map_sum, Finset.smul_sum]
      refine Finset.sum_congr rfl fun ε _ => ?_
      rw [cutSign_cons, mul_smul, LinearMap.smul_apply, LinearMap.map_smul_of_tower, ← homologyMap_comp,
        ← homologyMap_comp, cut_consProd]
    rw [h', h', if_pos rfl, if_neg Bool.false_ne_true, one_smul, Units.neg_smul, one_smul, ← sub_eq_add_neg,
      ← map_sub, ← LinearMap.sub_apply, h, LinearMap.zero_apply, map_zero]

/-- Insertion of a coordinate, as an isomorphism of groups. -/
def insertProd (A K : Type u) [Group A] [Group K] {m : ℕ} (i : Fin (m + 1)) :
    (Fin m → A) × (A × K) ≃* (Fin (m + 1) → A) × K where
  toFun x := (i.insertNth x.2.1 x.1, x.2.2)
  invFun x := (fun j => x.1 (i.succAbove j), x.1 i, x.2)
  left_inv _ := Prod.ext (funext fun _ => i.insertNth_apply_succAbove (α := fun _ => A) _ _ _)
    (Prod.ext (i.insertNth_apply_same (α := fun _ => A) _ _) rfl)
  right_inv x := Prod.ext (i.insertNth_self_removeNth x.1) rfl
  map_mul' _ _ := Prod.ext (i.insertNth_mul (α := fun _ => A) _ _ _ _) rfl

theorem cut_insertProd {m : ℕ} (i : Fin (m + 1)) (ε : Fin m → Bool) :
    ((cut (A := A) (i.insertNth true ε : Fin (m + 1) → Bool)).prodMap (MonoidHom.id K)).comp
      (insertProd A K i).toMonoidHom = (insertProd A K i).toMonoidHom.comp
        ((cut ε).prodMap (MonoidHom.id (A × K))) := by
  refine MonoidHom.ext fun x => Prod.ext (funext fun j => ?_) rfl
  change (if (i.insertNth true ε : Fin (m + 1) → Bool) j then (i.insertNth x.2.1 x.1 : Fin (m + 1) → A) j else 1) =
    (i.insertNth x.2.1 (fun j => if ε j then x.1 j else 1) : Fin (m + 1) → A) j
  refine Fin.succAboveCases i ?_ (fun j => ?_) j
  · rw [Fin.insertNth_apply_same, Fin.insertNth_apply_same, Fin.insertNth_apply_same]; rfl
  · rw [Fin.insertNth_apply_succAbove, Fin.insertNth_apply_succAbove, Fin.insertNth_apply_succAbove]

/-- The relation `sum_cut_eq_zero` for the coordinates other than `i`. -/
theorem sum_cut_insert_eq_zero [SSet.SplitChains k] {m q : ℕ} (hq : q < m) (i : Fin (m + 1))
    (x : groupHomology (Rep.trivial k ((Fin (m + 1) → A) × K) k) q) : ∑ ε : Fin m → Bool, cutSign ε •
      homologyMap k ((cut (A := A) (i.insertNth true ε : Fin (m + 1) → Bool)).prodMap (MonoidHom.id K)) q x = 0 := by
  obtain ⟨x, rfl⟩ := (homologyMap_equiv_bijective k (insertProd A K i) q).2 x
  have h := congrArg (homologyMap k (insertProd A K i).toMonoidHom q) (sum_cut_eq_zero k A (A × K) hq x)
  rw [map_zero, map_sum] at h
  rw [← h]
  refine Finset.sum_congr rfl fun ε _ => ?_
  rw [LinearMap.map_smul_of_tower, ← homologyMap_comp, ← homologyMap_comp, cut_insertProd]

omit [Group K] in
theorem cut_comp_cut {m : ℕ} (ε ε' : Fin m → Bool) :
    (cut (A := A) ε).comp (cut ε') = cut fun i => ε i && ε' i := MonoidHom.ext fun x => funext fun i => by
  change (if ε i then (if ε' i then x i else 1) else 1) = if ε i && ε' i then x i else 1
  cases ε i <;> cases ε' i <;> rfl

/-- **A linear map that is zero on classes with two trivial coordinates** is zero in degrees `q ≤ m - 1` on
the homology of `Aᵐ⁺¹ × K`. -/
theorem eq_zero_of_two_cuts [SSet.SplitChains k] {m q : ℕ} (hq : q < m) {M : Type*} [AddCommGroup M] [Module k M]
    (F : groupHomology (Rep.trivial k ((Fin (m + 1) → A) × K) k) q →ₗ[k] M)
    (hF : ∀ (ε : Fin (m + 1) → Bool) (i j : Fin (m + 1)), i ≠ j → ε i = false → ε j = false → ∀ x,
      F (homologyMap k ((cut (A := A) ε).prodMap (MonoidHom.id K)) q x) = 0) : F = 0 := by
  have h₁ (i : Fin (m + 1)) (x) : ∑ ε : Fin m → Bool, cutSign ε • F (homologyMap k
      ((cut (A := A) (i.insertNth true ε : Fin (m + 1) → Bool)).prodMap (MonoidHom.id K)) q x) = 0 := by
    have h := congrArg F (sum_cut_insert_eq_zero k hq i x)
    rw [map_zero, map_sum] at h
    rw [← h]
    exact Finset.sum_congr rfl fun ε _ => (F.map_smul_of_tower _ _).symm
  have ht {l : ℕ} {ε : Fin l → Bool} (h : ε ≠ fun _ => true) : ∃ j, ε j = false := by
    by_contra h'
    push_neg at h'
    exact h (funext fun j => Bool.eq_true_of_not_eq_false (h' j))
  have hs : cutSign (fun _ : Fin m => true) = 1 := Finset.prod_eq_one fun _ _ => rfl
  have h₂ (ε : Fin (m + 1) → Bool) (i) (hi : ε i = false) (x) :
      F (homologyMap k ((cut (A := A) ε).prodMap (MonoidHom.id K)) q x) = 0 := by
    by_cases hj : ∃ j, i ≠ j ∧ ε j = false
    · obtain ⟨j, hij, hj⟩ := hj
      exact hF ε i j hij hi hj x
    push_neg at hj
    have hc (ε' : Fin m → Bool) (y) : homologyMap k
        ((cut (A := A) (i.insertNth true ε' : Fin (m + 1) → Bool)).prodMap (MonoidHom.id K)) q
        (homologyMap k ((cut (A := A) ε).prodMap (MonoidHom.id K)) q y) = homologyMap k
          ((cut (A := A) fun j => (i.insertNth true ε' : Fin (m + 1) → Bool) j && ε j).prodMap (MonoidHom.id K)) q y := by
      rw [← homologyMap_comp, ← cut_comp_cut]; rfl
    have h := h₁ i (homologyMap k ((cut (A := A) ε).prodMap (MonoidHom.id K)) q x)
    rw [Finset.sum_eq_single (fun _ => true)] at h
    · rw [hs, one_smul, hc] at h
      rw [← h]
      congr 5
      funext j
      refine Fin.succAboveCases i ?_ (fun j => ?_) j
      · rw [hi, Bool.and_false]
      · rw [Fin.insertNth_apply_succAbove, Bool.true_and]
    · intro ε' _ hε'
      obtain ⟨j, hj'⟩ := ht hε'
      rw [hc, hF _ i (i.succAbove j) (i.succAbove_ne j).symm, smul_zero]
      · rw [hi, Bool.and_false]
      · rw [Fin.insertNth_apply_succAbove, hj', Bool.false_and]
    · exact fun h => absurd (Finset.mem_univ _) h
  refine LinearMap.ext fun x => ?_
  have h := h₁ 0 x
  rw [Finset.sum_eq_single (fun _ => true)] at h
  · rw [hs, one_smul] at h
    rw [LinearMap.zero_apply, ← h]
    refine congrArg F ((homologyMap_id' k q x).symm.trans (congrArg (homologyMap k · q x) ?_))
    refine MonoidHom.ext fun y => Prod.ext (funext fun j => ?_) rfl
    change y.1 j = if ((0 : Fin (m + 1)).insertNth true (fun _ => true) : Fin (m + 1) → Bool) j then y.1 j else 1
    refine (if_pos ?_).symm
    refine Fin.succAboveCases 0 ?_ (fun j => ?_) j
    · rw [Fin.insertNth_apply_same]
    · rw [Fin.insertNth_apply_succAbove]
  · intro ε _ hε
    obtain ⟨j, hj⟩ := ht hε
    rw [h₂ _ ((0 : Fin (m + 1)).succAbove j) (by rw [Fin.insertNth_apply_succAbove, hj]), smul_zero]
  · exact fun h => absurd (Finset.mem_univ _) h

end Cut

section Product

variable {M N : Type u} [CommGroup M] [CommGroup N]

/-- The product of the homomorphisms in a subset. -/
def powProd {m : ℕ} (f : Fin m → M →* N) (ε : Fin m → Bool) : M →* N := ∏ i, if ε i then f i else 1

/-- **The map on homology is a polynomial function of the homomorphism.** -/
theorem sum_powProd_eq_zero [SSet.SplitChains k] {m q : ℕ} (hq : q < m) (f : Fin m → M →* N)
    (x : groupHomology (Rep.trivial k M k) q) :
    ∑ ε : Fin m → Bool, cutSign ε • homologyMap k (powProd f ε) q x = 0 := by
  let g : M →* (Fin m → N) × PUnit.{u + 1} := (Pi.monoidHom f).prod 1
  let p : (Fin m → N) × PUnit.{u + 1} →* N :=
    (∏ i, Pi.evalMonoidHom (fun _ : Fin m => N) i).comp (MonoidHom.fst _ _)
  have h := congrArg (homologyMap k p q) (sum_cut_eq_zero k N PUnit.{u + 1} hq (homologyMap k g q x))
  rw [map_zero, map_sum] at h
  rw [← h]
  refine Finset.sum_congr rfl fun ε _ => ?_
  rw [LinearMap.map_smul_of_tower, ← homologyMap_comp, ← homologyMap_comp]
  congr 2
  refine congrArg (homologyMap k · q) (MonoidHom.ext fun y => ?_)
  rw [powProd, MonoidHom.finset_prod_apply]
  refine Eq.trans (Finset.prod_congr rfl fun i _ => ?_) (MonoidHom.finset_prod_apply _ _ _).symm
  change (if ε i then f i else 1 : M →* N) y = if ε i then f i y else 1
  split_ifs <;> rfl

end Product

end

end KTheory
