/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.IntegralSplittingInvariants

set_option autoImplicit false

/-!
# The representations of an integral splitting are the irreducible ones

Let `S` be an `IntegralSplitting` of `G` and `K` a field in which the order of `G` is not zero.

* `std`: the representation `W_r` over a commutative ring.
* `std_simple`: `W_r` has no stable subspace except `0` and `W_r`.
* `exists_std`: every representation, of any dimension, without a proper stable subspace is isomorphic to one `W_r`, and to only one.
-/

namespace MathlibExt.IntegralSplitting

variable {G : Type*} [Group G] [Fintype G] {ι : Type*} [Fintype ι] [DecidableEq ι] (S : IntegralSplitting G ι)

/-- The representation `W_r` over a commutative ring. -/
def std (R : Type*) [CommRing R] (r : ι) : Representation R G (Fin (S.d r) → R) where
  toFun g :=
    { toFun := fun v k => ∑ i, (S.c r g k i : R) * v i
      map_add' := fun v w => funext fun k => by simp [mul_add, Finset.sum_add_distrib]
      map_smul' := fun a v => funext fun k => by
        simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => by ring }
  map_one' := LinearMap.ext fun v => funext fun k => by
    change ∑ i, (S.c r 1 k i : R) * v i = v k
    simp [S.c_one]
  map_mul' g h := LinearMap.ext fun v => funext fun k => by
    change ∑ i, (S.c r (g * h) k i : R) * v i = ∑ j, (S.c r g k j : R) * ∑ i, (S.c r h j i : R) * v i
    simp only [S.c_mul, Int.cast_sum, Int.cast_mul, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring

variable {K : Type*} [CommRing K] (hK : IsField K) (u : K) (hu : u * Fintype.card G = 1)

/-- The basis vectors. -/
abbrev bv (K : Type*) [CommRing K] {n : ℕ} (i : Fin n) : Fin n → K := Pi.single i 1

theorem bv_same {n : ℕ} (i : Fin n) : bv K i i = 1 := Pi.single_eq_same _ _

theorem bv_ne {n : ℕ} {i k : Fin n} (h : k ≠ i) : bv K i k = 0 := Pi.single_eq_of_ne h _

/-- The images of the basis vectors under the identity. -/
theorem basis_mem (r : ι) : (fun i => bv K i) ∈ S.Mult (S.std K r) r := fun g i => funext fun k => by
  change ∑ j, (S.c r g k j : K) * (Pi.single i (1 : K) : Fin (S.d r) → K) j = _
  rw [Finset.sum_apply, Finset.sum_eq_single i (fun j _ hj => by rw [Pi.single_eq_of_ne hj, mul_zero]) (by simp),
    Finset.sum_eq_single k (fun j _ hj => by
      change (S.c r g j i : K) * bv K j k = 0
      rw [bv_ne (Ne.symm hj), mul_zero]) (by simp)]
  simp

include hu in
theorem elem_std (r s : ι) (i j : Fin (S.d r)) (v : Fin (S.d s) → K) :
    S.elem (S.std K s) u r i j v = ∑ l, v l • ∑ k, (if (⟨r, i, j⟩ : S.Idx) = ⟨s, k, l⟩ then (1 : K) else 0) • bv K k := by
  conv_lhs => rw [show v = ∑ l, v l • bv K l by funext m; simp [Finset.sum_apply, Pi.single_apply]]
  simp only [map_sum, map_smul]
  exact Finset.sum_congr rfl fun l _ => by rw [S.elem_mult (S.std K s) u hu r s i j (S.basis_mem s) l]

include hu in
theorem elem_std_self (r : ι) (i j : Fin (S.d r)) (v : Fin (S.d r) → K) : S.elem (S.std K r) u r i j v = v j • bv K i := by
  rw [S.elem_std u hu, Finset.sum_eq_single j, Finset.sum_eq_single i, if_pos rfl, one_smul]
  · intro k _ hk; rw [if_neg (by rintro ⟨⟩; exact hk rfl), zero_smul]
  · simp
  · intro k _ hk
    rw [Finset.sum_eq_zero, smul_zero]
    intro k' _; rw [if_neg (by rintro ⟨⟩; exact hk rfl), zero_smul]
  · simp

include hu in
theorem elem_std_ne {r s : ι} (h : r ≠ s) (i j : Fin (S.d r)) (v : Fin (S.d s) → K) : S.elem (S.std K s) u r i j v = 0 := by
  rw [S.elem_std u hu]
  refine Finset.sum_eq_zero fun l _ => ?_
  rw [Finset.sum_eq_zero, smul_zero]
  intro k' _; rw [if_neg (fun e => h (congrArg Sigma.fst e)), zero_smul]

theorem elem_stable {E : Type*} [AddCommGroup E] [Module K E] (ρ : Representation K G E) {p : Submodule K E}
    (hp : ∀ g, ∀ v ∈ p, ρ g v ∈ p) (r : ι) (i j : Fin (S.d r)) {v : E} (hv : v ∈ p) : S.elem ρ u r i j v ∈ p := by
  rw [S.elem_apply]
  exact Submodule.sum_mem _ fun g _ => Submodule.smul_mem _ _ (hp g v hv)

include hK hu in
/-- **`W_r` is irreducible** over every field in which the order of `G` is not zero. -/
theorem std_simple (r : ι) (p : Submodule K (Fin (S.d r) → K)) (hp : ∀ g, ∀ v ∈ p, S.std K r g v ∈ p) : p = ⊥ ∨ p = ⊤ := by
  by_cases h : p = ⊥
  · exact Or.inl h
  right
  obtain ⟨v, hv, hv0⟩ := (Submodule.ne_bot_iff p).1 h
  obtain ⟨j, hj⟩ := Function.ne_iff.1 hv0
  obtain ⟨a, ha⟩ := hK.mul_inv_cancel hj
  refine (Submodule.eq_top_iff').2 fun w => ?_
  have h1 : ∀ i, bv K i ∈ p := fun i => by
    have h2 := Submodule.smul_mem p a (S.elem_stable u (S.std K r) hp r i j hv)
    rwa [S.elem_std_self u hu, smul_smul, mul_comm a, ha, one_smul] at h2
  rw [show w = ∑ l, w l • bv K l by funext m; simp [Finset.sum_apply, Pi.single_apply]]
  exact Submodule.sum_mem _ fun l _ => Submodule.smul_mem _ _ (h1 l)

include hK hu in
/-- **There is no other irreducible representation**: a representation without a proper stable subspace is isomorphic to exactly one
`W_r`. -/
theorem exists_std (hd : ∀ r, 0 < S.d r) {E : Type*} [AddCommGroup E] [Module K E] (ρ : Representation K G E) (h0 : ∃ a : E, a ≠ 0)
    (hE : ∀ p : Submodule K E, (∀ g, ∀ v ∈ p, ρ g v ∈ p) → p = ⊥ ∨ p = ⊤) :
    ∃! r, ∃ e : (Fin (S.d r) → K) ≃ₗ[K] E, ∀ g v, e (S.std K r g v) = ρ g (e v) := by
  obtain ⟨a, ha⟩ := h0
  obtain ⟨r, i, hi⟩ : ∃ r, ∃ i, S.elem ρ u r i i a ≠ 0 := by
    by_contra h
    push_neg at h
    apply ha
    rw [← S.sum_elem ρ u hu a]
    exact Finset.sum_eq_zero fun r _ => Finset.sum_eq_zero fun i _ => h r i
  have ht := S.elem_mem ρ u r i a
  set t : Fin (S.d r) → E := fun k => S.elem ρ u r k i a with htd
  let f : (Fin (S.d r) → K) →ₗ[K] E :=
    { toFun := fun v => ∑ k, v k • t k
      map_add' := fun v w => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun c v => by simp [Finset.smul_sum, smul_smul] }
  have hf : ∀ g v, f (S.std K r g v) = ρ g (f v) := fun g v => by
    change ∑ k, (∑ j, (S.c r g k j : K) * v j) • t k = ρ g (∑ k, v k • t k)
    simp only [map_sum, map_smul, ht g _, Finset.smul_sum, Finset.sum_smul, smul_smul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by rw [mul_comm]
  have hfs : f (bv K i) = t i := by
    change ∑ k, (Pi.single i (1 : K) : Fin (S.d r) → K) k • t k = t i
    rw [Finset.sum_eq_single i (fun j _ hj => by rw [Pi.single_eq_of_ne hj, zero_smul]) (by simp), Pi.single_eq_same, one_smul]
  have hinj : Function.Injective f := by
    rw [← LinearMap.ker_eq_bot]
    refine (S.std_simple hK u hu r (LinearMap.ker f) fun g v hv => ?_).resolve_right fun h => hi ?_
    · rw [LinearMap.mem_ker] at hv ⊢; rw [hf, hv, map_zero]
    · have h1 : bv K i ∈ LinearMap.ker f := by rw [h]; trivial
      rw [LinearMap.mem_ker, hfs] at h1
      exact h1
  have hsurj : Function.Surjective f := by
    rw [← LinearMap.range_eq_top]
    refine (hE (LinearMap.range f) fun g v hv => ?_).resolve_left fun h => hi ?_
    · obtain ⟨w, rfl⟩ := hv; exact ⟨_, hf g w⟩
    · have h1 : t i ∈ LinearMap.range f := ⟨_, hfs⟩
      rw [h, Submodule.mem_bot] at h1
      exact h1
  refine ⟨r, ⟨LinearEquiv.ofBijective f ⟨hinj, hsurj⟩, hf⟩, ?_⟩
  rintro s ⟨e, he⟩
  by_contra hne
  -- `e` carries the operator `e_jj` of `s` to the one of `ρ`, which is zero on `W_r`
  have h1 : ∀ (s' : ι) (j : Fin (S.d s')) (v : Fin (S.d s) → K), e (S.elem (S.std K s) u s' j j v) = S.elem ρ u s' j j (e v) :=
    fun s' j v => by simp only [S.elem_apply, map_sum, map_smul, he]
  have h2 : ∀ (s' : ι) (j : Fin (S.d s')) (v : Fin (S.d r) → K), f (S.elem (S.std K r) u s' j j v) = S.elem ρ u s' j j (f v) :=
    fun s' j v => by simp only [S.elem_apply, map_sum, map_smul, hf]
  let j : Fin (S.d s) := ⟨0, hd s⟩
  obtain ⟨w, hw⟩ := hsurj (e (bv K j))
  have h3 := h1 s j (bv K j)
  rw [S.elem_std_self u hu, bv_same, one_smul, ← hw, ← h2 s j w, S.elem_std_ne u hu hne, map_zero, hw,
    map_eq_zero_iff e e.injective] at h3
  have h4 := congrFun h3 j
  rw [bv_same] at h4
  exact hK.nontrivial.exists_pair_ne.elim fun x hx => hx.elim fun y hxy => hxy (by rw [← one_mul x, ← one_mul y, h4, Pi.zero_apply,
      zero_mul, zero_mul])

end MathlibExt.IntegralSplitting
