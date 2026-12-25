import MathlibExt.OrbitStabiliserCount
import Mathlib.GroupTheory.Coset.Card
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.Subgroup.Centralizer

/-!
# Stabilisers of cosets of a cyclic subgroup, counted by conjugacy classes

Let `G` be a finite group, `c ∈ G`, and let a subgroup `H` act on the cosets
`g⟨c⟩` from the left.  The stabiliser of `g⟨c⟩` is `H ∩ g⟨c⟩g⁻¹`, so whether it
contains `g cⁱ g⁻¹` is a question about conjugates of `cⁱ` in `H`.  Counting `g`:

* `card_conj_mem`: the number of `g` with `g c g⁻¹ ∈ H` is the order of the
  centraliser of `c` times the number of conjugates of `c` in `H`.
* `card_stabilizer_prime`, `card_stabilizer_four`: for `c` of prime order, or of
  order four, the number of cosets with a stabiliser of each nontrivial order.

Together with `OrbitCount.mul_card_stabilizer_eq` this gives the cone points of
the quotient by `H`, for every `H` at once.
-/

set_option autoImplicit false

namespace CosetCone

open Subgroup

variable {G : Type*} [Group G]

/-- The fibre of `g ↦ g c g⁻¹` over a conjugate of `c` is a coset of the centraliser. -/
def fibreEquiv (c g₀ : G) : {g : G // g * c * g⁻¹ = g₀ * c * g₀⁻¹} ≃ centralizer {c} where
  toFun g := ⟨g₀⁻¹ * g.1, by
    rw [mem_centralizer_singleton_iff]
    have h := g.2
    rw [mul_inv_eq_iff_eq_mul] at h
    calc g₀⁻¹ * g.1 * c = g₀⁻¹ * (g.1 * c) := mul_assoc _ _ _
      _ = c * (g₀⁻¹ * g.1) := by rw [h]; group⟩
  invFun z := ⟨g₀ * z.1, by
    have h := mem_centralizer_singleton_iff.1 z.2
    rw [mul_inv_rev, mul_assoc g₀, h]; group⟩
  left_inv g := by simp
  right_inv z := by simp

/-- The pairs behind the count: `g` with `g c g⁻¹ ∈ H` is a conjugate in `H` and an
element of the fibre over it. -/
def conjEquiv (H : Subgroup G) (c : G) :
    {g : G // g * c * g⁻¹ ∈ H} ≃
      Σ h : {h : H // IsConj c h}, {g : G // g * c * g⁻¹ = (h.1 : G)} where
  toFun g := ⟨⟨⟨g.1 * c * g.1⁻¹, g.2⟩, isConj_iff.2 ⟨g.1, rfl⟩⟩, ⟨g.1, rfl⟩⟩
  invFun p := ⟨p.2.1, by rw [p.2.2]; exact p.1.1.2⟩
  left_inv g := rfl
  right_inv := by
    rintro ⟨⟨⟨h, hh⟩, hc⟩, ⟨g, hg⟩⟩
    change g * c * g⁻¹ = h at hg
    subst hg
    rfl

/-- The number of `g` with `g c g⁻¹ ∈ H`. -/
theorem card_conj_mem [Finite G] (H : Subgroup G) (c : G) :
    Nat.card {g : G // g * c * g⁻¹ ∈ H} =
      Nat.card (centralizer {c}) * Nat.card {h : H // IsConj c h} := by
  have : Fintype {h : H // IsConj c h} := Fintype.ofFinite _
  rw [Nat.card_congr (conjEquiv H c), Nat.card_sigma]
  have h1 : ∀ h : {h : H // IsConj c h},
      Nat.card {g : G // g * c * g⁻¹ = (h.1 : G)} = Nat.card (centralizer {c}) := by
    rintro ⟨h, hc⟩
    obtain ⟨g₀, hg⟩ := isConj_iff.1 hc
    show Nat.card {g : G // g * c * g⁻¹ = (h : G)} = _
    rw [← hg]
    exact Nat.card_congr (fibreEquiv c g₀)
  rw [Finset.sum_congr rfl fun h _ => h1 h, Finset.sum_const, Finset.card_univ, smul_eq_mul,
    mul_comm, Nat.card_eq_fintype_card (α := {h : H // IsConj c h})]

/-- The part of `⟨c⟩` that `g` conjugates into `H`. -/
def part (H : Subgroup G) (c g : G) : Subgroup (zpowers c) :=
  (H.comap (MulAut.conj g).toMonoidHom).subgroupOf (zpowers c)

theorem mem_part {H : Subgroup G} {c g : G} {z : zpowers c} :
    z ∈ part H c g ↔ g * z * g⁻¹ ∈ H := by
  simp [part, mem_subgroupOf]

/-- The stabiliser of `g⟨c⟩` in `H` has the order of `part H c g`. -/
theorem card_stabilizer (H : Subgroup G) (c g : G) :
    Nat.card (MulAction.stabilizer H (g : G ⧸ zpowers c)) = Nat.card (part H c g) := by
  refine Nat.card_congr
    { toFun := fun h => ⟨⟨g⁻¹ * h.1.1 * g, ?_⟩, mem_part.2 ?_⟩
      invFun := fun z => ⟨⟨g * z.1.1 * g⁻¹, mem_part.1 z.2⟩, ?_⟩
      left_inv := fun h => ?_
      right_inv := fun z => ?_ }
  · have h1 : ((h.1.1 * g : G) : G ⧸ zpowers c) = g := h.2
    have h2 := QuotientGroup.eq.1 h1.symm
    simpa [mul_assoc] using h2
  · have : g * (g⁻¹ * h.1.1 * g) * g⁻¹ = h.1.1 := by group
    show g * (g⁻¹ * h.1.1 * g) * g⁻¹ ∈ H
    rw [this]; exact h.1.2
  · show ((g * z.1.1 * g⁻¹ * g : G) : G ⧸ zpowers c) = g
    refine (QuotientGroup.eq.2 ?_).symm
    simp [mul_assoc]
  · apply Subtype.ext; apply Subtype.ext
    show g * (g⁻¹ * h.1.1 * g) * g⁻¹ = h.1.1
    group
  · apply Subtype.ext; apply Subtype.ext
    show g⁻¹ * (g * z.1.1 * g⁻¹) * g = z.1.1
    group

/-- Counting cosets by counting representatives. -/
theorem card_quotient_mul [Finite G] (c : G) (P : G ⧸ zpowers c → Prop) :
    orderOf c * Nat.card {x // P x} = Nat.card {g : G // P g} := by
  rw [← Nat.card_zpowers, ← Nat.card_prod]
  exact (Nat.card_congr (QuotientGroup.preimageMkEquivSubgroupProdSet (zpowers c) {x | P x})).symm

theorem part_eq_top {H : Subgroup G} {c g : G} (h : g * c * g⁻¹ ∈ H) : part H c g = ⊤ := by
  rw [eq_top_iff]
  rintro ⟨_, n, rfl⟩ -
  rw [mem_part]
  show g * c ^ n * g⁻¹ ∈ H
  rw [← conj_zpow]; exact H.zpow_mem h n

theorem card_part_eq_orderOf_iff [Finite G] {H : Subgroup G} {c g : G} :
    Nat.card (part H c g) = orderOf c ↔ g * c * g⁻¹ ∈ H := by
  constructor
  · intro h
    have : part H c g = ⊤ := Subgroup.eq_top_of_card_eq _ (h.trans (Nat.card_zpowers c).symm)
    have h1 : (⟨c, mem_zpowers c⟩ : zpowers c) ∈ part H c g := this ▸ mem_top _
    exact mem_part.1 h1
  · intro h
    rw [part_eq_top h, Subgroup.card_top, Nat.card_zpowers]

theorem card_part_dvd (H : Subgroup G) (c g : G) : Nat.card (part H c g) ∣ orderOf c := by
  rw [← Nat.card_zpowers]; exact Subgroup.card_subgroup_dvd_card _

/-- **Full stabilisers.**  The cosets whose stabiliser is all of `g⟨c⟩g⁻¹`. -/
theorem card_stabilizer_full [Finite G] (H : Subgroup G) (c : G) :
    orderOf c * Nat.card {x : G ⧸ zpowers c // Nat.card (MulAction.stabilizer H x) = orderOf c} =
      Nat.card (centralizer {c}) * Nat.card {h : H // IsConj c h} := by
  rw [card_quotient_mul c fun x => Nat.card (MulAction.stabilizer H x) = orderOf c,
    ← card_conj_mem]
  exact Nat.card_congr (Equiv.subtypeEquivRight fun g => by
    rw [card_stabilizer, card_part_eq_orderOf_iff])

/-- For `c` of order four the stabiliser has order at least two exactly when `g c² g⁻¹ ∈ H`. -/
theorem card_part_four [Finite G] {H : Subgroup G} {c g : G} (hc : orderOf c = 4) :
    (Nat.card (part H c g) = 2 ∨ Nat.card (part H c g) = 4) ↔ g * c ^ 2 * g⁻¹ ∈ H := by
  have hd := card_part_dvd H c g
  rw [hc] at hd
  constructor
  · intro h
    -- an element of order two of `⟨c⟩` is `c²`
    have h2 : 2 ∣ Nat.card (part H c g) := by rcases h with h | h <;> rw [h]; norm_num
    obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' 2 h2
    obtain ⟨n, hn : c ^ n = z.1.1⟩ := z.1.2
    have hz' : orderOf (c ^ n) = 2 := by
      have e : c ^ n = z.1.1 := hn
      rw [e, Subgroup.orderOf_coe, Subgroup.orderOf_coe, hz]
    have hmem : g * c ^ n * g⁻¹ ∈ H := by
      have := mem_part.1 z.2
      rwa [← show c ^ n = z.1.1 from hn] at this
    have h4 : c ^ n = c ^ 2 := by
      have h1 : c ^ (2 * n) = 1 := by
        rw [mul_comm, zpow_mul]; exact_mod_cast hz' ▸ pow_orderOf_eq_one (c ^ n)
      have h3 : ¬ c ^ n = 1 := fun h0 => by rw [h0, orderOf_one] at hz'; omega
      rw [← orderOf_dvd_iff_zpow_eq_one, hc] at h1 h3
      have : (n - 2 : ℤ) = 4 * ((n - 2) / 4) := by omega
      rw [show n = 4 * ((n - 2) / 4) + 2 by omega, zpow_add, zpow_mul]
      have e4 : c ^ (4 : ℤ) = 1 := by exact_mod_cast hc ▸ pow_orderOf_eq_one c
      rw [e4, one_zpow, one_mul]; exact zpow_ofNat c 2
    rwa [h4] at hmem
  · intro h
    have hne : Nat.card (part H c g) ≠ 1 := by
      intro h1
      have hb := Subgroup.card_eq_one.1 h1
      have hm : (⟨c ^ 2, npow_mem_zpowers c 2⟩ : zpowers c) ∈ part H c g := mem_part.2 h
      rw [hb, mem_bot] at hm
      have h0 : c ^ 2 = 1 := congrArg Subtype.val hm
      have := orderOf_dvd_of_pow_eq_one h0
      rw [hc] at this; omega
    obtain ⟨m, hm, he⟩ := (Nat.dvd_prime_pow Nat.prime_two (m := 2)).1 (by simpa using hd)
    rw [he] at hne ⊢
    have : m = 1 ∨ m = 2 := by
      have : m ≠ 0 := by rintro rfl; simp at hne
      omega
    rcases this with rfl | rfl <;> simp

/-- **Half stabilisers, order four.**  The cosets with a stabiliser of order two. -/
theorem card_stabilizer_four [Finite G] (H : Subgroup G) {c : G} (hc : orderOf c = 4) :
    4 * Nat.card {x : G ⧸ zpowers c // Nat.card (MulAction.stabilizer H x) = 2} +
        Nat.card (centralizer {c}) * Nat.card {h : H // IsConj c h} =
      Nat.card (centralizer {c ^ 2}) * Nat.card {h : H // IsConj (c ^ 2) h} := by
  have h1 := card_quotient_mul c fun x => Nat.card (MulAction.stabilizer H x) = 2
  have h2 := card_stabilizer_full H c
  have h3 := card_quotient_mul c fun x => Nat.card (MulAction.stabilizer H x) = 4
  rw [hc] at h1 h2 h3
  rw [← h2, h1, h3, ← card_conj_mem, ← Nat.card_sum]
  refine Nat.card_congr ((subtypeOrEquiv _ _ ?_).symm.trans (Equiv.subtypeEquivRight fun g => ?_))
  · rw [Pi.disjoint_iff]
    intro g
    rw [Prop.disjoint_iff]
    omega
  · rw [card_stabilizer]; exact card_part_four hc

end CosetCone
