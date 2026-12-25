import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.Perm.Fin

/-!
# Two counting arguments for groups of order 420 and 24

* `exists_commuting_involution`: a group of order 420 has commuting elements of orders 2 and 7.
* `nonempty_mulEquiv_perm_four`: let `G` have order 24, at least 8 elements of order 3, and no
  central element of order 2. Then `G ≅ S₄`.

Proof of the second. There are 4 Sylow 3-subgroups, since one alone has only 2 elements of order 3.
Let `K` be the kernel of the action on them by conjugation. An element of order 3 in `K` would lie
in all four. A normaliser of a Sylow 3-subgroup has order 6, so `|K|` divides 6, and `|K| ≤ 2`.
A normal subgroup of order 2 is central. So `K = 1`, and `G` has the order of `S₄`.
-/

set_option autoImplicit false

namespace CommutingInvolution

open Subgroup

variable {G : Type*} [Group G]

/-- If 4 divides the order of the normaliser of a Sylow 7-subgroup of order 7, then an element of
order 2 centralises it. -/
theorem exists_involution [Finite G] [Fact (Nat.Prime 7)] (P : Sylow 7 G) (hP : Nat.card P = 7)
    (hN : 4 ∣ Nat.card (Subgroup.normalizer ((P : Subgroup G) : Set G))) :
    ∃ t : G, orderOf t = 2 ∧ ∀ x ∈ P, t * x = x * t := by
  have key := card_dvd_of_injective _
    (QuotientGroup.kerLift_injective (P : Subgroup G).normalizerMonoidHom)
  rw [normalizerMonoidHom_ker, ← index] at key
  haveI : IsCyclic P := isCyclic_of_prime_card hP
  rw [IsCyclic.card_mulAut, hP, Nat.totient_prime Nat.prime_seven] at key
  have hC := ((centralizer (P : Set G)).subgroupOf (Subgroup.normalizer ((P : Subgroup G) : Set G))).card_mul_index
  rw [← hC] at hN
  have h2 : 2 ∣ Nat.card ((centralizer (P : Set G)).subgroupOf (Subgroup.normalizer ((P : Subgroup G) : Set G))) := by
    have h6 := Nat.le_of_dvd (by norm_num) key
    generalize ((centralizer (P : Set G)).subgroupOf (Subgroup.normalizer ((P : Subgroup G) : Set G))).index = i at *
    interval_cases i <;> omega
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card' 2 h2
  refine ⟨((t : Subgroup.normalizer ((P : Subgroup G) : Set G)) : G), ?_, fun x hx => ?_⟩
  · rw [orderOf_coe, orderOf_coe, ht]
  · exact ((mem_subgroupOf.1 t.2) x hx).symm

/-- A group of order 420 has commuting elements of orders 2 and 7. -/
theorem exists_commuting_involution (hG : Nat.card G = 420) :
    ∃ t u : G, orderOf t = 2 ∧ orderOf u = 7 ∧ t * u = u * t := by
  haveI : Finite G := Nat.finite_of_card_ne_zero (by rw [hG]; norm_num)
  haveI h7 : Fact (Nat.Prime 7) := ⟨Nat.prime_seven⟩
  obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow 7 G))
  have hP : Nat.card P = 7 := by
    have := P.card_eq_multiplicity
    rw [hG, show Nat.factorization 420 7 = 1 by
      rw [show 420 = 7 ^ 1 * 60 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
        Finsupp.add_apply, h7.out.factorization_pow, Finsupp.single_eq_same,
        Nat.factorization_eq_zero_of_not_dvd (by norm_num)], pow_one] at this
    exact this
  have h1 := card_sylow_modEq_one 7 G
  have h2 := P.card_dvd_index
  have h3 : (P : Subgroup G).index = 60 := by
    have := (P : Subgroup G).card_mul_index
    rw [hG] at this
    change Nat.card P * _ = _ at this
    rw [hP] at this
    omega
  rw [h3] at h2
  have h4 := (Subgroup.normalizer (P : Set G)).card_mul_index
  rw [← P.card_eq_index_normalizer, hG] at h4
  have h5 : 4 ∣ Nat.card (Subgroup.normalizer ((P : Subgroup G) : Set G)) := by
    have h6 := Nat.le_of_dvd (by norm_num) h2
    generalize Nat.card (Sylow 7 G) = n at *
    interval_cases n <;> first | omega | (exfalso; revert h1; decide)
  obtain ⟨t, ht, hc⟩ := exists_involution P hP h5
  obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card' (G := P) 7 (by rw [hP])
  exact ⟨t, u, ht, by rw [orderOf_coe, hu], hc u u.2⟩

/-- A group of order 24 with a central element `z` of order 2 cannot have 8 elements of order 3 and
7 elements of order dividing 4 other than `1` and `z`: with the 8 products of `z` and an element of
order 3 there would be 25 elements. -/
theorem not_central (hG : Nat.card G = 24) (h3 : 8 ≤ {x : G | orderOf x = 3}.ncard) {z : G}
    (hz : orderOf z = 2) (hc : ∀ x, z * x = x * z) (B : Set G) (hB : 7 ≤ B.ncard)
    (hB4 : ∀ x ∈ B, x ^ 4 = 1 ∧ x ≠ 1 ∧ x ≠ z) : False := by
  haveI : Finite G := Nat.finite_of_card_ne_zero (by rw [hG]; norm_num)
  have h6 : 8 ≤ {x : G | orderOf x = 6}.ncard := by
    rw [← Set.ncard_image_of_injective _ (mul_right_injective z)] at h3
    refine h3.trans (Set.ncard_le_ncard ?_ (Set.toFinite _))
    rintro _ ⟨x, hx, rfl⟩
    have := (show Commute z x from hc x).orderOf_mul_eq_mul_orderOf_of_coprime
      (by rw [hz, hx]; norm_num)
    rw [hz, hx] at this
    exact this
  have h1 : ({1, z} : Set G).ncard = 2 := Set.ncard_pair fun h => by
    rw [← h, orderOf_one] at hz; omega
  have h4 : ∀ x ∈ B, orderOf x ∣ 4 := fun x hx => orderOf_dvd_of_pow_eq_one (hB4 x hx).1
  have d1 : Disjoint {x : G | orderOf x = 3} {x : G | orderOf x = 6} := by
    rw [Set.disjoint_left]; intro x h h'; rw [Set.mem_setOf_eq] at h h'; omega
  have d2 : Disjoint ({x : G | orderOf x = 3} ∪ {x : G | orderOf x = 6}) B := by
    rw [Set.disjoint_left]
    intro x h h'
    have := h4 x h'
    rcases h with h | h <;> rw [Set.mem_setOf_eq] at h <;> rw [h] at this <;> omega
  have d3 : Disjoint ({x : G | orderOf x = 3} ∪ {x : G | orderOf x = 6} ∪ B) {1, z} := by
    rw [Set.disjoint_left]
    rintro x h (rfl | rfl)
    · rcases h with (h | h) | h
      · rw [Set.mem_setOf_eq, orderOf_one] at h; omega
      · rw [Set.mem_setOf_eq, orderOf_one] at h; omega
      · exact (hB4 _ h).2.1 rfl
    · rcases h with (h | h) | h
      · rw [Set.mem_setOf_eq] at h; omega
      · rw [Set.mem_setOf_eq] at h; omega
      · exact (hB4 _ h).2.2 rfl
  have h5 := Set.ncard_le_ncard (Set.subset_univ
    ({x : G | orderOf x = 3} ∪ {x : G | orderOf x = 6} ∪ B ∪ {1, z})) (Set.toFinite _)
  rw [Set.ncard_univ, hG, Set.ncard_union_eq d3, Set.ncard_union_eq d2, Set.ncard_union_eq d1,
    h1] at h5
  omega

/-- **A group of order 24 with 8 elements of order 3 and no central involution is `S₄`.** -/
theorem nonempty_mulEquiv_perm_four (hG : Nat.card G = 24)
    (h3 : 8 ≤ {x : G | orderOf x = 3}.ncard)
    (h2 : ∀ z : G, orderOf z = 2 → ∃ x, z * x ≠ x * z) : Nonempty (G ≃* Equiv.Perm (Fin 4)) := by
  haveI : Finite G := Nat.finite_of_card_ne_zero (by rw [hG]; norm_num)
  haveI hp : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hcard : ∀ P : Sylow 3 G, Nat.card P = 3 := fun P => by
    have := P.card_eq_multiplicity
    rw [hG, show Nat.factorization 24 3 = 1 by
      rw [show 24 = 3 ^ 1 * 8 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
        Finsupp.add_apply, hp.out.factorization_pow, Finsupp.single_eq_same,
        Nat.factorization_eq_zero_of_not_dvd (by norm_num)], pow_one] at this
    exact this
  obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow 3 G))
  have hindex : (P : Subgroup G).index = 8 := by
    have := (P : Subgroup G).card_mul_index
    rw [hG] at this
    change Nat.card P * _ = _ at this
    rw [hcard] at this
    omega
  -- an element of order 3 lies in a Sylow subgroup, and in all of them if it normalises all
  have hmem : ∀ x : G, orderOf x = 3 → ∃ Q : Sylow 3 G, x ∈ Q := fun x hx => by
    have hz : IsPGroup 3 (zpowers x) := IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx]; rfl)
    obtain ⟨Q, hQ⟩ := hz.exists_le_sylow
    exact ⟨Q, hQ (mem_zpowers x)⟩
  have hne : Nat.card (Sylow 3 G) ≠ 1 := fun h1 => by
    haveI : Subsingleton (Sylow 3 G) := (Nat.card_eq_one_iff_unique.1 h1).1
    have hsub : {x : G | orderOf x = 3} ⊆ (P : Set G) \ {1} := fun x hx => by
      obtain ⟨Q, hQ⟩ := hmem x hx
      refine ⟨Subsingleton.elim Q P ▸ hQ, ?_⟩
      rintro rfl
      rw [Set.mem_setOf_eq, orderOf_one] at hx
      omega
    have h4 := Set.ncard_le_ncard hsub (Set.toFinite _)
    rw [Set.ncard_diff_singleton_of_mem (one_mem P)] at h4
    have h5 : (P : Set G).ncard = 3 := hcard P
    omega
  have hn : Nat.card (Sylow 3 G) = 4 := by
    have h1 := card_sylow_modEq_one 3 G
    have h4 := P.card_dvd_index
    rw [hindex] at h4
    have h6 := Nat.le_of_dvd (by norm_num) h4
    generalize Nat.card (Sylow 3 G) = n at *
    interval_cases n <;> first | rfl | omega | (exfalso; revert h1; decide)
  let φ : G →* Equiv.Perm (Sylow 3 G) := MulAction.toPermHom G (Sylow 3 G)
  have hker : ∀ x ∈ φ.ker, ∀ Q : Sylow 3 G, x • Q = Q := fun x hx Q =>
    DFunLike.congr_fun (MonoidHom.mem_ker.1 hx) Q
  have hnorm : ∀ x ∈ φ.ker, ∀ Q : Sylow 3 G, x ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G) := fun x hx Q =>
    Sylow.smul_eq_iff_mem_normalizer.1 (hker x hx Q)
  have hN : Nat.card (Subgroup.normalizer ((P : Subgroup G) : Set G)) = 6 := by
    have h4 := (Subgroup.normalizer (P : Set G)).card_mul_index
    rw [← P.card_eq_index_normalizer, hG, hn] at h4
    omega
  have hK6 : Nat.card φ.ker ∣ 6 := hN ▸ card_dvd_of_le fun x hx => hnorm x hx P
  have hK3 : ¬ 3 ∣ Nat.card φ.ker := fun h => by
    obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' 3 h
    have hx' : orderOf x.1 = 3 := by rw [orderOf_coe, hx]
    have hz : IsPGroup 3 (zpowers x.1) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx']; rfl)
    have hall : ∀ Q : Sylow 3 G, zpowers x.1 = Q := fun Q => by
      have h5 : zpowers x.1 ≤ Q := by
        rw [← inf_eq_left, ← hz.inf_normalizer_sylow, inf_eq_left, zpowers_le]
        exact hnorm x.1 x.2 Q
      refine eq_of_le_of_card_ge h5 ?_
      rw [Nat.card_zpowers, hx']
      exact (hcard Q).le
    apply hne
    haveI : Subsingleton (Sylow 3 G) :=
      ⟨fun Q R => Sylow.ext ((hall Q).symm.trans (hall R))⟩
    exact Nat.card_eq_one_iff_unique.2 ⟨this, ⟨P⟩⟩
  have hK1 : Nat.card φ.ker = 1 := by
    have h5 := Nat.le_of_dvd (by norm_num) hK6
    have h6 : Nat.card φ.ker = 1 ∨ Nat.card φ.ker = 2 := by
      generalize Nat.card φ.ker = n at *
      interval_cases n <;> omega
    refine h6.resolve_right fun h7 => ?_
    obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' (G := φ.ker) 2 (by rw [h7])
    obtain ⟨x, hx⟩ := h2 z.1 (by rw [orderOf_coe, hz])
    apply hx
    have h8 : z.1 ≠ 1 := fun h => by
      have : z = 1 := Subtype.ext h
      rw [this, orderOf_one] at hz
      omega
    -- the conjugate of `z` is the other element of the kernel
    have h9 : x * z.1 * x⁻¹ ∈ φ.ker := φ.normal_ker.conj_mem _ z.2 x
    have h10 : ∀ a b c : φ.ker, a = b ∨ a = c ∨ b = c := by
      haveI := Fintype.ofFinite φ.ker
      intro a b c
      by_contra h
      push_neg at h
      have : 2 < Fintype.card φ.ker := Fintype.two_lt_card_iff.2 ⟨a, b, c, h.1, h.2.1, h.2.2⟩
      rw [← Nat.card_eq_fintype_card] at this
      omega
    rcases h10 ⟨_, h9⟩ z 1 with h | h | h
    · have := congrArg Subtype.val h
      change x * z.1 * x⁻¹ = z.1 at this
      exact (mul_inv_eq_iff_eq_mul.1 this).symm
    · have := congrArg Subtype.val h
      change x * z.1 * x⁻¹ = 1 at this
      exact absurd (conj_eq_one_iff.1 this) h8
    · exact absurd (congrArg Subtype.val h) h8
  have hinj : Function.Injective φ := by
    rw [← MonoidHom.ker_eq_bot_iff]
    exact card_eq_one.1 hK1
  haveI := Fintype.ofFinite (Sylow 3 G)
  obtain ⟨ε⟩ : Nonempty (Sylow 3 G ≃ Fin 4) :=
    ⟨Fintype.equivFinOfCardEq (by rw [← Nat.card_eq_fintype_card, hn])⟩
  have hbij : Function.Bijective φ := by
    rw [Nat.bijective_iff_injective_and_card]
    refine ⟨hinj, ?_⟩
    rw [hG, Nat.card_congr ε.permCongr, Nat.card_eq_fintype_card, Fintype.card_perm]
    rfl
  exact ⟨(MulEquiv.ofBijective φ hbij).trans ε.permCongrHom⟩

end CommutingInvolution
